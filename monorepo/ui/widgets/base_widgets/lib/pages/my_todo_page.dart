import 'package:base/base/base_page.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:network/app_services.dart';
import 'package:network/bean/app_response.dart';
import 'package:network/bean/my_todo_data_entity.dart';
import 'package:provider/provider.dart';

const List<String> typeList = ["工作", "生活", "编程", "面试", "娱乐", "剪辑"];
const List<String> levelList = ["低", "中", "高"];

class MyTodoListPage extends StatefulWidget {
  const MyTodoListPage({super.key});

  @override
  State<MyTodoListPage> createState() => _MyTodoListPageState();
}

class _MyTodoListPageState extends State<MyTodoListPage> {
  late final AppServices _services;

  final EasyRefreshController _refreshController = EasyRefreshController(
    controlFinishRefresh: true,
    controlFinishLoad: true,
  );

  final List<MyTodoDataItem> _data = [];
  late final _dataObs = _data.obs;

  int _currentIndex = 1;
  bool _loading = true;
  bool _loadFailed = false;
  bool _over = false;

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
    final AppResponse<MyTodoDataEntity> response = await _services.repository
        .todos(_currentIndex);
    if (!response.isSuccessful) {
      return false;
    }
    _over = response.data?.over ?? false;
    if (_currentIndex == 1) {
      _data.clear();
    }
    _data.addAll(response.data?.datas ?? []);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("我的待办", style: TextStyle(color: Colors.white)),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: _getBody(),
      ),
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
    return _buildContent();
  }

  Future<void> _retry() async {
    setState(() {
      _loading = true;
      _loadFailed = false;
    });
    await _loadInitialData();
  }

  Widget _buildContent() {
    if (_data.isEmpty) {
      return const EmptyWidget();
    }
    return EasyRefresh.builder(
      controller: _refreshController,
      onRefresh: _onRefresh,
      onLoad: _onLoad,
      childBuilder: (context, physics) {
        return Padding(
          padding: const EdgeInsets.only(left: 16, right: 16),
          child: Obx(() {
            // ignore: invalid_use_of_protected_member
            _dataObs.value;
            return ListView.builder(
              physics: physics,
              itemBuilder: (context, index) =>
                  _generateItemLayout(_data[index]),
              itemCount: _data.length,
            );
          }),
        );
      },
    );
  }

  Future<void> _onRefresh() async {
    _currentIndex = 1;
    await _requestData();
    _refreshController.finishRefresh();
    if (mounted) {
      _dataObs.refresh();
    }
  }

  Future<void> _onLoad() async {
    _currentIndex++;
    await _requestData();
    _refreshController.finishLoad(
      _over ? IndicatorResult.noMore : IndicatorResult.success,
    );
    if (mounted) {
      _dataObs.refresh();
    }
  }

  Widget _generateItemLayout(MyTodoDataItem item) {
    final isFinished = item.status == 1;
    return Card(
      surfaceTintColor: Colors.white,
      color: Colors.white,
      elevation: 4,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            child: Container(
              height: 100,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.title, style: const TextStyle(fontSize: 16)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(item.dateStr),
                            Text(typeList[(item.type - 1) % typeList.length]),
                            Text(
                              levelList[(item.priority - 1) % levelList.length],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      TextButton(onPressed: () {}, child: const Text("标记未完成")),
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (isFinished)
            Positioned(
              child: Image.asset(
                "packages/base_widgets/assets/images/ic_finish.png",
                width: 80,
                height: 80,
              ),
            ),
        ],
      ),
    );
  }
}
