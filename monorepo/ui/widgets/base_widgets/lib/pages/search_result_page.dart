import 'package:auto_route/auto_route.dart';
import 'package:base_widgets/article_item_layout.dart';
import 'package:base/routes/route_info.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:network/app_services.dart';
import 'package:network/bean/app_response.dart';
import 'package:network/bean/article_data_entity.dart';
import 'package:provider/provider.dart';

class SearchResultPage extends StatefulWidget {
  const SearchResultPage({super.key, required this.keyword});

  final String keyword;

  @override
  State<SearchResultPage> createState() => _SearchResultPageState();
}

class _SearchResultPageState extends State<SearchResultPage> {
  late final AppServices _services;

  int _currentIndex = 0;
  List<ArticleItemEntity> data = [];

  final EasyRefreshController _refreshController = EasyRefreshController(
    controlFinishLoad: true,
    controlFinishRefresh: true,
  );

  @override
  void initState() {
    super.initState();
    _services = context.read<AppServices>();
    _searchRequest();
  }

  Future<void> _searchRequest() async {
    final AppResponse<ArticleDataEntity> response = await _services.repository
        .searchArticles(_currentIndex, widget.keyword);
    if (!mounted) {
      return;
    }
    if (_currentIndex == 0) {
      data.clear();
    }
    if (response.isSuccessful) {
      setState(() {
        data.addAll(response.data?.datas ?? []);
      });
    }
    _refreshController.finishRefresh();
    _refreshController.finishLoad();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.keyword,
          style: const TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: EasyRefresh.builder(
        controller: _refreshController,
        childBuilder: (context, physics) {
          return ListView.builder(
            itemBuilder: (context, index) {
              final article = data[index];
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => context.pushRoute(
                  DetailRoute(link: article.link, title: article.title),
                ),
                child: ArticleItemLayout(
                  itemEntity: article,
                  onCollectTap: () => _onCollectClick(article),
                ),
              );
            },
            physics: physics,
            itemCount: data.length,
          );
        },
        onRefresh: () {
          _currentIndex = 0;
          _searchRequest();
        },
        onLoad: () {
          _currentIndex++;
          _searchRequest();
        },
      ),
    );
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
}
