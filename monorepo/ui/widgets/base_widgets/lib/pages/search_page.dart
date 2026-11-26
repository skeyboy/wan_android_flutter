import 'dart:convert';

import 'package:auto_route/auto_route.dart';
import 'package:base/base/base_page.dart';
import 'package:base/utils/log_util.dart';
import 'package:base/routes/route_info.dart';
import 'package:flutter/material.dart';
import 'package:mmkv/mmkv.dart';
import 'package:network/app_services.dart';
import 'package:network/bean/app_response.dart';
import 'package:network/bean/hot_keyword_entity.dart';
import 'package:provider/provider.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> with BasePage<SearchPage> {
  static const String historyKey = "historyKey";

  late final AppServices _services;

  List<String> histories = [];
  List<HotKeywordEntity> hotKeywords = [];

  final List<Color> keywordsColors = [
    const Color(0xffe35454),
    const Color(0xff549A3A),
    const Color(0xff34856E),
    const Color(0xffB59B42),
    const Color(0xff9B4BAA),
    const Color(0xff4966B1),
  ];

  @override
  void initState() {
    super.initState();
    _services = context.read<AppServices>();
    try {
      final mmkv = MMKV.defaultMMKV();
      final historyContent = mmkv.decodeString(historyKey) ?? "";
      if (historyContent.trim().isNotEmpty) {
        histories.addAll(
          (json.decoder.convert(historyContent) as List<dynamic>).map(
            (value) => value as String,
          ),
        );
      }
    } catch (error) {
      WanLog.e("load history words error - ${error.toString()}");
    }
    _getHotKeywords();
  }

  Future<void> _getHotKeywords() async {
    final AppResponse<List<HotKeywordEntity>> response = await _services
        .repository
        .hotKeywords();
    if (!mounted || !response.isSuccessful) {
      return;
    }
    setState(() {
      hotKeywords.clear();
      hotKeywords.addAll(response.data ?? []);
    });
  }

  void _saveHistoryToLocal() {
    try {
      final mmkv = MMKV.defaultMMKV();
      final historyContent = json.encoder.convert(histories);
      mmkv.encodeString(historyKey, historyContent);
    } catch (error) {
      WanLog.e("load history words error - ${error.toString()}");
    }
  }

  @override
  void dispose() {
    _saveHistoryToLocal();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        backgroundColor: Theme.of(context).primaryColor,
        title: Padding(
          padding: const EdgeInsets.only(right: 16),
          child: MySearchBar(onSubmit: _onSearch),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 8),
        child: Column(
          children: [
            Container(
              alignment: Alignment.centerLeft,
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 16),
              child: Wrap(
                direction: Axis.horizontal,
                runSpacing: 8,
                alignment: WrapAlignment.start,
                spacing: 16,
                runAlignment: WrapAlignment.center,
                children: List.generate(hotKeywords.length, (index) {
                  return GestureDetector(
                    onTap: () => _onSearch(hotKeywords[index].name),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: keywordsColors[index % keywordsColors.length],
                      ),
                      child: Text(
                        hotKeywords[index].name,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  );
                }),
              ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text("搜索记录", style: TextStyle(fontSize: 16)),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: _onClearClick,
                      child: const Text("清空"),
                    ),
                  ),
                ),
              ],
            ),
            Container(
              height: 1,
              margin: const EdgeInsets.only(top: 16),
              width: double.infinity,
              decoration: const BoxDecoration(color: Colors.grey),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: histories.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _onSearch(histories[index]),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        children: [
                          Text(histories[index]),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => _deleteHistory(index),
                              child: const Align(
                                alignment: Alignment.centerRight,
                                child: Icon(Icons.close),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onClearClick() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("提示"),
          content: const Text("确定要清除所有搜索记录吗？"),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text("取消"),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text("确定"),
            ),
          ],
        );
      },
    );

    if (result == true) {
      setState(() {
        histories.clear();
        _saveHistoryToLocal();
      });
    }
  }

  void _deleteHistory(int index) {
    setState(() {
      histories.removeAt(index);
    });
  }

  void _onSearch(String content) {
    setState(() {
      histories.remove(content);
      histories.insert(0, content);
    });
    context.pushRoute(SearchResultRoute(keyword: content));
  }
}

class MySearchBar extends StatefulWidget {
  const MySearchBar({super.key, required this.onSubmit});

  final void Function(String) onSubmit;

  @override
  State<MySearchBar> createState() => _MySearchState();
}

class _MySearchState extends State<MySearchBar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      child: TextField(
        autofocus: true,
        decoration: const InputDecoration(
          hintText: "搜索",
          contentPadding: EdgeInsets.only(bottom: 10),
          border: InputBorder.none,
          icon: Icon(Icons.search),
        ),
        onSubmitted: widget.onSubmit,
      ),
    );
  }
}
