// import 'package:localstore/localstore.dart';
// ignore_for_file: non_constant_identifier_names

import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Storage {
  // final db = Localstore.instance;
  // final String defaultId = '0';

  Future<bool> _SetStorage(String key, String value) async {
    // await db.collection(key).doc(defaultId).set({'value': value});

    var prefs = await SharedPreferences.getInstance();
    // int counter = (prefs.getInt('counter') ?? 0) + 1;

    return await prefs.setString(key, value);
  }

  Future<String> getItem(String key) async {
    // db.collection(key).stream.map((event) {
    //   debugger();
    // });

    var prefs = await SharedPreferences.getInstance();
    // int counter = (prefs.getInt('counter') ?? 0) + 1;
    return prefs.getString(key) ?? '';
  }

  Future<bool> setItem(String key, String value) {
    return _SetStorage(key, value);
  }

  Future<bool> ClearCookie(String key) async {
    var prefs = await SharedPreferences.getInstance();
    return prefs.remove(key);
  }

  Future<bool> RemoveAllCookie() async {
    var prefs = await SharedPreferences.getInstance();
    String? firebaseToken = prefs.getString('FirebaseToken');
    var localeString = prefs.getString('CurrentLocale');
    prefs.clear();
    await prefs.setString('FirebaseToken', firebaseToken ?? '');
    await prefs.setString('CurrentLocale', localeString ?? '');
    return true;
  }

  Future<bool> RemoveOtherAllCookies() async {
    KTenantId = '';
    var prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey('FirebaseToken')) {
      var tenantCode = prefs.getString('TenantCode');
      var currentLocale = prefs.getString('CurrentLocale');
      var imagePath = prefs.getString('LogoPath');
      var userName = prefs.getString('UserName');
      var apiURL = prefs.getString('TenantAPIURL');
      var tenantId = prefs.getString('TenantId');
      var loginHistoryId = prefs.getString('LoginHistoryId');
      String? firebaseToken = prefs.getString('FirebaseToken');
      prefs.clear();
      KTenantCode = tenantCode ?? '';
      KTenantId = tenantId ?? '';
      KToken = '';
      KTimezoneId = '';
      KUserId = '';
      await prefs.setString('CurrentLocale', currentLocale ?? '');
      await prefs.setString('TenantCode', tenantCode ?? '');
      await prefs.setString('LogoPath', imagePath ?? '');
      await prefs.setString('UserName', userName ?? '');
      await prefs.setString('TenantAPIURL', apiURL ?? '');
      await prefs.setString('TenantId', tenantId ?? '');
      await prefs.setString('FirebaseToken', firebaseToken ?? '');
      await prefs.setString('LoginHistoryId', loginHistoryId ?? '');
    }
    return true;
  }
}
