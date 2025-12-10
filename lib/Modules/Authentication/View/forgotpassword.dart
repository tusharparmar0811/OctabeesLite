import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/all_models.dart';

import '../../Others/common_widgets.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  _ForgotPasswordPageState createState() => _ForgotPasswordPageState();
}

//test
class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final Color _gradientTop = const Color(0xFF039be6);
  final Color _gradientBottom = const Color(0xFF0299e2);
  final Color _mainColor = const Color(0xFF0181cc);
  final Color _underlineColor = const Color(0xFFCCCCCC);
  String forgotMailId = '';

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: SafeArea(
        child: Scaffold(
            backgroundColor: Colors.white,
            body: AnnotatedRegion<SystemUiOverlayStyle>(
              value: !GetPlatform.isWeb
                  ? GetPlatform.isIOS
                      ? SystemUiOverlayStyle.light
                      : const SystemUiOverlayStyle(
                          statusBarIconBrightness: Brightness.light)
                  : SystemUiOverlayStyle.light,
              child: Stack(
                children: <Widget>[
                  // top blue background gradient
                  Container(
                    height: MediaQuery.of(context).size.height / 3.5,
                    decoration: BoxDecoration(
                        gradient: LinearGradient(
                            colors: [_gradientTop, _gradientBottom],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter)),
                  ),
                  // set your logo here
                  Container(
                      margin: EdgeInsets.fromLTRB(
                          0, MediaQuery.of(context).size.height / 20, 0, 0),
                      alignment: Alignment.topCenter,
                      child: Image.asset('assets/images/scrumbees.png',
                          height: 120)),
                  ListView(
                    children: <Widget>[
                      // create form login
                      Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 5,
                        margin: EdgeInsets.fromLTRB(
                            32,
                            MediaQuery.of(context).size.height / 3.5 - 72,
                            32,
                            0),
                        color: Colors.white,
                        child: Container(
                            margin: const EdgeInsets.fromLTRB(24, 0, 24, 20),
                            child: Column(
                              children: <Widget>[
                                const SizedBox(
                                  height: 40,
                                ),
                                Center(
                                  child: Text(
                                    'FORGOT PASSWORD',
                                    style: TextStyle(
                                        color: _mainColor,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w900),
                                  ),
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                Center(
                                  child: Text(
                                    'Enter your e-mail address below to reset your password.',
                                    style: TextStyle(
                                      color: Colors.grey[600],
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                TextField(
                                  keyboardType: TextInputType.emailAddress,
                                  decoration: InputDecoration(
                                      focusedBorder: UnderlineInputBorder(
                                          borderSide: BorderSide(
                                              color: Colors.grey[600]!)),
                                      enabledBorder: UnderlineInputBorder(
                                        borderSide:
                                            BorderSide(color: _underlineColor),
                                      ),
                                      labelText: 'Email',
                                      labelStyle:
                                          TextStyle(color: Colors.grey[700])),
                                  onChanged: (value) {
                                    forgotMailId = value;
                                  },
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                SizedBox(
                                  width: double.maxFinite,
                                  child: TextButton(
                                      style: ButtonStyle(
                                        backgroundColor: MaterialStateProperty
                                            .resolveWith<Color>(
                                          (Set<MaterialState> states) =>
                                              _mainColor,
                                        ),
                                        overlayColor: MaterialStateProperty.all(
                                            Colors.transparent),
                                        shape: MaterialStateProperty.all(
                                            RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        )),
                                      ),
                                      onPressed: () async {
                                        KIsLoading.value = true;
                                        await SendForgetPasswordMail();
                                        KIsLoading.value = false;
                                      },
                                      child: const Padding(
                                        padding:
                                            EdgeInsets.symmetric(vertical: 5),
                                        child: Text(
                                          'RESET PASSWORD',
                                          style: TextStyle(
                                              fontSize: 16,
                                              color: Colors.white),
                                          textAlign: TextAlign.center,
                                        ),
                                      )),
                                ),
                              ],
                            )),
                      ),
                      const SizedBox(
                        height: 50,
                      ),
                      // create sign up link
                      Center(
                        child: GestureDetector(
                          onTap: () {
                            // Navigator.pop(context);
                            Get.back();

                            // Fluttertoast.showToast(
                            //     msg: 'Click back to login',
                            //     toastLength: Toast.LENGTH_SHORT);
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              Icon(Icons.arrow_back,
                                  size: 16, color: _mainColor),
                              Text(
                                ' Back to login',
                                style: TextStyle(
                                    color: _mainColor,
                                    fontWeight: FontWeight.w700),
                              )
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                    ],
                  )
                ],
              ),
            )),
      ),
    );
  }

  SendForgetPasswordMail() async {
    try {
      var dio = Dio();
      dio.options.receiveDataWhenStatusError = true;
      dio.options.maxRedirects = 0;
      dio.options = BaseOptions(
          receiveDataWhenStatusError: true,
          receiveTimeout: const Duration(minutes: 1),
          headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
            'TenantId': KTenantId,
          });
      UserList user = UserList();
      user.Email = forgotMailId;
      user.TenantId = KTenantId;
      var response = await dio.post('$KURL/api/Manage/ForgotPassword',
          data: user.toJson());
      if (response.data != null) {
        showToastMessage('Password reset link is sent', Type: 1);
        Get.back();
      }
    } catch (ex) {
      showToastMessage('Error in resetting Password', Type: 2);
    }
  }
}
