// ignore_for_file: non_constant_identifier_names, constant_identifier_names

import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:universal_io/io.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Services/common_services.dart';
import '../../Services/storage_service.dart';
import '../../all_models.dart';
import 'app_routes.dart';

/// most used function to show ProductLine|category|subcategory format for View purpose
String getFormatedProductLineCategoryName(
  String? ProductLine,
  String? Category,
  String? Subcategory,
) {
  if (Subcategory != null && Subcategory.isNotEmpty) {
    return '${ProductLine ?? ""} | ${Category ?? ""} | $Subcategory';
  } else {
    if (Category != null && Category.isNotEmpty) {
      return '$ProductLine | $Category';
    } else if (ProductLine != null && ProductLine.isNotEmpty) {
      return ProductLine;
    } else {
      return '';
    }
  }
}

/// used to show assignee in without its Ids with comma seprated format
String SetAssigneeToList(String? AssignTo) {
  if (AssignTo != null && AssignTo.isNotEmpty) {
    var AssignedList = AssignTo.split(',');
    var ReturnList = [];

    for (var element in AssignedList) {
      var splitList = element.split('//');
      ReturnList.add(splitList[0]);
    }
    return ReturnList.join(', ');
  } else {
    return '';
  }
}

/// convert SQL DateTime to Date or time or datetime but the output is in String
String GetDateInFormat(
  DateTime? SqlDate, {
  bool showOnlyTime = false,
  bool showDateTime = false,
  bool showNA = false,
}) {
  //by default it will return date & if showonlyTime is true then it will return only time format & if showDateTime is true then it will return only date and time both
  try {
    if (SqlDate != null) {
      var dateFormate = DateFormat('dd/MM/yyyy'); //by default
      String kDate = dateFormate.format(SqlDate);

      var timeFormate = DateFormat('hh:mm a');
      String kTime = timeFormate.format(SqlDate);

      var datetimeFormate = DateFormat('dd/MM/yyyy hh:mm a');
      String kDateTime = datetimeFormate.format(SqlDate);

      String result = showOnlyTime
          ? kTime.toString()
          : showDateTime
              ? kDateTime.toString()
              : kDate.toString();
      return result;
    } else {
      if (showNA) {
        return 'N/A';
      } else {
        return '';
      }
    }
  } catch (ex) {
    rethrow;
  }
}

/// convert String date from API side to date format and then convert to String fro View perpose
String GetDateInFormatfromString(
  String? SqlDate, {
  bool showOnlyTime = false,
  bool showDateTime = false,
}) {
  try {
    if (SqlDate != null && SqlDate.isNotEmpty) {
      var dt = DateTime.tryParse(SqlDate);
      if (dt != null) {
        var formatter = DateFormat('dd/MM/yyyy');
        String formatted = formatter.format(dt); // Save this to DB

        var timeFormat = DateFormat('hh:mm a');
        String kTime = timeFormat.format(dt);

        var datetimeFormat = DateFormat('dd/MM/yyyy hh:mm a');
        String kDateTime = datetimeFormat.format(dt);

        String result = showOnlyTime
            ? kTime.toString()
            : showDateTime
                ? kDateTime.toString()
                : formatted.toString();
        return result;
      }
      return '';
    } else {
      return '';
    }
  } on Exception {
    rethrow;
  }
}

Future<bool> CheckConnectivity() async {
  try {
    final result = await InternetAddress.lookup('google.com');
    return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
  } on SocketException catch (_) {
    return false;
  }
}

TextFormFieldValidator(
  String? val,
  String FieldName,
) {
  if (val == null || val.isEmpty || val.trim() == '') {
    return 'Please Enter $FieldName';
  }
  return null;
}

///extension created to getcolor for flutter based on string name or hex
/// Mostly used in Status widget
class HexColor extends Color {
  static int _getColorFromHex(String hexColor) {
    if (!hexColor.contains('#')) {
      hexColor =
          ColorPallet[hexColor.toLowerCase().replaceAll(' ', '')] ?? '#808080';
    }

    hexColor = hexColor.toUpperCase().replaceAll('#', '');
    if (hexColor.length == 6) {
      hexColor = 'FF$hexColor';
    }
    return int.parse(hexColor, radix: 16);
  }

  HexColor(final String hexColor) : super(_getColorFromHex(hexColor));
}

void launchURL({required String url, String? action = 'tel'}) async {
  try {
    var Url = Uri(scheme: action, path: url);
    await launchUrl(Url, mode: LaunchMode.externalApplication);
  } catch (ex) {
    showToastMessage('Unable To Complete Task', Type: 2);
  }
}

///color pallet to convert color to hex in flutter compitible code
const Map<String, String> ColorPallet = {
  'black': '#000000',
  'silver': '#C0C0C0',
  'gray': '#808080',
  'white': '#FFFFFF',
  'maroon': '#800000',
  'red': '#FF0000',
  'purple': '#800080',
  'fuchsia': '#FF00FF',
  'green': '#008000',
  'lime': '#00FF00',
  'olive': '#808000',
  'yellow': '#FFFF00',
  'navy': '#000080',
  'blue': '#0000FF',
  'teal': '#008080',
  'aqua': '#00FFFF',
  'aliceblue': '#f0f8ff',
  'antiquewhite': '#faebd7',
  'aquamarine': '#7fffd4',
  'azure': '#f0ffff',
  'beige': '#f5f5dc',
  'bisque': '#ffe4c4',
  'blanchedalmond': '#ffebcd',
  'blueviolet': '#8a2be2',
  'brown': '#a52a2a',
  'burlywood': '#deb887',
  'cadetblue': '#5f9ea0',
  'chartreuse': '#7fff00',
  'chocolate': '#d2691e',
  'coral': '#ff7f50',
  'cornflowerblue': '#6495ed',
  'cornsilk': '#fff8dc',
  'crimson': '#dc143c',
  'cyan': '#00ffff',
  'darkblue': '#00008b',
  'darkcyan': '#008b8b',
  'darkgoldenrod': '#b8860b',
  'darkgray': '#a9a9a9',
  'darkgreen': '#006400',
  'darkgrey': '#a9a9a9',
  'darkkhaki': '#bdb76b',
  'darkmagenta': '#8b008b',
  'darkolivegreen': '#556b2f',
  'darkorange': '#ff8c00',
  'darkorchid': '#9932cc',
  'darkred': '#8b0000',
  'darksalmon': '#e9967a',
  'darkseagreen': '#8fbc8f',
  'darkslateblue': '#483d8b',
  'darkslategray': '#2f4f4f',
  'darkslategrey': '#2f4f4f',
  'darkturquoise': '#00ced1',
  'darkviolet': '#9400d3',
  'deeppink': '#ff1493',
  'deepskyblue': '#00bfff',
  'dimgray': '#696969',
  'dimgrey': '#696969',
  'dodgerblue': '#1e90ff',
  'firebrick': '#b22222',
  'floralwhite': '#fffaf0',
  'forestgreen': '#228b22',
  'gainsboro': '#dcdcdc',
  'ghostwhite': '#f8f8ff',
  'gold': '#ffd700',
  'goldenrod': '#daa520',
  'greenyellow': '#adff2f',
  'grey': '#808080',
  'honeydew': '#f0fff0',
  'hotpink': '#ff69b4',
  'indianred': '#cd5c5c',
  'indigo': '#4b0082',
  'ivory': '#fffff0',
  'khaki': '#f0e68c',
  'lavender': '#e6e6fa',
  'lavenderblush': '#fff0f5',
  'lawngreen': '#7cfc00',
  'lemonchiffon': '#fffacd',
  'lightblue': '#add8e6',
  'lightcoral': '#f08080',
  'lightcyan': '#e0ffff',
  'lightgoldenrodyellow': '#fafad2',
  'lightgray': '#d3d3d3',
  'lightgreen': '#90ee90',
  'lightgrey': '#d3d3d3',
  'lightpink': '#ffb6c1',
  'lightsalmon': '#ffa07a',
  'lightseagreen': '#20b2aa',
  'lightskyblue': '#87cefa',
  'lightslategray': '#778899',
  'lightslategrey': '#778899',
  'lightsteelblue': '#b0c4de',
  'lightyellow': '#ffffe0',
  'limegreen': '#32cd32',
  'linen': '#faf0e6',
  'magenta': '#ff00ff',
  'mediumaquamarine': '#66cdaa',
  'mediumblue': '#0000cd',
  'mediumorchid': '#ba55d3',
  'mediumpurple': '#9370db',
  'mediumseagreen': '#3cb371',
  'mediumslateblue': '#7b68ee',
  'mediumspringgreen': '#00fa9a',
  'mediumturquoise': '#48d1cc',
  'mediumvioletred': '#c71585',
  'midnightblue': '#191970',
  'mintcream': '#f5fffa',
  'mistyrose': '#ffe4e1',
  'moccasin': '#ffe4b5',
  'navajowhite': '#ffdead',
  'oldlace': '#fdf5e6',
  'olivedrab': '#6b8e23',
  'orange': '#ffa500',
  'orangered': '#ff4500',
  'orchid': '#da70d6',
  'palegoldenrod': '#eee8aa',
  'palegreen': '#98fb98',
  'paleturquoise': '#afeeee',
  'palevioletred': '#db7093',
  'papayawhip': '#ffefd5',
  'peachpuff': '#ffdab9',
  'peru': '#cd853f',
  'pink': '#ffc0cb',
  'plum': '#dda0dd',
  'powderblue': '#b0e0e6',
  'rosybrown': '#bc8f8f',
  'royalblue': '#4169e1',
  'saddlebrown': '#8b4513',
  'salmon': '#fa8072',
  'sandybrown': '#f4a460',
  'seagreen': '#2e8b57',
  'seashell': '#fff5ee',
  'sienna': '#a0522d',
  'skyblue': '#87ceeb',
  'slateblue': '#6a5acd',
  'slategray': '#708090',
  'slategrey': '#708090',
  'snow': '#fffafa',
  'springgreen': '#00ff7f',
  'steelblue': '#4682b4',
  'tan': '#d2b48c',
  'thistle': '#d8bfd8',
  'tomato': '#ff6347',
  'turquoise': '#40e0d0',
  'violet': '#ee82ee',
  'wheat': '#f5deb3',
  'whitesmoke': '#f5f5f5',
  'yellowgreen': '#9acd32',
};

/// use `isEmpty` or `hasValue` as the extension for String? also has Guid Empty method
@Deprecated(
    'This method is old try using the Extension file as a datatype\'s property')
bool IsNullOrEmpty(String? checkString, {checkGuidEmpty = false}) {
  if ((checkString ?? '').replaceAll(' ', '') != '' && checkString != 'null') {
    if (checkGuidEmpty &&
        checkString == '00000000-0000-0000-0000-000000000000') {
      return true;
    } else {
      return false;
    }
  } else {
    return true;
  }
}

// this is used in modules where from backend they did not provided the color
// fro Example `leave,exepese`
Color? GetStatusColor(String? StatusName) {
  Color? newColor;
  if (StatusName == null) {
    newColor = Colors.black;
  } else if (StatusName.toLowerCase().replaceAll(' ', '') ==
          'pending'.toLowerCase().replaceAll(' ', '') &&
      kOrderType == 'Leave') {
    newColor = const Color(0xFFf39c12);
  } else if (StatusName.toLowerCase().replaceAll(' ', '') ==
      'pending'.toLowerCase().replaceAll(' ', '')) {
    // newColor = Colors.deepOrangeAccent; //#f39c12
    newColor = const Color(0xFFf39c12);
  } else if (StatusName.toLowerCase().replaceAll(' ', '') ==
      'completed'.toLowerCase().replaceAll(' ', '')) {
    newColor = const Color(0xFF4CAF50);
  } else if (StatusName.toLowerCase().replaceAll(' ', '') ==
      'approved'.toLowerCase().replaceAll(' ', '')) {
    newColor = Colors.green;
  } else if (StatusName.toLowerCase().replaceAll(' ', '') ==
      'rescheduled'.toLowerCase().replaceAll(' ', '')) {
    newColor = Colors.blueGrey;
  } else if (StatusName.toLowerCase().replaceAll(' ', '') ==
      'sentback'.toLowerCase().replaceAll(' ', '')) {
    newColor = Colors.blue;
  } else if (StatusName.toLowerCase().replaceAll(' ', '') ==
      'inprogress'.toLowerCase().replaceAll(' ', '')) {
    newColor = const Color(0xFF795548);
  } else if (StatusName.toLowerCase().replaceAll(' ', '') ==
      'cancelled'.toLowerCase().replaceAll(' ', '')) {
    newColor = Colors.red;
  } else if (StatusName.toLowerCase().replaceAll(' ', '') ==
      'rejected'.toLowerCase().replaceAll(' ', '')) {
    newColor = Colors.red;
  } else if (StatusName.toLowerCase().replaceAll(' ', '') ==
      'reassigned'.toLowerCase().replaceAll(' ', '')) {
    newColor = Colors.purple;
  } else if (StatusName.toLowerCase().replaceAll(' ', '') ==
      'submitted'.toLowerCase().replaceAll(' ', '')) {
    newColor = Colors.blue;
  }
  return newColor;
}

/// used to show icon which stored in Our system online as per clinet
String getIconByExtension(String documentType) {
  String icon = '';
  String imgurl = '$KURL/Content/Images/Icons/';
  if (documentType == '') {
    return '';
  }
  if ((documentType).toLowerCase() == 'folder') {
    icon = '${imgurl}folder.png';
  } else if ((documentType).toLowerCase() == '.pdf') {
    icon = '${imgurl}pdffile.png';
  } else if ((documentType).toLowerCase() == '.txt') {
    icon = '${imgurl}txtfile.png';
  } else if ((documentType).toLowerCase() == '.png') {
    icon = '${imgurl}pngfile.png';
  } else if ((documentType).toLowerCase() == '.doc' ||
      (documentType).toLowerCase() == '.docx') {
    icon = '${imgurl}docfile.png';
  } else if ((documentType).toLowerCase() == '.jpg' ||
      (documentType).toLowerCase() == '.jpeg' ||
      (documentType).toLowerCase() == '.png' ||
      (documentType).toLowerCase() == '.pneg' ||
      (documentType).toLowerCase() == '.jfif') {
    icon = '${imgurl}jpgfile.png';
  } else if ((documentType).toLowerCase() == '.mkv') {
    icon = '${imgurl}videoIcon.png';
  } else if ((documentType).toLowerCase() == '.xlsx' ||
      (documentType).toLowerCase() == '.xls') {
    icon = '${imgurl}xlsfile.png';
  } else if ((documentType).toLowerCase() == '.pptx') {
    icon = '${imgurl}pptxfile.png';
  } else if ((documentType).toLowerCase() == '.ppt') {
    icon = '${imgurl}pptfile.png';
  } else if ((documentType).toLowerCase() == '.skp') {
    icon = '${imgurl}skpfile.png';
  } else if ((documentType).toLowerCase() == '.dwg') {
    icon = '${imgurl}dwgfile.png';
  } else if ((documentType).toLowerCase() == '.dwt') {
    icon = '${imgurl}dwtfile.png';
  } else if ((documentType).toLowerCase() == '.pvprj') {
    icon = '${imgurl}pvprjfile.png';
  } else if ((documentType).toLowerCase() == '.zip') {
    icon = '${imgurl}zipfile.png';
  } else if ((documentType).toLowerCase() == '.rar') {
    icon = '${imgurl}rarfile.png';
  } else if ((documentType).toLowerCase() == '.exe') {
    icon = '${imgurl}exeicon.png';
  } else if ((documentType).toLowerCase() == '.sql') {
    icon = '${imgurl}sqlIcon.png';
  } else if ((documentType).toLowerCase() == '.csv') {
    icon = '${imgurl}csvfile.png';
  } else if ((documentType).toLowerCase() == '.gif') {
    icon = '${imgurl}giffile.png';
  } else if ((documentType).toLowerCase() == '.mp4') {
    icon = '${imgurl}mp4file.png';
  } else if ((documentType).toLowerCase() == '.mp3') {
    icon = '${imgurl}mp3file.png';
  } else if ((documentType).toLowerCase() == '.avi') {
    icon = '${imgurl}avifile.png';
  } else if ((documentType).toLowerCase() == '.flv') {
    icon = '${imgurl}flvfile.png';
  } else if ((documentType).toLowerCase() == '.wmv') {
    icon = '${imgurl}wmvfile.png';
  } else if ((documentType).toLowerCase() == '.mov') {
    icon = '${imgurl}movfile.png';
  } else if ((documentType).toLowerCase() == '.layout') {
    icon = '${imgurl}layoutfile.png';
  } else if ((documentType).toLowerCase() == '.cdr') {
    icon = '${imgurl}cdrfile.png';
  } else if ((documentType).toLowerCase() == '.pan') {
    icon = '${imgurl}panfile.png';
  } else if ((documentType).toLowerCase() == '.dae') {
    icon = '${imgurl}daefile.png';
  } else if ((documentType).toLowerCase() == '.rbz') {
    icon = '${imgurl}rbzfile.png';
  } else if ((documentType).toLowerCase() == '.ond') {
    icon = '${imgurl}ondfile.png';
  } else {
    icon = '${imgurl}unknown-file.png';
  }
  return icon;
}

String uint8ListTob64(Uint8List uint8list) {
  String base64String = base64Encode(uint8list);
  String header = 'data:image/png;base64,';
  return header + base64String;
}
// #region used for checking Rights whcih include API call hit at login time onky

getModuleDetails() async {
  try {
    var response = await APIRepository()
        .GetDetailsWithoutId('RoleRights', 'GetModuleDetails');
    if (response != null) {
      await Storage().setItem('ModuleHideList', jsonEncode(response));
      kModuleHideList = List<ModuleSubScreens>.from(
          response.map((x) => ModuleSubScreens.fromJson(x)));
    }
  } catch (ex) {
    InsertLog(ex);
    rethrow;
  }
}

getRightsByUserRole() async {
  try {
    var jsonencoded = json.encode(KUserRole.split(',').toList());
    var response = await APIRepository()
        .SaveData('RoleRights', 'GetRightByRole', jsonencoded);
    if (response != null) {
      await Storage().setItem('RoleRights', jsonEncode(response));
      kRights = RightsViewModel.fromJson(response);
    }
  } catch (ex) {
    InsertLog(ex);
    rethrow;
  }
}

bool hasRights(String screenCode, String rightCode) {
  var constUserRights = kRights.UserRights.where((element) =>
      (element.ScreenCode.trim().toLowerCase() ==
          screenCode.trim().toLowerCase()) &&
      (element.RightCode.trim().toLowerCase() ==
          rightCode.trim().toLowerCase())).toList();
  if (constUserRights.isNotEmpty) {
    return !constUserRights.first.Value;
  } else {
    return false;
  }
}

bool hasCustomerSpecificRights(String screenCode, String rightCode) {
  var constUserRights = kRights.CustomerSpecificRights.where((element) =>
      (element.ScreenCode.trim().toLowerCase() ==
          screenCode.trim().toLowerCase()) &&
      (element.RightCode.trim().toLowerCase() ==
          rightCode.trim().toLowerCase())).toList();
  if (constUserRights.isNotEmpty) {
    return !constUserRights.first.Value;
  } else {
    return false;
  }
}

bool hasRole(String role) {
  return KUserRole.contains(role);
}

bool isModuleVisible(String screenCode) {
  var moduleHidden = kModuleHideList
      .where((element) =>
          element.ScreenCode.toLowerCase().trim() ==
          screenCode.trim().toLowerCase())
      .toList();
  if (moduleHidden.isNotEmpty) {
    return !(moduleHidden.first.IsHidden ?? false);
  } else {
    return false;
  }
}
// #endregion

/// TO Identify the extension is Video or not
/// add more extension as per the requirement
bool isVideo(String? extension) {
  if ((extension ?? '') != '') {
    var videoExtensions =
        '.WEBM ,.MPG, .MP2, .MPEG, .MPE, .MPV ,.OGG ,.MP4, .M4P, .M4V ,.AVI ,.WMV ,.MOV, .QT ,.FLV ,.SWF,.3gp';

    if (videoExtensions
        .toLowerCase()
        .contains((extension ?? '').toLowerCase())) {
      return true;
    } else {
      return false;
    }
  } else {
    return false;
  }
}

/// TO Identify the extension is image or not
/// add more extension as per the requirement
bool isImage(String? extension) {
  if ((extension ?? '') != '') {
    var imageExtensions =
        '.tif, .tiff,.bmp,.jpg, .jpeg,.gif,.png,.eps,.raw, .cr2, .nef, .orf, .sr2';

    if (imageExtensions
        .toLowerCase()
        .contains((extension ?? '').toLowerCase())) {
      return true;
    } else {
      return false;
    }
  } else {
    return false;
  }
}

/// used for get File Size to show
String getFileSizeString({required int bytes, int decimals = 0}) {
  const suffixes = [' b', ' kb', ' mb', ' gb', ' tb'];
  if (bytes == 0) return '0${suffixes[0]}';
  var i = (log(bytes) / log(1024)).floor();
  return ((bytes / pow(1024, i)).toStringAsFixed(decimals)) + suffixes[i];
}

//system wise zipcode validation from systemSetting flag based
int ValidateZipCode(String zipCodeValidationCountryWise, String country,
    List<dynamic> countryData, String zipcode) {
  if (zipCodeValidationCountryWise.hasValue) {
    List<String> countryWiseNumber = zipCodeValidationCountryWise.split(',');
    for (String numCountry in countryWiseNumber) {
      List<String> digit = numCountry.split('-');
      if (digit.isNotEmpty) {
        var filteredCountry =
            countryData.where((element) => element.Name == digit[0]).toList();
        if (filteredCountry.isNotEmpty && filteredCountry[0].Id == country) {
          if (digit.length > 1 &&
              zipcode.length.toString() != digit[1].toString()) {
            return int.tryParse(digit[1]) ?? 0;
          }
        }
      }
    }
  }
  return 0;
}

/// regex to check emailid
validateEmailField(String? value) {
  return RegExp(
          r'^(([^<>()\[\]\\.,;:\s@"]+(\.[^<>()\[\]\\.,;:\s@"]+)*)|(".+"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$')
      .hasMatch(value ?? '');
}

///only used for devlopment purpose to logout to companycode page
Future<String> backToCompanyCode({bool saveNotification = true}) async {
  var localStorage = Storage();
  KURL = '';
  var imagePath = 'https://test.octabees.com/Content/Images/Test/logo.png';
  await localStorage.RemoveAllCookie();
  if (saveNotification) {
    saveNotificationToken(islogin: false);
  }
  Get.offAllNamed(Routes.COMPANYCODE);
  return imagePath;
}

/// to manage order Name in front as some order has Different Name
String getOrderNameToShow(String orderType) {
  if (orderType == 'Quotation') {
    orderType = kQuotationName.string;
  } else if (orderType == 'CustomerOrder') {
    orderType = 'Project';
  } else if (orderType == 'CustomerOrderNew') {
    orderType = 'Customer Order';
  } else if (orderType == 'SubOrder') {
    orderType = 'Beneficiaries';
  } else if (orderType == 'Dealer') {
    orderType = 'Channel Partners';
  } else if (orderType == 'PO' || orderType == 'PurchaseOrder') {
    orderType = 'Purchase Order';
  } else if (orderType == 'PaymentRequest') {
    orderType = 'Payment Request';
  } else if (orderType == 'PurchaseRequisition') {
    orderType = 'Purchase Requisition';
  }
  return orderType;
}

/// in this one it also check order and screen code with Rights
/// mostly used for multiple order screen code check for ex task,order, document,mediagallary
bool checkRightWithVisibility(
    String orderTypeToCheck, String screenCode, String rightCode,
    {String? optionalOrderType}) {
  if ((kOrderType == orderTypeToCheck) ||
      (optionalOrderType != null && (kOrderType == optionalOrderType))) {
    if (isModuleVisible(screenCode)) {
      if (hasRole('Administrator')) {
        return true;
      } else if (hasRights(screenCode, rightCode)) {
        return true;
      }
    }
  }
  return false;
}

double? getDecimalFromPercentage(String? percentamount) {
  if (percentamount.hasValue) {
    if ((percentamount ?? '').contains('%')) {
      var x = percentamount!.split('%');
      return double.tryParse(x[0]);
    }
  }
  return null;
}

bool checkPANValidation(String PANNO) {
  RegExp regExp = RegExp(
    r'^([A-Z]){5}([0-9]){4}([A-Z]){1}?$',
    caseSensitive: false,
    multiLine: false,
  );
  var x = regExp.hasMatch(PANNO);
  return x;
}

/// only used in common service as while saving documents null should be in String
String? checkNullAndReturnNullOrValue(String? checkString) {
  if ((checkString ?? '').replaceAll(' ', '') != '' && checkString != 'null') {
    return checkString;
  } else {
    return 'null';
  }
}

//used every place for get currency in perticular format
getCurrencyFormat(String? CurrencySign, double? Amount) {
  try {
    String? locale;
    Amount ??= 0;
    CurrencySign ??= '';
    if (CurrencySign.hasValue) {
      var currency = kCurrencyList
          .firstWhereOrNull((item) => item.SubValue == CurrencySign);
      if (currency != null) {
        locale = currency.LocaleString;
      }
    }

    var result = NumberFormat.currency(
            locale: locale,
            symbol: '$CurrencySign ',
            decimalDigits: kDecimalPoint)
        .format(Amount);
    return result;
  } catch (ex) {
    InsertLog(ex);
  }
  return NumberFormat.currency(
          symbol: '$CurrencySign ', decimalDigits: kDecimalPoint)
      .format(Amount);
}

/// for managing the clear transision between pages
clearAllCommonVariables() {
  KBasicInfoId.value = '';
  kOrderType = '';
  KJobId.value = '';
  kProductline = '';
  KProjectId.value = '';
  kIsApprovalPending.value = false;
  kIsDisableFields.value = false;
  kShowAddDocument.value = true;
  kShowAddMedia.value = true;
  KIsLoading.value = false;
  KIsLoading.refresh();
}

/// returneed the color for inventory status
getInventoryColor(String? statusName) {
  if (statusName == null) {
    return Colors.yellow.shade700;
  } else if (statusName == 'Pending') {
    return Colors.yellow;
  } else if (statusName == 'Submitted') {
    return Colors.blue;
  } else if (statusName == 'Approved') {
    return Colors.green;
  } else {
    return Colors.white;
  }
}

/// to get number into Double or Float
double parseFloat(dynamic amount) {
  double? value;
  if (amount is double) {
    value = amount;
  } else if (amount is int) {
    value = amount.toDouble();
  } else if (amount is String) {
    value = double.tryParse(amount);
  }
  return value ?? 0.00;
}

/// to get number into Int
int parseInt(dynamic amount) {
  int? value;
  if (amount is double) {
    value = amount.toInt();
  } else if (amount is double?) {
    value = amount.value.toInt();
  } else if (amount is int?) {
    value = amount.value;
  } else if (amount is int) {
    value = amount;
  } else if (amount is String) {
    value = int.tryParse(amount);
  }
  return value ?? 0;
}

// #region used for opening whatsapp in android
///mehtod to open whatsapp using native method
openWhatsApp(String? mobileNumber, {String? message}) async {
  var wpURI = Uri(
    scheme: 'https',
    host: 'wa.me',
    path: createMobileNoForWP(mobileNumber),
    queryParameters: {'text': message.value},
  );

  await launchUrl(wpURI);
}

openViber(String? mobileNumber, {String? message}) async {
  var viberURI = Uri(
    scheme: 'viber',
    host: 'chat',
    path: '',
    queryParameters: {
      'number': createMobileNoForWP(mobileNumber),
      'text': message
    },
  );

  try {
    await launchUrl(viberURI);
  } on Exception {
    showToastMessage('Not able to find Viber in this device!');
  }
}

String createMobileNoForWP(String? mobileNo) {
  String number = mobileNo.string
      .replaceAll(RegExp(r'\D'), '')
      .replaceAll(RegExp('^0+'), '');
  if (!number.contains('+91') && number.length == 10) {
    number = '+91$number';
  }
  return number;
}
// #endregion

/// used in approval page to check the module visibility
List<CategoryModel> getApprovalVisibleModules() {
  List<CategoryModel> categoryData = [];
  List<CategoryModel> visibleModules = [];
  categoryData.add(
    CategoryModel(
      id: 5,
      name: 'Quotation'.tr,
      screenCode: 'QUO_BASIC_INFO',
    ),
  ); //Quotation
  categoryData.add(
    CategoryModel(
      id: 7,
      name: 'CustomerOrderNew'.tr,
      screenCode: 'CUSTNEW_BASIC_INFO',
    ),
  ); //CustomerOrderNew
  categoryData.add(
    CategoryModel(
      id: 6,
      name: 'PurchaseRequisition'.tr,
      screenCode: 'PURCHASEREQUISITION_BASIC',
    ),
  ); //PurchaseRequisition
  categoryData.add(
    CategoryModel(
      id: 1,
      name: 'PurchaseOrder'.tr,
      screenCode: 'PURC_BASIC',
    ),
  ); //PO
  categoryData.add(
    CategoryModel(
      id: 8,
      name: 'WorkOrder'.tr,
      screenCode: 'WorkOrder_BASIC',
    ),
  );// WorkOrder
  categoryData.add(
    CategoryModel(
      id: 9,
      name: 'Receive_Stock'.tr,
      screenCode: 'INVEN_RECEIVE',
    ),
  );//Receive Stock
  categoryData.add(
    CategoryModel(
      id: 4,
      name: 'PaymentRequestForVendor'.tr,
      screenCode: 'PaymentRequest_BASIC',
    ),
  ); //payment request
  categoryData.add(
    CategoryModel(
      id: 4,
      name: 'PaymentRequestForEmployee'.tr,
      screenCode: 'PaymentRequest_BASIC',
    ),
  ); //payment request
  categoryData.add(
    CategoryModel(
      id: 2,
      name: 'Expense'.tr,
      screenCode: 'EXP_BASIC',
    ),
  ); //Expenses
  categoryData.add(
    CategoryModel(
      id: 3,
      name: 'Leave'.tr,
      screenCode: 'HR_LEAVES_BASIC',
    ),
  ); //Leaves
  categoryData.add(
    CategoryModel(
      id: 10,
      name: 'Regularization'.tr,
      screenCode: 'HR_REGULARIZATION_BASIC',
    ),
  );//Regularization
  for (var item in categoryData) {
    if (((hasRights(item.screenCode, 'VIEW') || hasRights(item.screenCode, 'EDIT')) || hasRole('Administrator')) &&
        isModuleVisible(item.screenCode)) {
      visibleModules.add(item);
    }
  }
  return visibleModules;
}

/// this is method to get storage permission for download any files
Future<PermissionStatus> getStoragePermission() async {
  //check first for android 13
  var status = await Permission.manageExternalStorage.status;
  if (status != PermissionStatus.granted) {
    status = await Permission.manageExternalStorage.request();
  }
  //then check for android 8 as 13 has denied
  if (status != PermissionStatus.granted) {
    status = await Permission.storage.status;
    if (status != PermissionStatus.granted) {
      status = await Permission.storage.request();
    }
  }
  return status;
}

/// this will send user to relogin page with autofill username just need to pass password
doReLogin() async {
  KIsLoading.value = true;
  var localStorage = Storage();
  await localStorage.RemoveOtherAllCookies();
  await localStorage.setItem('LoginHistoryId', '');
  await Get.offAllNamed(Routes.LOGIN, arguments: {'AutoFillValues': true});
  KIsLoading.value = false;
}

String formatDuration(
  Duration? duration, {
  bool showHour = true,
  bool showMinutes = true,
  bool showSeconds = true,
}) {
  String outTime = '';
  if (duration == null) {
    return outTime;
  }
  String hours = duration.inHours.toString().padLeft(0, '2');
  String minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
  String seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
  if (showHour) {
    outTime = hours;
  }
  if (showMinutes) {
    outTime = '$outTime:$minutes';
  } else {
    outTime = '$outTime:00';
  }
  if (showSeconds) {
    outTime = '$outTime:$seconds';
  }
  return outTime;
}

///this is latest  method to get storage permission for download any files
Future<bool> storagePermission() async {
  final DeviceInfoPlugin info = DeviceInfoPlugin();
  final AndroidDeviceInfo androidInfo = await info.androidInfo;
  bool havePermission = false;

  if (androidInfo.version.sdkInt > 32) {
    final request = await [
      Permission.videos,
      Permission.photos,
    ].request();

    havePermission =
        request.values.every((status) => status == PermissionStatus.granted);
  } else {
    final status = await Permission.storage.request();
    havePermission = status.isGranted;
  }

  if (!havePermission) {
    // if no permission then open app-setting
    await openAppSettings();
  }

  return havePermission;
}

checkAllThePermission() async {
  try {
    await [
      Permission.notification,
      Permission.location,
      Permission.calendarFullAccess,
      Permission.videos,
      Permission.photos,
      Permission.storage,
      Permission.phone,
    ].request();
  } catch (Exception) {}
}

checkAndUpdatePath(kJSON) {
  var useNewPathForDownloadNUpload = kJSON.containsKey('IsMultipleTenant');
  if (useNewPathForDownloadNUpload) {
    kDocumentLocation = '$KURL/CUD/$KTenantId/Documents/';
    kMediaLocation = '$KURL/CUD/$KTenantId/Images/';
    kExpenseLocation = '$KURL/CUD/$KTenantId/Expense/';
  } else {
    kMediaLocation = '$KURL/Uploads/Images/$KTenantId/';
    kDocumentLocation = '${KURL}Uploads/Documents/$KTenantId/';
    kExpenseLocation = '$KURL/Documents/Expense/$KTenantId/';	
  }
}
