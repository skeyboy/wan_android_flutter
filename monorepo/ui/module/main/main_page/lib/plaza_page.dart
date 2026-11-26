import 'package:auto_route/auto_route.dart';
import 'package:base/base/base_page.dart';
import 'package:base/utils/log_util.dart';
import 'package:base_widgets/article_item_layout.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:base/routes/route_info.dart';
import 'package:network/app_services.dart';
import 'package:network/bean/article_data_entity.dart';
import 'package:provider/provider.dart';

class PlazaPage extends StatefulWidget {
  const PlazaPage({super.key});

  @override
  State<PlazaPage> createState() => _PlazaState();
}

class _PlazaState extends State<PlazaPage>
    with BasePage<PlazaPage>, AutomaticKeepAliveClientMixin {
  late final AppServices _services;

  int _currentPageIndex = 0;
  bool _loading = true;
  bool _loadFailed = false;

  List<ArticleItemEntity> data = [];

  final EasyRefreshController _refreshController = EasyRefreshController(
    controlFinishRefresh: true,
    controlFinishLoad: true,
  );

  @override
  void initState() {
    super.initState();
    _services = context.read<AppServices>();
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
    final response = await _services.repository.plazaArticles(
      _currentPageIndex,
    );
    if (!response.isSuccessful) {
      return false;
    }
    if (_currentPageIndex == 0) {
      data.clear();
    }
    data.addAll(response.data?.datas ?? []);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return ListenableBuilder(
      listenable: _services.user,
      builder: (context, child) {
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
        return _buildContent(context);
      },
    );
  }

  Widget _buildContent(BuildContext context) {
    if (data.isEmpty) {
      return const EmptyWidget();
    }
    return EasyRefresh.builder(
      controller: _refreshController,
      onRefresh: _onRefresh,
      onLoad: _onLoad,
      childBuilder: (context, physics) {
        return ListView.builder(
          physics: physics,
          itemBuilder: (context, index) {
            final itemEntity = data[index];
            return GestureDetector(
              onTap: () {
                context.pushRoute(
                  DetailRoute(link: itemEntity.link, title: itemEntity.title),
                );
              },
              child: ArticleItemLayout(
                itemEntity: itemEntity,
                onCollectTap: () => _onCollectClick(itemEntity),
              ),
            );
          },
          itemCount: data.length,
        );
      },
    );
  }

  Future<void> _retry() async {
    setState(() {
      _loading = true;
      _loadFailed = false;
    });
    await _loadInitialData();
  }

  Future<void> _onRefresh() async {
    _currentPageIndex = 0;
    final success = await _requestData();
    _refreshController.finishRefresh();
    if (!mounted) {
      return;
    }
    setState(() {
      _loadFailed = !success;
    });
    WanLog.d("plaza refresh result: $success");
  }

  Future<void> _onLoad() async {
    _currentPageIndex++;
    await _requestData();
    _refreshController.finishLoad();
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _onCollectClick(ArticleItemEntity itemEntity) async {
    final collected = itemEntity.collect;
    final response = await (collected
        ? _services.repository.uncollectArticle(itemEntity.id)
        : _services.repository.collectArticle(itemEntity.id));

    if (response.isSuccessful) {
      Fluttertoast.showToast(msg: collected ? "取消收藏！" : "收藏成功！");
      itemEntity.collect = !collected;
    } else {
      Fluttertoast.showToast(
        msg:
            (collected ? "取消失败 -- " : "收藏失败 -- ") +
            (response.errorMsg ?? response.errorCode.toString()),
      );
    }
  }

  @override
  bool get wantKeepAlive => true;
}
