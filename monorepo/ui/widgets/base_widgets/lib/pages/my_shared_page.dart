import 'package:auto_route/auto_route.dart';
import 'package:base/base/base_page.dart';
import 'package:base_widgets/article_item_layout.dart';
import 'package:base/routes/route_info.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:network/app_services.dart';
import 'package:network/bean/app_response.dart';
import 'package:network/bean/article_data_entity.dart';
import 'package:network/bean/my_shared_data_entity.dart';
import 'package:provider/provider.dart';

class MySharedPage extends StatefulWidget {
  const MySharedPage({super.key});

  @override
  State<MySharedPage> createState() => _MySharedPageState();
}

class _MySharedPageState extends State<MySharedPage> {
  late final AppServices _services;

  int _pageIndex = 1;
  bool _loading = true;
  bool _loadFailed = false;
  bool _over = true;

  final List<ArticleItemEntity> _data = [];
  late final dataObs = _data.obs;

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _linkController = TextEditingController();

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

  @override
  void dispose() {
    _titleController.dispose();
    _linkController.dispose();
    super.dispose();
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
    final AppResponse<MySharedDataEntity> response = await _services.repository
        .sharedArticles(_pageIndex);
    if (!response.isSuccessful) {
      return false;
    }
    _over = response.data?.shareArticles.over ?? false;
    if (_pageIndex == 1) {
      _data.clear();
    }
    _data.addAll(response.data?.shareArticles.datas ?? []);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: const Text("我的分享", style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: _showShareDialog,
              child: const Icon(Icons.add, color: Colors.white),
            ),
          ),
        ],
      ),
      body: _getBody(),
    );
  }

  Widget _getBody() {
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
    return _build();
  }

  Future<void> _retry() async {
    setState(() {
      _loading = true;
      _loadFailed = false;
    });
    await _loadInitialData();
  }

  Widget _build() {
    return EasyRefresh.builder(
      onLoad: _onLoad,
      onRefresh: _onRefresh,
      controller: _refreshController,
      childBuilder: (context, physics) {
        return Obx(() {
          // ignore: invalid_use_of_protected_member
          dataObs.value;
          return ListView.builder(
            physics: physics,
            itemCount: _data.length,
            itemBuilder: (context, index) {
              final itemEntity = _data[index];
              return GestureDetector(
                onTap: () => context.pushRoute(
                  DetailRoute(link: itemEntity.link, title: itemEntity.title),
                ),
                behavior: HitTestBehavior.opaque,
                child: ArticleItemLayout(
                  itemEntity: itemEntity,
                  onCollectTap: () => _onCollectClick(itemEntity),
                ),
              );
            },
          );
        });
      },
    );
  }

  Future<void> _onLoad() async {
    _pageIndex++;
    await _requestData();
    _refreshController.finishLoad(
      _over ? IndicatorResult.noMore : IndicatorResult.success,
    );
    if (mounted) {
      dataObs.refresh();
    }
  }

  Future<void> _onRefresh() async {
    _pageIndex = 1;
    await _requestData();
    _refreshController.finishRefresh();
    if (mounted) {
      dataObs.refresh();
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

  Future<void> _showShareDialog() async {
    await showModalBottomSheet<bool>(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return AnimatedPadding(
          padding: MediaQuery.of(context).viewInsets,
          duration: Duration.zero,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16, top: 32),
                child: TextField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 8,
                    ),
                    hintText: "文章标题",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(16)),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
                child: TextField(
                  controller: _linkController,
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 8,
                    ),
                    hintText: "文章链接",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(16)),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 16, bottom: 16),
                child: TextButton(
                  onPressed: () async {
                    final result = await _onShareClick();
                    if (result && context.mounted) {
                      Navigator.of(context).pop(true);
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      borderRadius: const BorderRadius.all(Radius.circular(16)),
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 16,
                    ),
                    child: const Text(
                      "分享",
                      style: TextStyle(color: Colors.white),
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

  Future<bool> _onShareClick() async {
    FocusScope.of(context).unfocus();
    final response = await _services.repository.shareArticle(
      _titleController.text,
      _linkController.text,
    );
    if (!mounted) {
      return false;
    }
    if (response.isSuccessful) {
      Fluttertoast.showToast(msg: "分享成功！");
      await _onRefresh();
      return true;
    }
    Fluttertoast.showToast(msg: "分享失败--${response.errorMsg}");
    return false;
  }
}
