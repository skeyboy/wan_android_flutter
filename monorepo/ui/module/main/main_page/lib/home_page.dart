import 'package:auto_route/auto_route.dart';
import 'package:base/base/base_page.dart';
import 'package:base_widgets/article_item_layout.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:base/routes/route_info.dart';
import 'package:network/app_services.dart';
import 'package:network/bean/article_data_entity.dart';
import 'package:network/bean/banner_entity.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with BasePage<HomePage>, AutomaticKeepAliveClientMixin {
  late final AppServices _services;

  int _pageIndex = 0;
  bool _loading = true;
  bool _loadFailed = false;

  List<ArticleItemEntity> _articleList = [];
  List<BannerEntity>? bannerData;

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
    final success = await _refreshRequest();
    if (!mounted) {
      return;
    }
    setState(() {
      _loading = false;
      _loadFailed = !success;
    });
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
    return Scaffold(
      body: EasyRefresh.builder(
        controller: _refreshController,
        onRefresh: _onRefresh,
        onLoad: _loadRequest,
        childBuilder: (context, physics) {
          return CustomScrollView(
            physics: physics,
            slivers: [
              if (bannerData != null && bannerData!.isNotEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 16, 0, 0),
                    child: CarouselSlider(
                      options: CarouselOptions(
                        enableInfiniteScroll: true,
                        autoPlay: true,
                        aspectRatio: 2.0,
                        enlargeCenterPage: true,
                        enlargeStrategy: CenterPageEnlargeStrategy.height,
                      ),
                      items: _bannerList(),
                    ),
                  ),
                ),
              SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final article = _articleList[index];
                  return GestureDetector(
                    onTap: () {
                      context.pushRoute(
                        DetailRoute(link: article.link, title: article.title),
                      );
                    },
                    child: ArticleItemLayout(
                      itemEntity: article,
                      onCollectTap: () => _onCollectClick(article),
                    ),
                  );
                }, childCount: _articleList.length),
              ),
            ],
          );
        },
      ),
    );
  }

  List<Widget> _bannerList() => bannerData!
      .map(
        (banner) => GestureDetector(
          onTap: () {
            context.pushRoute(
              DetailRoute(link: banner.url, title: banner.title),
            );
          },
          child: Container(
            margin: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey, width: 0.5),
              borderRadius: const BorderRadius.all(Radius.circular(6)),
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(6)),
              child: Image.network(
                banner.imagePath,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ),
        ),
      )
      .toList();

  Future<void> _retry() async {
    setState(() {
      _loading = true;
      _loadFailed = false;
    });
    await _loadInitialData();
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

  Future<void> _onRefresh() async {
    final success = await _refreshRequest();
    _refreshController.finishRefresh();
    if (!mounted) {
      return;
    }
    setState(() {
      _loadFailed = !success;
    });
  }

  Future<bool> _refreshRequest() async {
    _pageIndex = 0;
    var resultStatus = true;
    final result = <ArticleItemEntity>[];

    final bannerResponse = await _services.repository.banners();
    bannerData = bannerResponse.data;
    resultStatus &= bannerResponse.isSuccessful;

    final topResponse = await _services.repository.topArticles();
    if (topResponse.isSuccessful) {
      result.addAll(topResponse.data ?? []);
    }
    resultStatus &= topResponse.isSuccessful;

    final response = await _services.repository.homeArticles(_pageIndex);
    resultStatus &= response.isSuccessful;
    if (response.isSuccessful) {
      result.addAll(response.data?.datas ?? []);
    }
    _articleList = result;
    return resultStatus;
  }

  Future<void> _loadRequest() async {
    _pageIndex++;
    final response = await _services.repository.homeArticles(_pageIndex);
    _refreshController.finishLoad();
    if (!mounted) {
      return;
    }
    if (response.isSuccessful) {
      setState(() {
        _articleList.addAll(response.data?.datas ?? []);
      });
    }
  }

  @override
  bool get wantKeepAlive => true;
}
