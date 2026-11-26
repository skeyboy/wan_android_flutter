import 'package:auto_route/auto_route.dart';
import 'package:base/base/base_page.dart';
import 'package:base/utils/log_util.dart';
import 'package:flutter/material.dart';
import 'package:base/routes/route_info.dart';
import 'package:network/app_services.dart';
import 'package:provider/provider.dart';

class MinePage extends StatefulWidget {
  const MinePage({super.key});

  @override
  State<MinePage> createState() => _MinePageState();
}

class _MinePageState extends State<MinePage>
    with BasePage<MinePage>, AutomaticKeepAliveClientMixin {
  late final AppServices _services;

  @override
  void initState() {
    super.initState();
    _services = context.read<AppServices>();
  }

  Future<bool> _ensureLoggedIn() async {
    if (_services.user.isLoggedIn()) {
      return true;
    }
    return await context.pushRoute<bool>(const LoginRegisterRoute()) == true;
  }

  Future<void> _openPrivatePage(PageRouteInfo route) async {
    if (!await _ensureLoggedIn() || !mounted) {
      return;
    }
    await context.pushRoute(route);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    WanLog.i("change mine");

    return ListenableBuilder(
      listenable: _services.user,
      builder: (context, child) {
        final loggedIn = _services.user.isLoggedIn();
        return Scaffold(
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 24,
                      backgroundImage: AssetImage(
                        "packages/base_widgets/assets/images/ic_default_avatar.png",
                      ),
                    ),
                    GestureDetector(
                      onTap: () async {
                        await _ensureLoggedIn();
                      },
                      behavior: HitTestBehavior.opaque,
                      child: Container(
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.fromLTRB(16, 16, 0, 16),
                        child: Text(
                          loggedIn ? _services.user.userName : "登录/注册",
                        ),
                      ),
                    ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          loggedIn
                              ? "积分：${_services.user.userCoinCount}"
                              : "积分：--",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.95),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.5),
                        blurRadius: 8,
                      ),
                    ],
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      children: [
                        _buildMenuItem(
                          "我的收藏",
                          onTap: () =>
                              _openPrivatePage(const MyColllectRoute()),
                        ),
                        _buildMenuItem(
                          "我的分享",
                          onTap: () => _openPrivatePage(const MySharedRoute()),
                        ),
                        _buildMenuItem(
                          "我的待办",
                          onTap: () =>
                              _openPrivatePage(const MyTodoListRoute()),
                        ),
                        _buildMenuItem(
                          "系统设置",
                          onTap: () => _openPrivatePage(const SettingRoute()),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMenuItem(String title, {required VoidCallback onTap}) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(title, style: const TextStyle(fontSize: 16)),
            const Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                child: Icon(Icons.arrow_forward_ios, size: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
