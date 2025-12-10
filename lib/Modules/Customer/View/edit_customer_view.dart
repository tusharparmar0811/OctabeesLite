import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Customer/Controller/edit_customer_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/all_models.dart';

late EditCustomerController _controller;

class EditCustomer extends StatefulWidget {
  const EditCustomer({super.key});

  @override
  State<EditCustomer> createState() => _EditCustomerState();
}

class _EditCustomerState extends State<EditCustomer> {
  @override
  void initState() {
    _controller = Get.put(EditCustomerController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('Customer'),
        body: const Body(),
        bottomNavigationBar: Obx(
          () => Container(
            margin: const EdgeInsets.only(bottom: 5),
            height: 40,
            child: Row(children: [
              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(left: 10, right: 10),
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(5))),
                  child: ElevatedButton(
                    onPressed: () => Get.back(),
                    child: Center(child: Text('Cancel'.tr)),
                  ),
                ),
              ),
              Visibility(
                visible: _controller.saveButtonRight.value,
                child: Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(left: 10, right: 10),
                    decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(5))),
                    child: ElevatedButton(
                      style: TextButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: Colors.green),
                      child: Center(
                        child: Text('save'.tr),
                      ),
                      onPressed: () async {
                        if (_controller.customerInfoKey.currentState!
                            .validate()) {
                          await _controller.saveEntity();
                        } else {
                          showToastMessage('Please Fill Required Detail.'.tr);
                        }
                      },
                    ),
                  ),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    kShowCardWiseGroupView = false;
    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      controller: ScrollController(),
      child: Container(
        padding: EdgeInsets.all(kShowCardWiseGroupView ? 0 : 5),
        child: CardWiseStructure(
          show: kShowCardWiseGroupView,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: FormBuilder(
              key: _controller.customerInfoKey,
              child: Column(
                children: [
                  // #region BASIC DETAILS REALTED WIDGETS
                  Obx(
                    () => CardWiseStructure(
                      show: kShowCardWiseGroupView,
                      children: [
                        const GroupLabel(labelName: 'Basic Details'),

                        /////////////////////////////////////////
                        ///                                   ///
                        ///          Basic Details            ///
                        ///                                   ///
                        /////////////////////////////////////////
                        CommonTextField(
                          label: 'Customer Code'.tr,
                          isEnable: !_controller.isAutoGenerateCode,
                          value: _controller.customer.value.EntityCode ?? '',
                          onChanged: (value) =>
                              _controller.customer.value.EntityCode = value,
                          directValidate: true,
                          validator: (value) {
                            if (_controller.alreadyExistedFields
                                .contains('ContactNo')) {
                              return 'Already Existed In The System';
                            }
                            return null;
                          },
                        ),
                        CommonTextField(
                            label: 'Business Name'.tr,
                            isMandatory:
                                !(KTenantCode.toLowerCase() == 'jakson'),
                            value: _controller.customer.value.EntityName ?? '',
                            onChanged: (value) =>
                                _controller.customer.value.EntityName = value,
                            validator: (value) {
                              if (_controller
                                  .customer.value.EntityName.isEmpty) {
                                return 'Business Name'.tr + 'Is Required'.tr;
                              }
                              return null;
                            }),
                        Row(
                          children: [
                            Expanded(
                                flex: 1,
                                child: CommonDropDown(
                                  label: 'Title',
                                  isCompact: true,
                                  value: _controller
                                      .customer.value.Salutation.string,
                                  dropDownElements: kSalutationList,
                                  onChanged: (IDValuePair? newValue) {
                                    if (newValue != null) {
                                      _controller.customer.value.Salutation =
                                          int.tryParse(newValue.Id.value);
                                    }
                                  },
                                )),
                            Expanded(
                              flex: 3,
                              child: CommonTextField(
                                label: 'Contact Name'.tr,
                                isMandatory: true,
                                value: _controller.customer.value.ContactName ??
                                    '',
                                onChanged: (value) => _controller
                                    .customer.value.ContactName = value,
                                validator: (p0) {
                                  if (_controller
                                      .customer.value.ContactName.isEmpty) {
                                    return 'Contact Name'.tr + 'Is Required'.tr;
                                  }
                                  if (_controller.alreadyExistedFields
                                      .contains('ContactName')) {
                                    return 'Already Existed In The System';
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                        CommonTextField(
                          label: 'Contact Number'.tr,
                          isMandatory: true,
                          textInputType: TextInputType.number,
                          value: _controller.customer.value.ContactNo ?? '',
                          onChanged: (value) =>
                              _controller.customer.value.ContactNo = value,
                          validator: (String? contactNo) {
                            if (contactNo.isEmpty) {
                              return 'Contact Number'.tr + 'Is Required'.tr;
                            } else if (_controller.validateContactNo) {
                              if ((contactNo ?? '').length != 10) {
                                return 'Contact No must be of 10 digit'.tr;
                              }
                            }
                            if (_controller.alreadyExistedFields
                                .contains('ContactNo')) {
                              return 'Already Existed In The System';
                            }
                            return null;
                          },
                        ),
                        CommonTextField(
                          label: 'Alternate No'.tr,
                          value: _controller.customer.value.AlternateNo ?? '',
                          onChanged: (value) =>
                              _controller.customer.value.AlternateNo = value,
                          directValidate: true,
                          textInputType: TextInputType.number,
                          validator: (String? contactNo) {
                            if (_controller.validateContactNo) {
                              if (contactNo.hasValue) {
                                if ((contactNo ?? '').length != 10) {
                                  return 'Alternate No must be of 10 digit'.tr;
                                }
                              }
                            }
                            return null;
                          },
                        ),
                        CommonTextField(
                          label: 'Email'.tr,
                          value: _controller.customer.value.EmailId ?? '',
                          onChanged: (value) =>
                              _controller.customer.value.EmailId = value,
                          directValidate: true,
                          validator: (String? value) {
                            if (value.hasValue) {
                              bool emailValid = validateEmailField(value);
                              if (emailValid) {
                                return null;
                              } else {
                                return 'Please Enter Valid Email Id';
                              }
                            }
                            return null;
                          },
                        ),
                        CommonDropDown(
                          visible: _controller.isCustomerPopup.isFalse,
                          key: ObjectKey(
                              '${_controller.groupNameList.length}CustomerGroupName'),
                          label: 'Customer Group Name',
                          value: _controller.customer.value.GroupNameId,
                          dropDownElements: _controller.groupNameList,
                          onChanged: (value) =>
                              _controller.customer.value.GroupNameId = value.Id,
                        ),
                        if (_controller.isCustomerPopup.isFalse)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
                            child: SwitchListTile(
                                dense: true,
                                activeColor: Colors.green,
                                contentPadding: stPaddingZero,
                                activeThumbImage: const AssetImage(
                                    'assets/icons/switch_on.png'),
                                title: const Text(
                                  'Key Customer',
                                  style: TextStyle(
                                      color: Colors.blue, fontSize: 15),
                                ),
                                value:
                                    _controller.customer.value.ISKEYCustomer ??
                                        false,
                                onChanged: (bool value) {
                                  _controller.customer.value.ISKEYCustomer =
                                      value;
                                  _controller.customer.refresh();
                                }),
                          )
                      ],
                    ),
                  ),
                  // #endregion

                  // #region Segments
                  Obx(
                    () => CardWiseStructure(
                      show: kShowCardWiseGroupView,
                      children: [
                        const GroupLabel(labelName: 'Segments'),
                        /////////////////////////////////////////
                        /////////////////////////////////////////
                        ///                                   ///
                        ///             Segments              ///
                        ///                                   ///
                        /////////////////////////////////////////
                        CommonMultiSelect(
                          visible: _controller.isCustomerPopup.isFalse,
                          label: 'Product Line',
                          listOfItem: _controller.productLineList,
                          initvalue:
                              _controller.customer.value.ProductLineIdList,
                          onConfirm: (List result) async {
                            _controller.customer.value.ProductLineIdList = [];
                            _controller.customer.value.ProductLineIdList =
                                result.map((e) => e as String).toList();
                            await _controller.onChangeProductLine();
                          },
                        ),

                        CommonDropDown(
                          visible: _controller.isCustomerPopup.isFalse,
                          key: ObjectKey('${KIsLoading}CustomerCategory'),
                          label: 'Customer Category',
                          value: _controller.customer.value.CustomerCategoryId,
                          dropDownElements: _controller.categoryList,
                          onChanged: _controller.onCategoryChange,
                        ),
                        CommonDropDown(
                          visible: _controller.isCustomerPopup.isFalse,
                          key: ObjectKey('${KIsLoading}CustomersubCategory'),
                          label: 'Customer Sub Category',
                          dropDownElements: _controller.subCategoryList,
                          value:
                              _controller.customer.value.CustomerSubCategoryId,
                          onChanged: (IDValuePair value) {
                            _controller.customer.value.CustomerSubCategoryId =
                                value.Id;
                          },
                        ),
                        CommonDropDownUsingStringList(
                          label: 'Type',
                          value: _controller.customer.value.CustomerType ?? '',
                          isMandatory: true,
                          dropDownElements: const ['Customer', 'Prospect'],
                          onChanged: (dynamic newSelectedValue) {
                            _controller.customer.value.CustomerType =
                                newSelectedValue;
                          },
                          validator: (p0) {
                            if (_controller
                                .customer.value.CustomerType.isEmpty) {
                              return 'Customer Type Is Required';
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                  // #endregion

                  // #region Address Related Widgets
                  Obx(
                    () => CardWiseStructure(
                      show: kShowCardWiseGroupView,
                      children: [
                        const GroupLabel(labelName: 'Address'),

                        /////////////////////////////////////////
                        ///                                   ///
                        ///             Address               ///
                        ///                                   ///
                        /////////////////////////////////////////

                        _controller.isCustomerSDTCLoading.isTrue
                            ? CommonDummyDropdown(label: kCountryLable)
                            : CommonDropDown(
                                visible: kIsInternationBusiness,
                                isMandatory:
                                    (KTenantCode.toLowerCase() == 'jakson' &&
                                        _controller.isCustomerPopup),
                                label: kCountryLable,
                                value: _controller.customer.value.Country ?? '',
                                dropDownElements:
                                    _controller.customerCountryList,
                                onChanged: (dynamic newSelectedValue) async =>
                                    await onCountryChange(newSelectedValue),
                                validator: (p0) {
                                  if (_controller
                                      .customer.value.Country.isEmpty) {
                                    return '$kCountryLable Is Required';
                                  }
                                  return null;
                                },
                              ),
                        _controller.isCustomerSDTCLoading.isTrue
                            ? CommonDummyDropdown(label: kStateLable)
                            : CommonDropDown(
                                label: kStateLable,
                                value: _controller.customer.value.State ?? '',
                                isMandatory:
                                    (KTenantCode.toLowerCase() == 'jakson' &&
                                        _controller.isCustomerPopup),
                                dropDownElements: _controller.customerStateList,
                                onChanged: (dynamic newSelectedValue) async =>
                                    await onStateChange(newSelectedValue),
                                validator: (p0) {
                                  if (_controller
                                      .customer.value.State.isEmpty) {
                                    return '$kStateLable Is Required';
                                  }
                                  return null;
                                },
                              ),
                        _controller.isCustomerSDTCLoading.isTrue
                            ? CommonDummyDropdown(label: kDistrictLable)
                            : CommonDropDown(
                                visible: !kHideDistrict,
                                label: kDistrictLable,
                                value:
                                    _controller.customer.value.District ?? '',
                                dropDownElements:
                                    _controller.customerDistrictList,
                                onChanged: (dynamic newSelectedValue) async =>
                                    await onDistrictChange(newSelectedValue),
                                validator: (p0) {
                                  if (_controller
                                      .customer.value.District.isEmpty) {
                                    return '$kDistrictLable Is Required';
                                  }
                                  return null;
                                },
                              ),

                        _controller.isCustomerSDTCLoading.isTrue
                            ? CommonDummyDropdown(label: kTalukaLable)
                            : CommonDropDown(
                                visible: !kHideTaluka,
                                label: kTalukaLable,
                                value: _controller.customer.value.Taluka ?? '',
                                dropDownElements:
                                    _controller.customerTalukaList,
                                onChanged: (dynamic newSelectedValue) async =>
                                    await onTalukaChange(newSelectedValue),
                                validator: (p0) {
                                  if (_controller
                                      .customer.value.Taluka.isEmpty) {
                                    return '$kTalukaLable Is Required';
                                  }
                                  return null;
                                },
                              ),

                        _controller.isCustomerSDTCLoading.isTrue
                            ? CommonDummyDropdown(label: kCityLable)
                            : CommonDropDown(
                                label: kCityLable,
                                isMandatory:
                                    (KTenantCode.toLowerCase() == 'jakson' &&
                                        _controller.isCustomerPopup),
                                value: _controller.customer.value.City ?? '',
                                dropDownElements: _controller.customerCityList,
                                onChanged: (dynamic newSelectedValue) async {
                                  if (newSelectedValue != null) {
                                    _controller.customer.value.City =
                                        newSelectedValue.Id;
                                  }
                                },
                                validator: (p0) {
                                  if (_controller.customer.value.City.isEmpty) {
                                    return '$kCityLable Is Required';
                                  }
                                  return null;
                                },
                              ),

                        CommonTextField(
                          key: ObjectKey(
                              'address1${_controller.customer.value.Address1}'),
                          label: 'Address 1'.tr,
                          value: _controller.customer.value.Address1 ?? '',
                          onChanged: (value) =>
                              _controller.customer.value.Address1 = value,
                        ),
                        CommonTextField(
                          label: 'Address 2'.tr,
                          value: _controller.customer.value.Address2 ?? '',
                          onChanged: (value) =>
                              _controller.customer.value.Address2 = value,
                        ),
                        CommonTextField(
                          key: ObjectKey(
                              'Zipcode${_controller.customer.value.Zipcode}'),
                          label: 'Zipcode'.tr,
                          isMandatory: (KTenantCode.toLowerCase() == 'jakson' &&
                              kOrderType != 'Complaint' &&
                              _controller.isCustomerPopup),
                          value: _controller.customer.value.Zipcode ?? '',
                          onChanged: (value) =>
                              _controller.customer.value.Zipcode = value,
                          directValidate: true,
                          textInputType: kZipCodeTextInput,
                          validator: (value) {
                            if (_controller.customer.value.Zipcode.hasValue) {
                              int zipCodeNumber = ValidateZipCode(
                                  _controller.zipCodeValidationCountryWise,
                                  _controller.customer.value.Country ?? '',
                                  _controller.customerCountryList.toList(),
                                  _controller.customer.value.Zipcode ?? '');
                              if (zipCodeNumber != 0) {
                                return '${'Zipcode'.tr} must be of $zipCodeNumber digit';
                              }
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                  // #endregion
                  // #region Additional Info
                  Obx(
                    () => CardWiseStructure(
                      show: kShowCardWiseGroupView,
                      children: [
                        const GroupLabel(labelName: 'Additional Info'),
                        CommonTextField(
                          label: 'PAN Number'.tr,
                          value:
                              _controller.customer.value.RegistrationNo ?? '',
                          onChanged: (value) =>
                              _controller.customer.value.RegistrationNo = value,
                          directValidate: true,
                          validator: (String? p0) {
                            if (p0.hasValue) {
                              if (!checkPANValidation(p0 ?? '')) {
                                return 'Enter Valid PAN No.';
                              }
                            }
                            return null;
                          },
                        ),
                        CommonTextField(
                          label: kLabelGSTNumber,
                          value: _controller.customer.value.TaxNo ?? '',
                          onChanged: (value) =>
                              _controller.customer.value.TaxNo = value,
                          directValidate: true,
                          validator: (value) {
                            if (_controller.alreadyExistedFields
                                .contains('GST')) {
                              return 'Already Existed In The System';
                            }

                            return null;
                          },
                        ),
                        CommonDropDown(
                          visible: _controller.isCustomerPopup.isFalse,
                          key: ObjectKey(
                              '${_controller.salesCommissionList.length}${_controller.customer.value.SalesCommissionId}SalesCommission'),
                          label: 'Sales Commission',
                          value: _controller.customer.value.SalesCommissionId,
                          dropDownElements: _controller.salesCommissionList,
                          onChanged: (value) => _controller
                              .customer.value.SalesCommissionId = value.Id,
                        ),
                        CommonDropDown(
                          visible: _controller.isCustomerPopup.isFalse,
                          label: 'Account Manager',
                          value: _controller.customer.value.AccountManagerId,
                          dropDownElements: _controller.accountManagerList,
                          onChanged: (value) => _controller
                              .customer.value.AccountManagerId = value.Id,
                        ),
                      ],
                    ),
                  ),
                  // #endregion
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> onCountryChange(newSelectedValue) async {
    try {
      KIsLoading.value = true;
      _controller.isCustomerSDTCLoading.value = true;
      _controller.update();
      if (newSelectedValue != null) {
        _controller.customer.value.Country = newSelectedValue.Id;
        await _controller.onCustomerCountryChange();
        // await _controller.getAssigneeByorderRules();
      }
      _controller.isCustomerSDTCLoading.value = false;
      KIsLoading.value = false;
      _controller.update();
    } catch (ex) {
      _controller.isCustomerSDTCLoading.value = false;
      KIsLoading.value = false;
      _controller.update();
    }
  }

  Future<void> onTalukaChange(newSelectedValue) async {
    try {
      KIsLoading.value = true;
      _controller.isCustomerSDTCLoading.value = true;
      _controller.update();
      if (newSelectedValue != null) {
        _controller.customer.value.Taluka = newSelectedValue.Id;
        await _controller.getCustomerCityData(newSelectedValue.Id);
      }
      KIsLoading.value = false;
      _controller.isCustomerSDTCLoading.value = false;
      _controller.update();
    } catch (ex) {
      _controller.isCustomerSDTCLoading.value = false;
      KIsLoading.value = false;
      _controller.update();
    }
  }

  Future<void> onDistrictChange(newSelectedValue) async {
    try {
      KIsLoading.value = true;
      _controller.isCustomerSDTCLoading.value = true;
      _controller.update();
      if (newSelectedValue != null) {
        _controller.customer.value.District = newSelectedValue.Id;
        _controller.customer.value.City = null;
        _controller.customer.value.Taluka = null;
        await _controller.getCustomerTalukaData(newSelectedValue.Id);
        await _controller.getCustomerCityData(newSelectedValue.Id);
      }
      KIsLoading.value = false;
      _controller.isCustomerSDTCLoading.value = false;
      _controller.update();
    } catch (ex) {
      _controller.isCustomerSDTCLoading.value = false;
      KIsLoading.value = false;
      _controller.update();
    }
  }

  Future<void> onStateChange(newSelectedValue) async {
    try {
      _controller.isCustomerSDTCLoading.value = true;
      KIsLoading.value = true;
      _controller.update();
      if (newSelectedValue != null) {
        _controller.customer.value.State = newSelectedValue.Id;
        _controller.customer.value.District = null;
        _controller.customer.value.Taluka = null;
        _controller.customer.value.City = null;
        await _controller.getCustomerDistrictData(newSelectedValue.Id);
        await _controller.getCustomerCityData(newSelectedValue.Id);
      }
      _controller.isCustomerSDTCLoading.value = false;
      KIsLoading.value = false;
      _controller.update();
    } catch (ex) {
      _controller.isCustomerSDTCLoading.value = false;
      KIsLoading.value = false;
      _controller.update();
    }
  }
}
