import 'dart:developer';

import 'package:drop_down_list/drop_down_list.dart';
import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/Services/translation_service.dart';

List<String> languageList = [];
TranslationService? service;

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  String? currentlanguage;

  @override
  void initState() {
    service = TranslationService();
    languageList.addAll(service!.keys.keys.toList());
    var currentlocale = Get.locale;
    log('Locale: $currentlocale');
    currentlanguage = currentlocale.toString();
    super.initState();
  }

  @override
  void dispose() {
    languageList.clear();
    service = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar('Settings'),
      body: Card(
        margin: const EdgeInsets.all(10),
        color: Colors.white,
        elevation: 5,
        shape: stCardShape,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  'Below fetatures are Experimental Basis! Thank You!',
                  style: TextStyle(color: Colors.red),
                ),
              ),
              SwitchListTile.adaptive(
                  title: const Text('Show Card Wise Structure'),
                  subtitle: const Text(
                      'Apply to Lead, Quotation, Customer Order, Complaint'),
                  value: kShowCardWiseGroupView,
                  onChanged: (bool value) {
                    setState(() {
                      kShowCardWiseGroupView = value;
                    });
                  }),
              ListTile(
                title: Text('Language'.tr),
                trailing: TextButton(
                  onPressed: () async {
                    await showLanguageDropDown((String newLanguage) {
                      setState(() {
                        currentlanguage = newLanguage;
                        Get.appUpdate();
                      });
                    });
                  },
                  child: Text(
                    currentlanguage.value,
                    style: const TextStyle(fontSize: 20),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

showLanguageDropDown(ValueChanged<String> callback) async {
  List<SelectedListItem> dropdownList = [];
  for (var status in languageList) {
    dropdownList.add(SelectedListItem(
      name: status,
      value: status,
      isSelected: false,
    ));
  }
  DropDownState(
    DropDown(
      // submitButtonChild: const Text(
      //   'Update',
      //   style: TextStyle(
      //     fontSize: 16,
      //     fontWeight: FontWeight.bold,
      //   ),
      // ),
      data: dropdownList,
      selectedItems: (List<SelectedListItem> selectedList) async {
        try {
          KIsLoading.value = true;
          if (selectedList.isNotEmpty) {
            Locale? locale;
            var selectedLocale = selectedList[0];
            if (selectedLocale.name == 'hi_IN') {
              locale = const Locale('hi', 'IN');
            } else if (selectedLocale.name == 'en_US') {
              locale = const Locale('en', 'US');
            }
            if (locale != null) {
              Get.updateLocale(locale);
              callback(selectedLocale.name);
            }
          }
        } on Exception {
          rethrow;
        } finally {
          KIsLoading.value = false;
        }
      },
      enableMultipleSelection: false,
    ),
  ).showModal(Get.context);
}
