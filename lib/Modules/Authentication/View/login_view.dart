import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Authentication/Controller/login_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/Services/storage_service.dart';

import '../../Others/app_routes.dart';

late LogInController _controller;
// declaring variables
var email = '';
var password = '';
RxBool _obscureText = true.obs;
IconData _iconVisible = Icons.visibility_off;
var localStorage = Storage();
//end Declaration

class LogInPage extends StatefulWidget {
  const LogInPage({super.key});

  @override
  State<LogInPage> createState() => _LogInPageState();
}

class _LogInPageState extends State<LogInPage> {
  @override
  void initState() {
    _controller = Get.put(LogInController());
    super.initState();
    WidgetsFlutterBinding.ensureInitialized();
    _controller.setLogo();
  }

  final _formKey = GlobalKey<FormState>();

  final Color _gradientTop = const Color(0xFF039be6);

  final Color _gradientBottom = const Color(0xFF0299e2);

  final Color _mainColor = const Color(0xFF0181cc);

  final Color _underlineColor = const Color(0xFFCCCCCC);

  void _toggleObscureText() {
    //this method used for the Password show/hide
    _obscureText.value = !_obscureText.value;
    if (_obscureText.value) {
      _iconVisible = Icons.visibility_off;
    } else {
      _iconVisible = Icons.visibility;
    }
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: AnnotatedRegion<SystemUiOverlayStyle>(
          value: !kIsWeb
              ? Platform.isIOS
                  ? SystemUiOverlayStyle.light
                  : const SystemUiOverlayStyle(
                      statusBarIconBrightness: Brightness.light)
              : const SystemUiOverlayStyle(
                  statusBarIconBrightness: Brightness.light),
          child: Stack(
            children: <Widget>[
              // top blue background gradient
              Container(
                height: MediaQuery.of(context).size.height / 3.5,
                decoration: BoxDecoration(
                  image: KTenantCode.toLowerCase() == 'theme'
                      ? const DecorationImage(
                          image: NetworkImage(
                              'https://theme.octabees.com/content/images/bg.jpg'),
                          fit: BoxFit.cover,
                        )
                      : null,
                  gradient: LinearGradient(
                      colors: [_gradientTop, _gradientBottom],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter),
                ),
                child: Obx(
                  () => Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.fromLTRB(5, 10, 5, 40),
                    child: CachedNetworkImage(
                      fit: BoxFit.scaleDown,
                      height: 150,
                      imageUrl: _controller.imagePath.string,
                      progressIndicatorBuilder:
                          (context, url, downloadProgress) => const Center(
                              child:
                                  CupertinoActivityIndicator.partiallyRevealed(
                        color: Colors.white,
                      )),
                      errorWidget: (context, url, error) =>
                          const Icon(Icons.error),
                    ),
                  ),
                ),
              ),
              // set your logo here
              ListView(
                children: <Widget>[
                  // create form login
                  AutofillGroup(
                    child: Form(
                      key: _formKey,
                      autovalidateMode: AutovalidateMode.disabled,
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 5,
                        margin: EdgeInsets.only(
                            left: 32,
                            top: MediaQuery.of(context).size.height / 3.5 - 30,
                            right: 32,
                            bottom: 0),
                        child: Container(
                          margin: const EdgeInsets.fromLTRB(24, 0, 24, 20),
                          child: Column(
                            children: <Widget>[
                              const SizedBox(
                                height: 40,
                              ),
                              Center(
                                child: Text(
                                  'signIn'.tr,
                                  style: TextStyle(
                                      color: _mainColor,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w900),
                                ),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              TextFormField(
                                controller: _controller.userNameController,
                                autofocus: _controller.autoFillValues.isFalse,
                                onFieldSubmitted: (v) => onFormSubmit(),
                                autofillHints: const [AutofillHints.username],
                                enableSuggestions: true,
                                validator: (val) =>
                                    TextFormFieldValidator(val, 'userName'.tr),
                                keyboardType: TextInputType.emailAddress,
                                onChanged: (value) {
                                  email = value;
                                },
                                decoration: TextInputDecoration(
                                    _underlineColor, 'userName'.tr, null),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              Obx(
                                () => TextFormField(
                                  onFieldSubmitted: (v) => onFormSubmit(),
                                  autofocus: _controller.autoFillValues.isTrue,
                                  autofillHints: const [AutofillHints.password],
                                  enableSuggestions: true,
                                  validator: (val) => TextFormFieldValidator(
                                      val, 'password'.tr),
                                  obscureText: _obscureText.value,
                                  onChanged: (value) {
                                    password = value;
                                  },
                                  decoration: TextInputDecoration(
                                    _underlineColor,
                                    'password'.tr,
                                    IconButton(
                                      icon: Icon(_iconVisible,
                                          color: Colors.grey[700], size: 20),
                                      onPressed: () {
                                        _toggleObscureText();
                                      },
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              // Align(
                              //   alignment: Alignment.centerRight,
                              //   child: GestureDetector(
                              //     child: Text(
                              //       'Forgot Password'.tr,
                              //       style: const TextStyle(fontSize: 13),
                              //     ),
                              //     onTap: () {
                              //       FocusManager.instance.primaryFocus?.unfocus();
                              //       // Get.toNamed(Routes.FORGETPAGE);
                              //       showToastMessage(
                              //           Type: 3,
                              //           'This Functionality Will Be Available Soon');
                              //     },
                              //   ),
                              // ),
                              // const SizedBox(
                              //   height: 40,
                              // ),
                              commonButton(
                                icon: FontAwesome.arrow_right_to_bracket_solid,
                                label: 'logIn'.tr,
                                onPressed: () => onFormSubmit(),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 50,
                  ),
                  Center(
                    child: Wrap(
                      children: <Widget>[
                        Text('Back To '.tr),
                        GestureDetector(
                          behavior: HitTestBehavior.translucent,
                          child: Text(
                            'companyCode'.tr,
                            style: TextStyle(
                                color: _mainColor, fontWeight: FontWeight.w700),
                          ),
                          onTap: () async {
                            _controller.imagePath.value =
                                await backToCompanyCode();
                          },
                        )
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Center(
                    child: Wrap(
                      children: <Widget>[
                        GestureDetector(
                          behavior: HitTestBehavior.translucent,
                          child: const Text(
                            'Forgot Password ?',
                            style: TextStyle(
                                color: Color(0xFFFF0000),
                                fontWeight: FontWeight.w500),
                          ),
                          onTap: () async {
                            Get.toNamed(Routes.FORGOTPASSWORD);
                          },
                        )
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> onFormSubmit() async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (_formKey.currentState!.validate()) {
      KIsLoading.value = true;
      email = email.hasValue ? email : _controller.userNameController.text;
      await _controller.login(false, email, password);
      KIsLoading.value = false;
    }
  }
}
