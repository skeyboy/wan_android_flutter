# wan_android_flutter

基于 Flutter 的玩 Android 客户端，采用 Dart workspace 管理多包模块。架构参考 `hack-news-flutter` 的分层方式，按“类型化网络边界、显式 JSON 解码、构造注入、集中式路由配置”的原则组织代码。

## 工具链

当前验证环境：

- Flutter 3.41.4
- Dart 3.11.1
- Android Gradle Plugin 8.11.1
- Gradle 8.14
- `auto_route` 固定为 `11.1.0`

`auto_route` 固定版本用于兼容当前 Flutter 的 `Viewport` API。升级 Flutter 或该依赖前，应重新执行分析和路由测试。

## 模块与依赖方向

根 `pubspec.yaml` 使用 Dart workspace 统一解析依赖，根目录 `pubspec.lock` 是唯一锁文件。

```text
wan_android_flutter（应用、组合根、路由宿主）
├── main_page（主导航、首页、项目、广场、我的）
│   └── base_widgets（共享组件、详情、登录、收藏、分享、待办、搜索、设置）
│       └── network（HTTP、DTO、会话、Repository）
│           └── base（常量、工具、跨功能路由请求）
└── network / base / base_widgets / main_page
```

约束：

- `network` 不依赖 UI，页面通过 `AppServices.repository` 访问接口。
- `base` 只保存跨功能路由请求和共享参数，不持有页面实现。
- 路由页面实现保留在功能包，路由宿主和生成配置集中在根应用。
- 共享图片放在 `base_widgets`，通过 `packages/base_widgets/...` 引用，避免功能包反向依赖 `main_page` 的资源。

## 网络请求

### Dio 与配置

`NetworkConfig` 提供不可变网络配置，`DioFactory` 按配置创建独立 `Dio` 实例。默认使用表单编码和明文响应，在 `HttpGo` 边界统一解析 JSON。

支持编译期参数：

```sh
flutter run --dart-define=WAN_BASE_URL=https://example.com
flutter run --dart-define=WAN_ENABLE_LOGGING=true
```

日志仅在 debug 模式且配置开启时启用，不记录请求头、响应头、请求体或响应体。

### HttpGo

`HttpGo` 通过构造参数接收 `Dio`，不再使用全局可变配置或单例。它负责：

- GET / POST / PUT / DELETE 请求。
- 取消、超时、连接、证书和 HTTP 错误分类。
- JSON 对象校验与显式类型解码。
- Cookie 持久化及幂等初始化。
- HTTP 401/403 或业务 `-1001` 的会话过期回调。

所有失败统一返回 `AppResponse<T>`，页面不需要捕获 Dio 异常。

### AppResponse 与 Repository

`AppResponse<T>` 包含 `errorCode`、`errorMsg`、`data` 和 `failure`。`failure` 可区分取消、超时、Dio、解析、缺少解码器和未知错误。

`data` 必须由调用方提供 `AppResponseDecoder<T>`；不再根据类型名称做全局反射分发。`WanRepository` 封装应用使用的全部端点，并为每个端点提供明确的返回类型和解码器。

## JSON 转换

DTO 使用官方方案：

- `json_annotation`
- `json_serializable`
- `build_runner`

每个 DTO 的源码同目录包含生成的 `.g.dart` 文件。数值字符串、`0/1` 布尔值等由 `json_converters.dart` 转换；缺失或显式 `null` 的非空字段使用安全默认值，可空字段保持 `null`。

修改 DTO 字段后必须重新生成代码，不要手工编辑 `.g.dart`。

## 依赖注入与状态

根应用 `lib/di/injection.dart` 是唯一组合根，使用 GetIt + Injectable 注册：

- `NetworkConfig`
- `Dio` / `HttpGo`
- `SessionStorage` / MMKV 实现
- `User`
- `WanRepository`
- `AppServices`

`AppServices` 是不可变服务集合。启动时先初始化 MMKV 和 DI，再恢复用户、初始化 Cookie、绑定会话过期回调，最后通过 Provider 下发 `User` 与 `AppServices`。

`User` 通过 `SessionStorage` 注入，不是单例；登录信息会持久化，但密码不会写入本地存储。

状态管理边界：

- Provider 负责服务下发和 `User` 的 `ChangeNotifier` 订阅。
- GetX 仅在收藏、分享、待办列表中保留 `.obs` / `Obx`。
- 不再使用 GetX 路由、全局 HttpGo 或全局 User 单例。

## 路由

路由分为两层：

1. `monorepo/base/lib/routes/route_info.dart`
   - 功能包发出 `DetailRoute`、`SearchResultRoute` 等路由请求。
   - `DetailArgs`、`SearchResultArgs` 提供共享类型化参数。
2. `lib/router/`
   - `route_pages.dart` 声明根应用路由宿主。
   - `app_router.dart` 集中注册路径。
   - `app_router.gr.dart` 由 `auto_route_generator` 生成。

页面使用 `context.pushRoute(...)`，登录页使用 `context.pop(true)` 返回结果。私有入口先等待登录结果，再跳转收藏、分享、待办或设置页。根路由层同时接受功能包共享 args 与 `auto_route` 生成的 args 包装类型，避免跨包请求与路由宿主的参数契约不一致。

新增路由时：

1. 在 `base` 添加路由请求；需要参数时添加共享 args。
2. 在根 `lib/router/route_pages.dart` 添加宿主并注入功能页。
3. 在 `lib/router/app_router.dart` 注册路径。
4. 在根目录重新生成路由代码并运行路由测试。

## 代码生成

在根目录解析依赖后，分别生成网络 DTO 和根应用代码：

```sh
flutter pub get

(cd monorepo/network && dart run build_runner build)

dart run build_runner build
```

根目录生成命令同时处理路由与 Injectable 配置。生成结果应随源码一起保留，重复执行时不应产生内容差异。

## 验证

```sh
flutter analyze --no-pub

flutter test --no-pub --test-assets \
  test \
  monorepo/network/test \
  monorepo/base/test \
  monorepo/ui/module/main/main_page/test \
  monorepo/ui/widgets/base_widgets/test

flutter build bundle --debug

flutter build apk --debug --no-pub
```

测试覆盖：

- DI 注册实例与组合关系。
- 路由名称、路径、类型化参数及功能包请求的实际页面构建。
- DTO 往返、缺失字段和异常响应。
- HttpGo 错误分类与会话过期。
- Repository 全部页面端点。
- User 持久化、密码移除和实例隔离。
- 应用启动、底部导航、我的页登录态及登录/注册模式切换。

## 当前边界

本项目不引入 Retrofit、Riverpod 或 Freezed，避免在现有结构上叠加多套网络、状态或模型框架。后续若拆分更多独立业务模块，应继续保持 UI → Repository → HTTP 的单向依赖，并把新的共享资源放入被依赖的基础包。
