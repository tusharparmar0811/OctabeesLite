// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Authentication/Controller/login_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';

Color _colorWhite = Colors.white;
Color _colorBlue = const Color(0xFF0181cc);
late LogInController logInController;

class CompanyCodePage extends StatefulWidget {
  const CompanyCodePage({Key? key}) : super(key: key);

  @override
  State<CompanyCodePage> createState() => _CompanyCodePageState();
}

class _CompanyCodePageState extends State<CompanyCodePage> {
  final _formKey = GlobalKey<FormState>();

  final _companyCode = ''.obs;

  @override
  void initState() {
    logInController = Get.put(LogInController());
    super.initState();
  }

  // @override
  // void dispose() {
  //   logInController = Get.put(LogInController());
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    final companyCodeTextController = TextEditingController();

    companyCodeTextController.selection = TextSelection.fromPosition(
        TextPosition(offset: companyCodeTextController.text.length));
    return LoadingModel(
      top: true,
      child: Scaffold(
        backgroundColor: _colorWhite,
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            children: <Widget>[
              Obx(
                () => Container(
                  decoration: BoxDecoration(
                    image: _companyCode.toLowerCase() == 'theme'
                        ? const DecorationImage(
                            image: NetworkImage(
                                'https://theme.octabees.com/content/images/bg.jpg'),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  padding: const EdgeInsets.only(top: 60.0),
                  child: Center(
                    child: SizedBox(
                      width: 300,
                      height: 200,
                      child: Image.asset('assets/images/Octabeesfinal.png'),
                    ),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  children: <Widget>[
                    const SizedBox(
                      height: 40,
                    ),
                    Center(
                      child: Text(
                        'companyCode'.tr,
                        style: TextStyle(
                            color: _colorBlue,
                            fontSize: 22,
                            fontWeight: FontWeight.w900),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Form(
                  key: _formKey,
                  child: Container(
                    decoration: BoxDecoration(
                      color: _colorWhite,
                    ),
                    child: TextFormField(
                      onFieldSubmitted: (v) =>
                          onPressSignIn(_companyCode.value),
                      onChanged: (value) {
                        _companyCode.value = value;
                      },
                      autofocus: true,
                      style:
                          const TextStyle(color: Colors.black, fontSize: 20.0),
                      cursorColor: Colors.black,
                      controller: companyCodeTextController,
                      validator: (value) =>
                          TextFormFieldValidator(value, 'Company Code'),
                      decoration: InputDecoration(
                        focusedBorder: const UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey)),
                        enabledBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFFCCCCCC)),
                        ),
                        labelStyle: TextStyle(
                          color: _colorBlue,
                          fontSize: 20.0,
                        ),
                        hintText: 'companyCodeHint'.tr,
                        hintStyle: TextStyle(
                          fontSize: 20.0,
                          color: _colorBlue,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.all(20),
                child: commonButton(
                  // icon: FontAwesome.building_circle_arrow_right,
                  label: ' ${'Go'.tr}',
                  onPressed: () => onPressSignIn(_companyCode.value),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> onPressSignIn(String companyCode) async {
    if (_formKey.currentState!.validate()) {
      KIsLoading.value = true;
      await logInController.checkTenant(false, companyCode);
      KIsLoading.value = false;
    }
  }
}
