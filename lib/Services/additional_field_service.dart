// ignore_for_file: non_constant_identifier_names

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:octabees/Modules/Lead/Controller/edit_lead_controller.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Services/common_services.dart';

import '../Modules/Others/app_constants.dart';
import '../all_models.dart';

List<Widget> _additionalFieldsWidgetList = [];

List<AdditionalFieldAnswer> subsidyFieldList = [];
List<AdditionalFieldAnswerList> responseAnswer = [];
List<AdditionalFieldAnswer> saveAdditionalAnswerList = [];

EditLeadController _controller = Get.put(EditLeadController());
final TextEditingController latitudeController = TextEditingController();
final TextEditingController longitudeController = TextEditingController();

GetAdditionalFieldsAnswer(Id) async {
  if (Id != '') {
    APIRepository AppService = APIRepository();
    var response = await AppService.GetDetailsById(
        'AdditionalField', 'GetAdditionalFieldsAnswer', Id);

    responseAnswer = List<AdditionalFieldAnswerList>.from(
        response.map((x) => AdditionalFieldAnswerList.fromJson(x))).toList();
  }
  return responseAnswer;
}

clearAdditionalFields() {
  _additionalFieldsWidgetList.clear();
  subsidyFieldList.clear();
  responseAnswer.clear();
  kadditionalFieldValueChanged = false;
}

getValueOfSubsidyField(AdditionalFieldAnswer item) {
  if (item.AdditionalFieldName?.toLowerCase().replaceAll(' ', '') ==
          'Capacity(in KW)'.toLowerCase().replaceAll(' ', '') ||
      item.AdditionalFieldName?.toLowerCase().replaceAll(' ', '') ==
          'Inverter Capacity (kW)'.toLowerCase().replaceAll(' ', '')) {
    subsidyFieldList.add(item);
  }
  if (((item.AdditionalFieldName ?? '').replaceAll(' ', '')).toLowerCase() ==
      ('previouslyinstalledkw')) {
    if (item.Answer.hasValue) {
      kSubsidyExtension = true;
      if (num.tryParse(item.Answer ?? '') != null) {
        kSubsidyExtensionValue = num.parse(item.Answer ?? '0.0');
      }
    } else {
      kSubsidyExtension = false;
      kSubsidyExtensionValue = 0.0;
    }
  }
}

getsubsidyFieldList() async {
  subsidyFieldList.clear();
  for (var item in saveAdditionalAnswerList) {
    await getValueOfSubsidyField(item);
  }
  return subsidyFieldList;
}

dynamic GetAdditionalField(productlineId, moduleName, catgoryId, subCategoryId,
    {String? convertreferenceId}) async {
  try {
    clearAdditionalFields();

    if (convertreferenceId.isEmpty) {
      await GetAdditionalFieldsAnswer(KBasicInfoId.string);
    } else {
      await GetAdditionalFieldsAnswer(convertreferenceId);
    }
    APIRepository http = APIRepository();

    var response = await http.GetAdditionalFields(
        productlineId, moduleName, catgoryId, subCategoryId);
    if (response != null) {
      var additionalfields = List<AdditionalFieldListModel>.from(
        response.map((x) => AdditionalFieldListModel.fromJson(x)),
      ).toList();
      saveAdditionalAnswerList.clear();
      List<AdditionalFieldGroupModel> groupAdditionalList = [];
      try {
        for (var item in additionalfields) {
          //creating Group
          var existedGroup = groupAdditionalList.firstWhereOrNull(
              (element) => element.GroupName == (item.GroupName ?? ''));
          if (existedGroup != null) {
            existedGroup.AdditionalFieldWithAns ??= [];
            existedGroup.AdditionalFieldWithAns!.add(item);
          } else {
            var newGroup = AdditionalFieldGroupModel();
            newGroup.GroupName = item.GroupName ?? '';
            newGroup.AdditionalFieldWithAns ??= [];
            newGroup.AdditionalFieldWithAns!.add(item);
            groupAdditionalList.add(newGroup);
          }
        }
        // additionalfields
        //     .sort((a, b) => (a.GroupName ?? '').compareTo(b.GroupName ?? ''));
      } catch (e) {
        InsertLog(e);
      }
      for (var group in groupAdditionalList) {
        var tempWidgetList = <Widget>[];
        // #region For loop for Making Additional Fields
        for (AdditionalFieldListModel item
            in group.AdditionalFieldWithAns.value) {
          var answer = AdditionalFieldAnswer();
          answer.AdditionalFieldId = item.Id;
          answer.AdditionalFieldName = item.FieldName;
          answer.ReferenceId = KBasicInfoId.string;
          if (convertreferenceId.isEmpty) {
            var x = responseAnswer.firstWhereOrNull(
                (element) => element.AdditionalFieldId == item.Id);
            if (x != null) {
              answer.Answer = x.Answer;
              answer.Id = x.Id;
            } else if (item.DefaultValue.isNotEmpty) {
              answer.Answer = item.DefaultValue;
            }
          } else {
            var x = responseAnswer.firstWhereOrNull(
                (element) => element.FieldName == item.FieldName);
            answer.Id = '00000000-0000-0000-0000-000000000000';
            answer.AdditionalFieldId = item.Id;
            if (x != null) {
              answer.Answer = x.Answer;
            } else if (item.DefaultValue.isNotEmpty) {
              answer.Answer = item.DefaultValue;
            }
          }
          saveAdditionalAnswerList.add(answer);
          getValueOfSubsidyField(answer);
          //add more type Here for the additional fields
          if(item.FieldType?.toLowerCase() == 'Text'.toLowerCase() && item.FieldName == 'Latitude'){
            tempWidgetList.add(
              InkWell(
                onTap: () async{
                  var location = await getLocation();
                  String latitude = location?.latitude.toString() ?? '';
                  latitudeController.text = latitude;

                  String longitude = location?.longitude.toString() ?? '';
                  longitudeController.text = longitude;

                  for (AdditionalFieldAnswer item
                      in saveAdditionalAnswerList.where((element) =>
                          (element.AdditionalFieldName == 'Latitude' ||
                              element.AdditionalFieldName == 'Longitude'))) {
                    if (item.AdditionalFieldName == 'Latitude') {
                      item.Answer = latitude;
                    }
                    if (item.AdditionalFieldName == 'Longitude') {
                      item.Answer = longitude;
                    }
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: const Color.fromARGB(200, 168, 165, 165),
                          width: 3),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.location_on_outlined,
                            size: 18, color: Colors.black),
                        SizedBox(width: 4),
                        Text('GET LATITUDE - LONGITUDE',
                            style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(198, 56, 55, 55))),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }
          if(item.FieldType?.toLowerCase() == 'Text'.toLowerCase() && item.FieldName == 'Latitude'){
            latitudeController.text = answer.Answer ?? '';
            tempWidgetList.add(
              CommonTextField(
                isEnable: !(item.IsReadOnly ?? false),
                isMandatory: item.IsMandatory ?? false,
                label: item.FieldName ?? '',
                controller:latitudeController,
                onChanged: (newValue) {
                  answer.Answer = newValue;
                  kadditionalFieldValueChanged = true;
                },
                validator: (String? value) {
                  if (value.isEmpty && (item.IsMandatory ?? false)) {
                    return '${item.FieldName}${'Is Required'.tr}';
                  }
                  return null;
                },
              ),
            );
          } else if(item.FieldType?.toLowerCase() == 'Text'.toLowerCase() && item.FieldName == 'Longitude'){
            longitudeController.text = answer.Answer ?? '';
            tempWidgetList.add(
              CommonTextField(
                isEnable: !(item.IsReadOnly ?? false),
                isMandatory: item.IsMandatory ?? false,
                label: item.FieldName ?? '',
                controller:longitudeController,
                onChanged: (newValue) {
                  answer.Answer = newValue;
                  kadditionalFieldValueChanged = true;
                },
                validator: (String? value) {
                  if (value.isEmpty && (item.IsMandatory ?? false)) {
                    return '${item.FieldName}${'Is Required'.tr}';
                  }
                  return null;
                },
              ),
            );
          }
          else if (item.FieldType?.toLowerCase() == 'Text'.toLowerCase()) {
            tempWidgetList.add(
              CommonTextField(
                isEnable: !(item.IsReadOnly ?? false),
                isMandatory: item.IsMandatory ?? false,
                value: answer.Answer ?? '',
                label: item.FieldName ?? '',
                onChanged: (newValue) {
                  answer.Answer = newValue;
                  kadditionalFieldValueChanged = true;
                },
                validator: (String? value) {
                  if (value.isEmpty && (item.IsMandatory ?? false)) {
                    return '${item.FieldName}${'Is Required'.tr}';
                  }
                  return null;
                },
              ),
            );
          } 
          else if (item.FieldType?.toLowerCase() == 'Number'.toLowerCase()) {
            tempWidgetList.add(
              CommonTextField(
                isEnable: !(item.IsReadOnly ?? false),
                isMandatory: item.IsMandatory ?? false,
                value: answer.Answer ?? '',
                label: item.FieldName ?? '',
                textInputType:
                    const TextInputType.numberWithOptions(decimal: true),
                onChanged: (newValue) {
                  answer.Answer = newValue;
                  kadditionalFieldValueChanged = true;
                },
                validator: (String? value) {
                  if (value.isEmpty && (item.IsMandatory ?? false)) {
                    return '${item.FieldName}${'Is Required'.tr}';
                  }
                  return null;
                },
              ),
            );
          } else if (item.FieldType?.toLowerCase() ==
              'DropDown'.toLowerCase()) {
            List<DropdownMenuItem<dynamic>>? listItems = [];

            if ((item.OptionalValue ?? '') != '') {
              List<String> optionsValueList =
                  ((item.OptionalValue ?? '').split(',')).toList();
              var lst = optionsValueList.map((String? value) {
                return DropdownMenuItem<dynamic>(
                  value: value,
                  child: Text(
                    value ?? '-',
                  ),
                );
              }).toList();
              listItems.addAll(lst);
            }
            tempWidgetList.add(
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      text: item.FieldName,
                      style: TextStyle(
                          color: (item.IsReadOnly ?? false)
                              ? Colors.grey
                              : Colors.blue),
                      children: !(item.IsMandatory ?? false)
                          ? null
                          : const <TextSpan>[
                              TextSpan(
                                  text: ' *',
                                  style: TextStyle(color: kMandatoryColor)),
                            ],
                    ),
                  ),
                  FormBuilderDropdown(
                    isExpanded: true,
                    menuMaxHeight: 300,
                    alignment: Alignment.topLeft,
                    initialValue: answer.Answer.isEmpty ? null : answer.Answer,
                    iconEnabledColor: Colors.blue,
                    focusColor: Colors.white,
                    icon: const Icon(Icons.arrow_drop_down),
                    iconSize: 35.0,
                    style: const TextStyle(color: Colors.black, fontSize: 15),
                    name: item.FieldName ?? '',
                    items: listItems,
                    onChanged: (dynamic newValue) {
                      answer.Answer = newValue.toString();
                    },
                    validator: (dynamic value) {
                      if ((value == null || value == '') &&
                          (item.IsMandatory ?? false)) {
                        return '${item.FieldName}${'Is Required'.tr}';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            );
          } else if (item.FieldType?.toLowerCase() == 'Date'.toLowerCase()) {
            DateTime? dateTime;
            try {
              if (answer.Answer.hasValue) {
                dateTime = DateFormat('dd/MM/yyyy').parse(answer.Answer ?? '');
              }
            } catch (ex) {
              InsertLog(ex);
            }
            tempWidgetList.add(
              CommonDateTimePicker(
                isMandatory: item.IsMandatory ?? false,
                label: item.FieldName ?? '',
                value: dateTime,
                time: false,
                onChanged: (DateTime? newValue) {
                  answer.Answer = GetDateInFormat(newValue);
                },
                validator: (DateTime? p0) {
                  if (p0 == null) {
                    return '${item.FieldName}${'Is Required'.tr}';
                  }
                  return null;
                },
              ),
            );
          }
        }
        // #endregion
        _additionalFieldsWidgetList.add(
          Column(
            // show: !kShowCardWiseGroupView,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (group.GroupName.hasValue)
                GroupLabel(labelName: group.GroupName ?? ''),
              ...tempWidgetList,
            ],
          ),
        );
      }
    }
    return _additionalFieldsWidgetList;
  } catch (ex) {
    InsertLog(ex);
    rethrow;
  }
}

dynamic saveAdditionalFields(Function callback) async {
  try {
    for (var item in saveAdditionalAnswerList) {
      item.ReferenceId = KBasicInfoId.string;
    }
    var response = await APIRepository().SaveData('AdditionalField',
        'SaveadditionalFieldsData', json.encode(saveAdditionalAnswerList));
    if (response != null) {
      kadditionalFieldValueChanged = false;
      callback();
    }
  } catch (e) {
    showToastMessage('Error Occured While Saving AdditionalFields', Type: 2);
    InsertLog(e);
  }
}
