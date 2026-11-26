import 'package:base/base/base_page.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:network/app_services.dart';
import 'package:provider/provider.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> with BasePage<SettingPage> {
  Future<void> _showLogoutDialog() async {
    final services = context.read<AppServices>();
    if (!services.user.isLoggedIn()) {
      Fluttertoast.showToast(msg: "当前未登录");
      return;
    }

    final result =
        await showDialog<bool>(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: const Text("提示"),
              content: const Text("确定要退出吗？"),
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
        ) ??
        false;

    if (!result) {
      return;
    }
    showLoadingDialog();
    final response = await services.repository.logout();
    if (!mounted) {
      return;
    }
    dismissLoading();
    if (response.isSuccessful) {
      services.user.logout();
      await services.httpGo.clearCookies();
      Fluttertoast.showToast(msg: "已退出登录！");
    } else {
      Fluttertoast.showToast(msg: "退出登录失败-${response.errorMsg}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("系统设置", style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: GestureDetector(
              onTap: _showLogoutDialog,
              behavior: HitTestBehavior.opaque,
              child: SizedBox(
                height: 48,
                width: double.infinity,
                child: Card(
                  child: Container(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.fromLTRB(16, 0, 0, 0),
                    child: const Text("退出登录"),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
