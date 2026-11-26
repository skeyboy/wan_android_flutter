import 'package:auto_route/auto_route.dart';
import 'package:base/base/base_page.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:network/app_services.dart';
import 'package:network/bean/app_response.dart';
import 'package:network/bean/user_info_entity.dart';
import 'package:provider/provider.dart';

class LoginRegisterPage extends StatefulWidget {
  const LoginRegisterPage({super.key});

  @override
  State<LoginRegisterPage> createState() => _LoginRegisterPageState();
}

class _LoginRegisterPageState extends State<LoginRegisterPage>
    with BasePage<LoginRegisterPage> {
  final TextEditingController nameTextController = TextEditingController();
  final TextEditingController passwordTextController = TextEditingController();
  final TextEditingController repasswordTextController =
      TextEditingController();

  final Key loginBtnKey = GlobalKey();
  final Key modeBtnKey = GlobalKey();

  bool isLogin = true;

  @override
  void dispose() {
    nameTextController.dispose();
    passwordTextController.dispose();
    repasswordTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("登录/注册", style: TextStyle(color: Colors.white)),
        backgroundColor: Theme.of(context).primaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: TextField(
              controller: nameTextController,
              decoration: const InputDecoration(
                contentPadding: EdgeInsets.symmetric(
                  vertical: 4,
                  horizontal: 8,
                ),
                hintText: "用户名",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(4)),
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: TextField(
              controller: passwordTextController,
              obscureText: true,
              decoration: const InputDecoration(
                contentPadding: EdgeInsets.symmetric(
                  vertical: 4,
                  horizontal: 8,
                ),
                hintText: "密码",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(4)),
                ),
              ),
            ),
          ),
          if (!isLogin)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: TextField(
                controller: repasswordTextController,
                obscureText: true,
                decoration: const InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 4,
                    horizontal: 8,
                  ),
                  hintText: "确认密码",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(4)),
                  ),
                ),
              ),
            ),
          Container(
            key: loginBtnKey,
            alignment: Alignment.center,
            child: TextButton(
              onPressed: _onLoginOrRegister,
              child: Text(isLogin ? "登录" : "注册"),
            ),
          ),
          Container(
            key: modeBtnKey,
            alignment: Alignment.center,
            child: TextButton(
              onPressed: _onChangeMode,
              child: Text(isLogin ? "没有账号？去注册" : "已有账号？去登录"),
            ),
          ),
        ],
      ),
    );
  }

  void _onChangeMode() {
    setState(() {
      isLogin = !isLogin;
    });
  }

  Future<void> _onLoginOrRegister() async {
    FocusScope.of(context).unfocus();
    showLoadingDialog();

    final services = context.read<AppServices>();
    final username = nameTextController.text.trim();
    final password = passwordTextController.text.trim();
    final AppResponse<UserInfoEntity> response = isLogin
        ? await services.repository.login(username, password)
        : await services.repository.register(
            username,
            password,
            repasswordTextController.text.trim(),
          );

    if (!mounted) {
      return;
    }
    dismissLoading();

    if (response.isSuccessful) {
      services.user.loginSuccess(response.data!);
      Fluttertoast.showToast(msg: isLogin ? "登录成功" : "注册成功");
      context.pop(true);
    } else {
      Fluttertoast.showToast(
        msg: isLogin
            ? "登录失败：${response.errorMsg}"
            : "注册失败：${response.errorMsg}",
      );
    }
  }
}
