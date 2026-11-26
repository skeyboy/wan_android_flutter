import 'package:auto_route/auto_route.dart';
import 'package:base/base/base_page.dart';
import 'package:base_widgets/article_item_layout.dart';
import 'package:base/routes/route_info.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:network/app_services.dart';
import 'package:network/bean/app_response.dart';
import 'package:network/bean/article_data_entity.dart';
import 'package:network/bean/user_tool_entity.dart';
import 'package:provider/provider.dart';

class MyColllectPage extends StatefulWidget {
  const MyColllectPage({super.key});

  @override
  State<MyColllectPage> createState() => _MyColllectPageState();
}

class _MyColllectPageState extends State<MyColllectPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController = TabController(
    length: 2,
    vsync: this,
  );

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("我的收藏", style: TextStyle(color: Colors.white)),
        backgroundColor: Theme.of(context).primaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          TabBar(
            controller: _tabController,
            isScrollable: false,
            tabs: const [
              Tab(text: "文章"),
              Tab(text: "网站"),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [_CollectListPage(0), _CollectListPage(1)],
            ),
          ),
        ],
      ),
    );
  }
}

class _CollectListPage extends StatefulWidget {
  const _CollectListPage(this._tag);

  final int _tag;

  @override
  State<_CollectListPage> createState() => _CollectListPageState();
}

class _CollectListPageState extends State<_CollectListPage>
    with AutomaticKeepAliveClientMixin {
  late final AppServices _services;

  int _pageIndex = 0;
  bool _loading = true;
  bool _loadFailed = false;
  bool _over = false;

  final List<ArticleItemEntity> data = [];
  final List<UserToolEntity> data2 = [];

  late final dataObs = data.obs;
  late final data2Obs = data2.obs;

  final EasyRefreshController _refreshController = EasyRefreshController(
    controlFinishRefresh: true,
    controlFinishLoad: true,
  );

  @override
  void initState() {
    super.initState();
    _services = context.read<AppServices>();
    _over = widget._tag == 1;
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    final success = await _requestData();
    if (!mounted) {
      return;
    }
    setState(() {
      _loading = false;
      _loadFailed = !success;
    });
  }

  Future<bool> _requestData() async {
    if (widget._tag == 0) {
      final AppResponse<ArticleDataEntity> response = await _services.repository
          .collectedArticles(_pageIndex);
      if (!response.isSuccessful) {
        return false;
      }
      if (_pageIndex == 0) {
        data.clear();
      }
      _over = response.data?.over ?? false;
      data.addAll(response.data?.datas ?? []);
      return true;
    }

    final AppResponse<List<UserToolEntity>> response = await _services
        .repository
        .collectedWebsites();
    if (!response.isSuccessful) {
      return false;
    }
    data2.clear();
    data2.addAll(response.data ?? []);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    if (_loading) {
      return const Center(
        widthFactor: 1,
        heightFactor: 1,
        child: CircularProgressIndicator(),
      );
    }
    if (_loadFailed) {
      return RetryWidget(onTapRetry: _retry);
    }
    return widget._tag == 0 ? _buildContent() : _buildContent2();
  }

  Future<void> _retry() async {
    setState(() {
      _loading = true;
      _loadFailed = false;
    });
    await _loadInitialData();
  }

  Future<void> _onRefresh() async {
    _pageIndex = 0;
    await _requestData();
    _refreshController.finishRefresh();
    if (!mounted) {
      return;
    }
    if (widget._tag == 0) {
      dataObs.refresh();
    } else {
      data2Obs.refresh();
      setState(() {});
    }
  }

  Future<void> _onLoad() async {
    _pageIndex++;
    await _requestData();
    _refreshController.finishLoad(
      _over ? IndicatorResult.noMore : IndicatorResult.success,
    );
    if (mounted && widget._tag == 0) {
      dataObs.refresh();
    }
  }

  Widget _buildContent() {
    if (data.isEmpty) {
      return const EmptyWidget();
    }
    return Obx(() {
      // ignore: invalid_use_of_protected_member
      dataObs.value;
      return EasyRefresh.builder(
        onRefresh: _onRefresh,
        onLoad: _onLoad,
        controller: _refreshController,
        childBuilder: (context, physics) {
          return ListView.builder(
            physics: physics,
            itemCount: data.length,
            itemBuilder: (context, index) {
              final itemEntity = data[index];
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => context.pushRoute(
                  DetailRoute(link: itemEntity.link, title: itemEntity.title),
                ),
                child: ArticleItemLayout(
                  itemEntity: itemEntity,
                  onCollectTap: () {},
                  showCollectBtn: false,
                ),
              );
            },
          );
        },
      );
    });
  }

  Widget _buildContent2() {
    if (data2.isEmpty) {
      return const EmptyWidget();
    }

    return ListView.builder(
      itemCount: data2.length,
      itemBuilder: (context, index) {
        final userToolEntity = data2[index];
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          child: Container(
            padding: const EdgeInsets.only(left: 8, right: 8, top: 8),
            child: Card(
              surfaceTintColor: Colors.white,
              color: Colors.white,
              elevation: 8,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          Text(userToolEntity.name),
                          Text(userToolEntity.link),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  bool get wantKeepAlive => true;
}
