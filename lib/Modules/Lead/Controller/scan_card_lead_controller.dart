import 'dart:io';

import 'package:get/get.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/all_models.dart';

class ScanCardLeadController extends GetxController {
  List<String> headerList = [
    'Select',
    'Business Name',
    'Customer Name',
    'Email',
    'Contact Number',
    'Alternate Number',
    'Address 1',
    'Address 2',
    'ZipCode',
    'Add To Remarks'
  ];
  var ocrRows = <AdditionalFieldListModel>[].obs;
  List<String> wordsToRemove = [
    'email',
    'e-mail',
    'ph',
    'phone',
    'address',
    'web',
    'website',
    'contact',
    'contact-no',
    'no',
    ':'
  ];
  List<String> addressIdentifiers = [
    'near',
    'behind',
    'b/h',
    'oppo',
    'opposite',
    'circle',
    'building',
    'apartment',
    'shop',
    'street',
    'avenue',
    'road',
    'house',
    'mill',
    'plant',
    'complex',
    'area'
  ];
  @override
  Future<void> onReady() async {
    await freshScan();
    super.onReady();
  }

  freshScan() async {
    ocrRows.clear();
    await scanCard();
  }

  scanBackSide() async {
    await scanCard();
  }

  scanCard() async {
    try {
      update();
      final picker = ImagePicker();
      var image = await picker.pickImage(source: ImageSource.camera);
      if (image != null) {
        KIsLoading.value = true;
        final inputImage = InputImage.fromFile(File(image.path));
        final textRecognizer =
            TextRecognizer(script: TextRecognitionScript.latin);
        final RecognizedText recognizedText =
            await textRecognizer.processImage(inputImage);
        if (recognizedText.text != '') {
          var tempStringList = recognizedText.text.split('\n');

          for (var single in tempStringList) {
            single = replaceKeywords(single.replaceAll(':', ''));
            var item = AdditionalFieldListModel();
            item.FieldName = single;
            var checkAddress = doesContainAddressIdentifier(single);

            if (!checkAlreadyFieldForExist('Address 1') && checkAddress) {
              item.FieldFor = 'Address 1';
              item.FieldName = single;
            } else if (!checkAlreadyFieldForExist('Address 2') &&
                checkAddress) {
              item.FieldFor = 'Address 2';
              item.FieldName = single;
            } else if (!checkAlreadyFieldForExist('Email')) {
              var emailList = extractEmails(single.replaceAll(' ', ''));
              if (emailList.isNotEmpty) {
                item.FieldFor = 'Email';
                item.FieldName = emailList.join();
              }
            } else if (!checkAlreadyFieldForExist('Contact Number')) {
              var phoneList = extractPhoneNo(single.replaceAll(' ', ''));
              if (phoneList.isNotEmpty) {
                item.FieldFor = 'Contact Number';
                item.FieldName = phoneList.join();
              }
            } else if (!checkAlreadyFieldForExist('Alternate Number')) {
              var phoneList = extractPhoneNo(single.replaceAll(' ', ''));
              if (phoneList.isNotEmpty) {
                item.FieldFor = 'Alternate Number';
                item.FieldName = phoneList.join();
              }
            }
            ocrRows.add(item);
          }
        }
      }
    } on Exception catch (e) {
      InsertLog(e);
    }
    KIsLoading.value = false;
    ocrRows.refresh();
    update();
  }

  List<String?> extractEmails(String text) {
    final RegExp emailRegExp =
        RegExp(r'\b[\w\.-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\b');
    Iterable<Match> matches = emailRegExp.allMatches(text);
    return matches.map((match) => match.group(0)).toList();
  }

  List<String?> extractPhoneNo(String text) {
    final RegExp mobRegExp = RegExp(r'(\+?\d{1,3}\s?\d{10})');
    Iterable<Match> matches = mobRegExp.allMatches(text);
    return matches.map((match) => match.group(0)).toList();
  }

  replaceKeywords(String text) {
    try {
      List<String> words = text.split(' ');
      List<String> filteredWords = words
          .where((word) => !wordsToRemove.contains(word.toLowerCase()))
          .toList();
      text = filteredWords.join(' ');
    } on Exception catch (e) {
      InsertLog(e);
    }
    return text;
  }

  bool doesContainAddressIdentifier(String inputAddress) {
    for (String identifier in addressIdentifiers) {
      if (inputAddress.toLowerCase().contains(identifier)) {
        return true; // Return true as soon as a match is found
      }
    }
    return false; // No match found in the input address
  }

  bool checkAlreadyFieldForExist(String fieldFor) {
    return ocrRows.where((p0) => p0.FieldFor == fieldFor).isNotEmpty;
  }

  goToLead() {
    Map map = {
      'CardScanDetails': ocrRows.toJson(),
    };
    Get.offAndToNamed(Routes.EDIT_LEAD, arguments: map);
  }
}
