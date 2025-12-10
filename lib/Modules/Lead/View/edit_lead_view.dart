import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Lead/Controller/edit_lead_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';

import '../../../all_models.dart';
import '../../Others/app.dart';
import '../../Others/common.dart';

late EditLeadController _controller;
late Rx<Lead> lead;

var _otherSourceName = 'OtherSource'.tr.obs;
RxBool _enableOtherSource = false.obs;

class EditLead extends StatefulWidget {
  const EditLead({super.key});

  @override
  State<EditLead> createState() => _EditLeadState();
}

class _EditLeadState extends State<EditLead> {
  @override
  void initState() {
    _controller = Get.put(EditLeadController());
    lead = _controller.lead;
    _controller.isSDTCLoading.value = false;
    super.initState();
  }

  @override
  void dispose() {
    _enableOtherSource.value = false;
    _controller.isSDTCLoading.value = false;
    _controller.isPLCCSCLoading.value = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar('Leads'.tr),
        body: const GeneralPage(),
        bottomNavigationBar: Obx(
          () {
            bool editCaseCondition = (_controller.isStatusRoleRights.value &&
                !kIsApprovalPending.value &&
                !kIsDisableFields.value);
            return Container(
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
                  visible: ((editCaseCondition ||
                          _controller.lead.value.Id.isEmpty) &&
                      _controller.saveLeadButton.value),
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
                          if (_controller.formSaveKey.currentState!
                              .validate()) {
                            if (!_controller.showLoading.value ) {
                              if (_controller.lead.value.Id.isEmpty) { 
                                await _controller.checkLeadDetails();
                              }
                                if (_controller.isDuplicateLead.isFalse) {
                                  if (_controller.isHide.value == true) {
                                  await _controller.bindShippingAddress();
                                  await _controller.createProcess();
                                } else {
                                  await _controller.createProcess();
                                }
                              } else {
                                _controller.isDuplicateLead.value = false;
                              }
                            }
                          } else {
                            showToastMessage('Please Fill Required Detail.'.tr);
                          }
                        },
                      ),
                    ),
                  ),
                ),
                if (!kIsDisableFields.value &&
                    _controller.enableReadonlyScreens &&
                    !_controller.readOnlyFlag &&
                    kDebugMode)
                  const Text('Flag enableReadonlyScreens'),
                if (kIsDisableFields.value && kDebugMode)
                  const Text('IsDisableFieldse '),
                if (!_controller.isStatusRoleRights.value && kDebugMode)
                  const Text('Flag IsStatusRoleRights'),
              ]),
            );
          },
        ),
      ),
    );
  }
}

class GeneralPage extends StatelessWidget {
  const GeneralPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => _controller.showLoading.value
          ? const Center()
          : Container(
              margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  children: [
                    ApprovalPage(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 5, vertical: 5),
                      approvalDetail:
                          _controller.leadDetails.value.LastApprovalDetails,
                    ),
                    const BasicInfoPage(),
                    const ProductsPage(),
                    const CompetitorPage(),
                  ],
                ),
              ),
            ),
    );
  }
}

class ProductsPage extends StatelessWidget {
  const ProductsPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (IsNullOrEmpty(lead.value.Id)) {
        return CollapsibleCard(
          visible: _controller.showProductTabVisible.value &&
              checkRightWithVisibility('Lead', 'LEAD_PROD', 'VIEW'),
          header: 'productsTab'.tr,
          child: const Text(
            'Products can be added once lead is saved',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        );
      } else {
        return CollapsibleCard(
          textStyle: stCCNonExpandedHeaderTextStyle,
          visible: _controller.showProductTabVisible.value &&
              checkRightWithVisibility('Lead', 'LEAD_PROD', 'VIEW'),
          onExpansionChanged: (expanded) async {
            if (expanded) {
              KIsLoading.value = true;
              await _controller.getLeadProductById();
              KIsLoading.value = false;
            }
          },
          header: 'productsTab'.tr,
          onPressedIconButton: () {
            _controller.editProduct(_controller.saveBillingProduct.length);
          },
          showAddButton: !kIsApprovalPending.value &&
              (hasRights('LEAD_PROD', 'EDIT') || hasRole('Administrator')) &&
              isModuleVisible('LEAD_PROD'),
          child: _controller.showProdLoading.isTrue
              ? const Center(child: CircularProgressIndicator.adaptive())
              : _controller.saveBillingProduct.isNotEmpty
                  ? ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _controller.saveBillingProduct.length,
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        var item = _controller.saveBillingProduct[index];
                        return commonBillingProductsItemBuilder(
                          item,
                          screenCode: 'LEAD_PROD',
                          edit: () => !kIsApprovalPending.value
                              ? _controller.editProduct(index)
                              : null,
                          delete: () => !kIsApprovalPending.value
                              ? showDeleteAlert(
                                  () => _controller.deleteProduct(item, index))
                              : null,
                          showdescription: false,
                        );
                      },
                    )
                  : Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Center(child: Text('No Records Found'.tr)),
                    ),
        );
      }
    });
  }
}

class BasicInfoPage extends StatefulWidget {
  const BasicInfoPage({super.key});

  @override
  State<BasicInfoPage> createState() => _BasicInfoPageState();
}

class _BasicInfoPageState extends State<BasicInfoPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FormBuilder(
      key: _controller.formSaveKey,
      child: Obx(() {
        lead = _controller.lead;
        return CardWiseStructure(
          show: !kShowCardWiseGroupView,
          children: [
            /////////////////////////////////////////
            ///                                   ///
            ///             segments              ///
            ///                                   ///
            /////////////////////////////////////////
            CardWiseStructure(
              show: kShowCardWiseGroupView,
              children: [
                const GroupLabel(labelName: 'Segments'),
                Obx(
                  () => _controller.isPLCCSCLoading.value
                      ? CommonDummyDropdown(
                          label: 'Product Line'.tr,
                        )
                      : CommonDropDown(
                          isMandatory: true,
                          label: 'Product Line'.tr,
                          value: lead.value.ProductCategoryId ?? '',
                          dropDownElements: _controller.productLineList,
                          isEnable: _controller.leadEnablePL.isTrue ||
                              !_controller.isDealerUser,
                          onChanged: (dynamic newSelectedValue) async {
                            try {
                              KIsLoading.value = true;
                              _controller.isPLCCSCLoading.value = true;
                              _controller.update();
                              lead.value.ProductCategoryId =
                                  newSelectedValue.Id;
                              kProductline = newSelectedValue.Id ?? '';
                              lead.value.Category = null;
                              lead.value.SubCategory = null;

                              lead.value.LeadStatus = null;
                              await _controller.checkHasProduct(false);
                              _controller.isPLCCSCLoading.value = false;
                              KIsLoading.value = false;
                              _controller.update();
                            } catch (ex) {
                              KIsLoading.value = false;
                              _controller.isPLCCSCLoading.value = false;
                              _controller.update();
                            }
                          },
                          validator: (dynamic value) {
                            if (IsNullOrEmpty(lead.value.ProductCategoryId)) {
                              return 'Product Line'.tr + 'Is Required'.tr;
                            }
                            return null;
                          },
                        ),
                ),
                Obx(
                  () => _controller.isPLCCSCLoading.value
                      ? CommonDummyDropdown(
                          label: 'Customer Category'.tr,
                        )
                      : CommonDropDown(
                          isMandatory: true,
                          isEnable: _controller.leadEnablePL.isTrue ||
                              !_controller.isDealerUser,
                          label: 'Customer Category'.tr,
                          value: lead.value.Category ?? '',
                          dropDownElements: _controller.categoryList,
                          onChanged: (dynamic newSelectedValue) async {
                            try {
                              KIsLoading.value = true;
                              _controller.isPLCCSCLoading.value = true;
                              _controller.update();
                              lead.value.Category = newSelectedValue.Id;
                              lead.value.SubCategory = null;
                              lead.value.LeadStatus = null;
                              await _controller.checkHasProduct(false);
                              _controller.isPLCCSCLoading.value = false;
                              KIsLoading.value = false;
                              _controller.update();
                            } catch (ex) {
                              _controller.isPLCCSCLoading.value = false;
                              KIsLoading.value = false;
                              _controller.update();
                            }
                          },
                          validator: (dynamic value) {
                            if (IsNullOrEmpty(lead.value.Category)) {
                              return 'Customer Category'.tr + 'Is Required'.tr;
                            }
                            return null;
                          },
                        ),
                ),
                Obx(
                  () => _controller.isPLCCSCLoading.value
                      ? CommonDummyDropdown(
                          label: 'Customer Sub Category'.tr,
                        )
                      : CommonDropDown(
                          isEnable: !_controller.isDealerUser,
                          label: 'Customer Sub Category'.tr,
                          value: lead.value.SubCategory ?? '',
                          dropDownElements: _controller.subCategoryList,
                          onChanged: (dynamic newSelectedValue) async {
                            try {
                              KIsLoading.value = true;
                              _controller.isPLCCSCLoading.value = true;
                              _controller.update();
                              lead.value.LeadStatus = null;
                              lead.value.SubCategory = newSelectedValue.Id;
                              await _controller.changeProductLineStatus();
                              await _controller.changeStatuslogic();
                              await _controller.getAssigneeByLeadRules();
                              await _controller.getDynamicValidation();
                              _controller.isPLCCSCLoading.value = false;
                              KIsLoading.value = false;
                              _controller.update();
                            } catch (ex) {
                              _controller.isPLCCSCLoading.value = false;
                              KIsLoading.value = false;
                              _controller.update();
                            }
                          },
                          isMandatory:
                              _controller.isSubCategoryMandatory.isTrue,
                          validator: (dynamic value) {
                            if (IsNullOrEmpty(lead.value.SubCategory)) {
                              return 'Customer Sub Category'.tr +
                                  'Is Required'.tr;
                            }
                            return null;
                          },
                        ),
                ),
                Obx(
                  () => _controller.isPLCCSCLoading.value
                      ? CommonDummyDropdown(label: 'Status'.tr)
                      : CommonDropDown(
                          isMandatory: true,
                          label: 'Status'.tr,
                          value: lead.value.LeadStatus ?? '',
                          dropDownElements: _controller.statusData,
                          onChanged: (dynamic newSelectedValue) async {
                            KIsLoading.value = true;
                            _controller.update();
                            lead.value.LeadStatus = newSelectedValue.Id;
                            await _controller.leadStatusReason();
                            await _controller.getDynamicValidation();
                            KIsLoading.value = false;
                            _controller.update();
                          },
                          validator: (dynamic value) {
                            if (IsNullOrEmpty(lead.value.LeadStatus)) {
                              return 'Status'.tr + 'Is Required'.tr;
                            }
                            return null;
                          },
                        ),
                ),
                Obx(
                  () => CommonDropDown(
                    isEnable: !_controller.isDealerUser,
                    visible: _controller.reasonLost.value,
                    isMandatory: true,
                    label: !_controller.reasonDisqualified.value
                        ? 'Reason for Lost'.tr
                        : 'Lead Disqualified Reason'.tr,
                    value: lead.value.LostReason ?? '',
                    dropDownElements: _controller.reasonList,
                    onChanged: (dynamic newSelectedValue) async {
                      lead.value.LostReason = newSelectedValue.Id.toString();
                    },
                    validator: (V) {
                      if (_controller.reasonLost.value &&
                          IsNullOrEmpty(lead.value.LostReason)) {
                        return 'Lead Reason'.tr + 'Is Required'.tr;
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
            /////////////////////////////////////////
            ///                                   ///
            ///         Contact Details           ///
            ///                                   ///
            /////////////////////////////////////////
            CardWiseStructure(
              visible: _controller.refreshCustomerDetailVisible.isFalse,
              show: kShowCardWiseGroupView,
              children: [
                const GroupLabel(labelName: 'Contact Details'),
                CommonTextField(
                  visible: !IsNullOrEmpty(lead.value.Id),
                  value:
                      '${lead.value.LeadPrefix ?? ""}${lead.value.LeadNo ?? ""}',
                  label: 'Lead Number'.tr,
                  isEnable: false,
                ),
                CommonTextField(
                  isMandatory: _controller.validateContactNo,
                  isEnable: !(_controller.isDealerUser ||
                      _controller.dealerUserProductLine.value),
                  value: lead.value.CompanyName ?? '',
                  label: 'Business Name'.tr,
                  icons: const Icon(Icons.search),
                  onChanged: (val) {
                    lead.value.CompanyName = val;
                  },
                  onIconTap: () {
                    _controller.showBusinessPopup(lead.value.CompanyName,
                        _controller.lead.value.ProductCategoryId);
                  },
                  onFieldSubmitted: (a) {
                    _controller.showBusinessPopup(lead.value.CompanyName,
                        _controller.lead.value.ProductCategoryId);
                  },
                  validator: (value) {
                    if (_controller.validateContactNo) {
                      if (lead.value.CompanyName.isEmpty) {
                        return 'Business Name'.tr + 'Is Required'.tr;
                      }
                    }
                    return null;
                  },
                ),
                Row(
                  children: [
                    Expanded(
                        flex: 1,
                        child: CommonDropDown(
                          label: 'Title',
                          isCompact: true,
                          value: _controller.lead.value.Salutation.string,
                          dropDownElements: kSalutationList,
                          onChanged: (IDValuePair? newValue) {
                            if (newValue != null) {
                              _controller.lead.value.Salutation =
                                  int.tryParse(newValue.Id.value);
                            }
                          },
                        )),
                    Expanded(
                      flex: 3,
                      child: CommonTextField(
                        isMandatory: true,
                        label: 'Contact Name'.tr,
                        isEnable: !(_controller.isDealerUser ||
                            _controller.dealerUserProductLine.value),
                        value: lead.value.ContactName ?? '',
                        onChanged: (String value) {
                          lead.value.ContactName = value;
                        },
                        validator: (value) {
                          if (IsNullOrEmpty(value)) {
                            return 'Contact Name'.tr + 'Is Required'.tr;
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                CommonTextField(
                  directValidate: true,
                  value: lead.value.Email ?? '',
                  label: 'Email'.tr,
                  isEnable: !(_controller.isDealerUser ||
                      _controller.dealerUserProductLine.value),
                  onChanged: (String value) {
                    lead.value.Email = value;
                  },
                  isMandatory: _controller.checkDynamicFieldValidaion('email'),
                  validator: (value) {
                    if (_controller.checkDynamicFieldValidaion('email')) {
                      if (IsNullOrEmpty(value)) {
                        return 'Email'.tr + 'Is Required'.tr;
                      }
                    }
                    if (!IsNullOrEmpty(value)) {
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
                CommonTextField(
                  isEnable: !(_controller.isDealerUser ||
                      _controller.dealerUserProductLine.value),
                  isMandatory: true,
                  label: 'Contact No'.tr,
                  value: lead.value.ContactNo ?? '',
                  textInputType: TextInputType.phone,
                  onChanged: (String value) {
                    lead.value.ContactNo = value;
                  },
                  validator: (String? contactNo) {
                    if (IsNullOrEmpty(contactNo)) {
                      return 'Contact No'.tr + 'Is Required'.tr;
                    } else if (_controller.validateContactNo) {
                      if ((contactNo ?? '').length != 10) {
                        return 'Contact No must be of 10 digit'.tr;
                      }
                    }
                    return null;
                  },
                ),
                CommonTextField(
                  isEnable: !(_controller.isDealerUser ||
                      _controller.dealerUserProductLine.value),
                  label: 'Alternate No'.tr,
                  value: lead.value.AlternateNo ?? '',
                  onChanged: (String value) {
                    lead.value.AlternateNo = value;
                  },
                  textInputType: TextInputType.phone,
                  isMandatory:
                      _controller.checkDynamicFieldValidaion('AlternateNo'),
                  validator: (String? contactNo) {
                    if (_controller.checkDynamicFieldValidaion('AlternateNo')) {
                      if (IsNullOrEmpty(contactNo)) {
                        return 'Alternate No'.tr + 'Is Required'.tr;
                      }
                    }
                    if (_controller.validateContactNo &&
                        KTenantCode.toLowerCase() !=
                            'EuroElektra'.toLowerCase()) {
                      if (!IsNullOrEmpty(contactNo) &&
                          (contactNo ?? '').length != 10) {
                        return 'Alternate No must be of 10 digit'.tr;
                      }
                    }
                    return null;
                  },
                ),
                CommonDropDown(
                  isEnable: !(_controller.isDealerUser ||
                      _controller.dealerUserProductLine.value),
                  visible: _controller.showBillingCompany,
                  label: 'Billing Company'.tr,
                  value: lead.value.BillingCompanyId ?? '',
                  dropDownElements: _controller.billingCompanyList,
                  onChanged: (dynamic newSelectedValue) async {
                    lead.value.BillingCompanyId = newSelectedValue.Id;
                  },
                ),
              ],
            ),
            /////////////////////////////////////////
            ///                                   ///
            ///             Address               ///
            ///                                   ///
            /////////////////////////////////////////
            CardWiseStructure(
              visible: _controller.refreshCustomerDetailVisible.isFalse,
              show: kShowCardWiseGroupView,
              children: [
                const GroupLabel(labelName: 'Address'),
                CommonDropDown(
                  isEnable: !(_controller.isDealerUser ||
                      _controller.dealerUserProductLine.value),
                  visible: kIsInternationBusiness,
                  label: kCountryLable,
                  value: lead.value.Country ?? '',
                  dropDownElements: _controller.countryList,
                  onChanged: (dynamic newSelectedValue) async {
                    await onCountryChange(newSelectedValue);
                  },
                  isMandatory:
                      _controller.checkDynamicFieldValidaion('Country'),
                  validator: (value) {
                    if (_controller.checkDynamicFieldValidaion('Country')) {
                      if (IsNullOrEmpty(lead.value.Country)) {
                        return kCountryLable + 'Is Required'.tr;
                      }
                    }
                    return null;
                  },
                ),
                Obx(
                  () => _controller.isSDTCLoading.isTrue
                      ? CommonDummyDropdown(label: kStateLable)
                      : CommonDropDown(
                          isEnable: !(_controller.isDealerUser ||
                              _controller.dealerUserProductLine.value),
                          label: kStateLable,
                          value: lead.value.State ?? '',
                          dropDownElements: _controller.stateList,
                          onChanged: (dynamic newSelectedValue) async {
                            await onStateChange(newSelectedValue);
                          },
                          isMandatory:
                              _controller.checkDynamicFieldValidaion('State'),
                          validator: (value) {
                            if (_controller
                                .checkDynamicFieldValidaion('State')) {
                              if (IsNullOrEmpty(lead.value.State)) {
                                return kStateLable + 'Is Required'.tr;
                              }
                            }
                            return null;
                          },
                        ),
                ),
                Obx(
                  () => _controller.isSDTCLoading.isTrue
                      ? CommonDummyDropdown(label: kDistrictLable)
                      : CommonDropDown(
                          isEnable: !(_controller.isDealerUser ||
                              _controller.dealerUserProductLine.value),
                          visible: !kHideDistrict,
                          label: kDistrictLable,
                          value: lead.value.District ?? '',
                          dropDownElements: _controller.districtList,
                          onChanged: (dynamic newSelectedValue) async {
                            await onDistrictChange(newSelectedValue);
                          },
                          isMandatory: _controller
                              .checkDynamicFieldValidaion('District'),
                          validator: (value) {
                            if (_controller
                                .checkDynamicFieldValidaion('District')) {
                              if (IsNullOrEmpty(lead.value.City)) {
                                return kDistrictLable + 'Is Required'.tr;
                              }
                            }
                            return null;
                          },
                        ),
                ),
                Obx(
                  () => _controller.isSDTCLoading.isTrue
                      ? CommonDummyDropdown(label: kTalukaLable)
                      : CommonDropDown(
                          isEnable: !(_controller.isDealerUser ||
                              _controller.dealerUserProductLine.value),
                          visible: !kHideTaluka,
                          label: kTalukaLable,
                          value: lead.value.Taluka ?? '',
                          dropDownElements: _controller.talukaList,
                          onChanged: (dynamic newSelectedValue) async {
                            await onTalukaChange(newSelectedValue);
                          },
                          isMandatory:
                              _controller.checkDynamicFieldValidaion('Taluka'),
                          validator: (value) {
                            if (_controller
                                .checkDynamicFieldValidaion('Taluka')) {
                              if (IsNullOrEmpty(lead.value.Taluka)) {
                                return kTalukaLable + 'Is Required'.tr;
                              }
                            }
                            return null;
                          },
                        ),
                ),
                Obx(
                  () => _controller.isSDTCLoading.isTrue
                      ? CommonDummyDropdown(label: kCityLable)
                      : CommonDropDown(
                          isEnable: !(_controller.isDealerUser ||
                              _controller.dealerUserProductLine.value),
                          label: kCityLable,
                          value: lead.value.City ?? '',
                          dropDownElements: _controller.cityList,
                          onChanged: (dynamic newSelectedValue) async {
                            await onCityChange(newSelectedValue);
                          },
                          isMandatory:
                              _controller.checkDynamicFieldValidaion('City'),
                          validator: (value) {
                            if (_controller
                                .checkDynamicFieldValidaion('City')) {
                              if (IsNullOrEmpty(lead.value.City)) {
                                return kCityLable + 'Is Required'.tr;
                              }
                            }
                            return null;
                          },
                        ),
                ),
                CommonTextField(
                  isEnable: !(_controller.isDealerUser ||
                      _controller.dealerUserProductLine.value),
                  label: 'Address 1'.tr,
                  value: lead.value.Address1 ?? '',
                  onChanged: (String value) {
                    lead.value.Address1 = value;
                  },
                  isMandatory:
                      _controller.checkDynamicFieldValidaion('Address1'),
                  validator: (value) {
                    if (_controller.checkDynamicFieldValidaion('Address1')) {
                      if (IsNullOrEmpty(value)) {
                        return 'Address 1'.tr + 'Is Required'.tr;
                      }
                    }
                    return null;
                  },
                ),
                CommonTextField(
                  isEnable: !(_controller.isDealerUser ||
                      _controller.dealerUserProductLine.value),
                  label: 'Address 2'.tr,
                  value: lead.value.Address2 ?? '',
                  onChanged: (String value) {
                    lead.value.Address2 = value;
                  },
                  isMandatory:
                      _controller.checkDynamicFieldValidaion('Address2'),
                  validator: (value) {
                    if (_controller.checkDynamicFieldValidaion('Address2')) {
                      if (IsNullOrEmpty(value)) {
                        return 'Address 2'.tr + 'Is Required'.tr;
                      }
                    }
                    return null;
                  },
                ),
                CommonTextField(
                  isEnable: !(_controller.isDealerUser ||
                      _controller.dealerUserProductLine.value),
                  label: kZipCode,
                  value: lead.value.Zipcode ?? '',
                  textInputType: kZipCodeTextInput,
                  onChanged: (String value) {
                    lead.value.Zipcode = value;
                  },
                  directValidate: true,
                  isMandatory:
                      _controller.checkDynamicFieldValidaion('Zipcode'),
                  validator: (value) {
                    if (_controller.checkDynamicFieldValidaion('Zipcode')) {
                      if (IsNullOrEmpty(value)) {
                        return '$kZipCode Is Required'.tr;
                      }
                    }
                    if (!IsNullOrEmpty(lead.value.Zipcode)) {
                      int zipCodeNumber = ValidateZipCode(
                          _controller.zipCodeValidationCountryWise,
                          lead.value.Country ?? '',
                          _controller.countryList.toList(),
                          lead.value.Zipcode ?? '');
                      if (zipCodeNumber != 0) {
                        return '$kZipCode must be of $zipCodeNumber digit';
                      }
                    }
                    return null;
                  },
                ),
              ],
            ),

            /////////////////////////////////////////
            ///                                   ///
            ///           Lead Details            ///
            ///                                   ///
            /////////////////////////////////////////
            if (!_controller.isDealerUser)
              CardWiseStructure(
                show: kShowCardWiseGroupView,
                children: [
                  const GroupLabel(labelName: 'Lead Details'),
                  CommonDateTimePicker(
                      label: 'Lead Date'.tr,
                      value: lead.value.Id != ''
                          ? lead.value.LeadDate
                          : DateTime.now(),
                      firstDate: DateTime.now(),
                      time: false,
                      onChanged: (DateTime? newValue) {
                        if (newValue != null) {
                          lead.value.LeadDate = newValue;
                        }
                      },
                      isMandatory:
                          _controller.checkDynamicFieldValidaion('LeadDate'),
                      validator: (value) {
                        if (_controller
                            .checkDynamicFieldValidaion('LeadDate')) {
                          if (value == null) {
                            return 'Lead Date'.tr + 'Is Required'.tr;
                          }
                        }
                        return null;
                      }),
                  CommonDropDown(
                    label: 'Lead Source'.tr,
                    value: lead.value.AboutUs ?? '',
                    dropDownElements: _controller.leadSourceList,
                    onChanged: (dynamic newSelectedValue) async {
                      try {
                        KIsLoading.value = true;
                        lead.value.AboutUs = newSelectedValue.Id;
                        lead.value.LeadSourceOther = null;
                        _controller.isLeadSourceCustomerReference.value = false;
                        lead.value.CustomerReference = null;
                        lead.value.DealerId = null;
                        if (newSelectedValue.Name.toString()
                                .replaceAll(' ', '')
                                .toLowerCase() ==
                            'customerreference') {
                          await _controller.getEntityList();
                          _controller.isLeadSourceCustomerReference.value =
                              true;
                          _enableOtherSource.value = false;
                        } else if (newSelectedValue.SubValue != null &&
                            newSelectedValue.SubValue.toLowerCase() ==
                                'yes'.toLowerCase()) {
                          _enableOtherSource.value = true;
                          _otherSourceName.value = newSelectedValue.Name;
                        } 
                        // Commented below line for Ticket : T/24-25/4097 Point:1.
                        /* else if (newSelectedValue.Name.toString()
                                .toLowerCase() ==
                            'Advertisement'.toLowerCase()) {
                          _otherSourceName.value = 'Advertisement'.tr;
                          _enableOtherSource.value = true;
                        } */
                        else if (newSelectedValue.Name.toString()
                                .toLowerCase() ==
                            'Other'.toLowerCase()) {
                          _otherSourceName.value = 'Other'.tr;
                          _enableOtherSource.value = true;
                        } else {
                          _otherSourceName.value = 'Other'.tr;
                          _enableOtherSource.value = false;
                        }
                        // Commented below line for Ticket : T/24-25/4076
                        // _enableOtherSource.value = false;
                        _controller.isLeadSourceDealer.value =
                            (newSelectedValue.SubValue.toString()
                                        .toLowerCase() ==
                                    'dealer'
                                ? true
                                : false);
                      } catch (ex) {
                        InsertLog(ex);
                      } finally {
                        lead.refresh();
                        _controller.lead.refresh();
                        KIsLoading.value = false;
                        _controller.update();
                      }
                    },
                    isMandatory:
                        _controller.checkDynamicFieldValidaion('AboutUs'),
                    validator: (value) {
                      if (_controller.checkDynamicFieldValidaion('AboutUs')) {
                        if (IsNullOrEmpty(lead.value.AboutUs)) {
                          return 'Lead Source'.tr + 'Is Required'.tr;
                        }
                      }
                      return null;
                    },
                  ),
                  if (_controller.isLeadSourceCustomerReference.value)
                    CommonSearchableDropDown(
                      dropDownElements: _controller.entityList,
                      value: lead.value.CustomerReference,
                      label: 'Customer Reference',
                      onChanged: (value) {
                        lead.value.CustomerReference = value['Id'];
                      },
                      onClear: () {
                        lead.value.CustomerReference = null;
                      },
                    ),
                  CommonDropDown(
                    visible: _controller.isLeadSourceDealer.value,
                    label: 'Channel Partner'.tr,
                    value: lead.value.DealerId ?? '',
                    dropDownElements: _controller.dealerDropDownList,
                    onChanged: (dynamic newSelectedValue) async {
                      lead.value.DealerId = newSelectedValue.Id;
                    },
                    isMandatory: true,
                    validator: (value) {
                      if (_controller.isLeadSourceDealer.value &&
                          IsNullOrEmpty(lead.value.DealerId)) {
                        return 'Channel Partner'.tr + 'Is Required'.tr;
                      }
                      return null;
                    },
                  ),
                  CommonTextField(
                    key: ObjectKey('${_otherSourceName.string} Source'),
                    label: '${_otherSourceName.string} Source',
                    value: lead.value.LeadSourceOther ?? '',
                    isEnable: _enableOtherSource.value,
                    onChanged: (String value) {
                      lead.value.LeadSourceOther = value;
                    },
                    isMandatory: (_controller
                            .checkDynamicFieldValidaion('LeadSourceOther') ||
                        _controller
                            .checkDynamicFieldValidaion('CustomerReference')),
                    validator: (value) {
                      if (_controller
                              .checkDynamicFieldValidaion('LeadSourceOther') ||
                          _controller.checkDynamicFieldValidaion(
                              'CustomerReference')) {
                        if (IsNullOrEmpty(lead.value.LeadSourceOther)) {
                          return _otherSourceName.string + 'Is Required'.tr;
                        }
                      }
                      return null;
                    },
                  ),
                  CommonDropDown(
                    label: 'Lead Priority'.tr,
                    value: lead.value.LeadQualityId ?? '',
                    dropDownElements: _controller.leadQualityList,
                    onChanged: (dynamic newSelectedValue) async {
                      lead.value.LeadQualityId = newSelectedValue.Id.toString();
                    },
                    isMandatory:
                        _controller.checkDynamicFieldValidaion('LeadQualityId'),
                    validator: (value) {
                      if (_controller
                          .checkDynamicFieldValidaion('LeadQualityId')) {
                        if (IsNullOrEmpty(lead.value.LeadQualityId)) {
                          return 'Lead Priority'.tr + 'Is Required'.tr;
                        }
                      }
                      return null;
                    },
                  ),
                  CommonTextField(
                    visible: !IsNullOrEmpty(lead.value.AccountManagerName),
                    label: 'Account Manager Name'.tr,
                    value: lead.value.AccountManagerName ?? '',
                    isEnable: false,
                  ),
                ],
              ),

            /////////////////////////////////////////
            ///                                   ///
            ///           Sales Person            ///
            ///                                   ///
            /////////////////////////////////////////
            if (!_controller.isDealerUser &&
                checkRightWithVisibility('Lead', 'LEAD_BASIC', 'EDITASSIGNTO'))
              CardWiseStructure(
                show: kShowCardWiseGroupView,
                children: [
                  const GroupLabel(labelName: 'Sales Person'),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Obx(
                        () => CommonDropDown(
                          isEnable: _controller.isTerritoryReadOnly.isFalse,
                          visible: _controller.isTerritoryExist.isTrue,
                          isMandatory: true,
                          label: 'Territory'.tr,
                          value: lead.value.TerritoryId ?? '',
                          dropDownElements: _controller.territoryList,
                          onChanged: (dynamic newSelectedValue) async {
                            KIsLoading.value = true;
                            lead.value.TerritoryId =
                                newSelectedValue.Id.toString();
                            await _controller.getUserList(
                                territoryId: lead.value.TerritoryId);
                            await _controller.getAssigneeByLeadRules();
                            KIsLoading.value = false;
                          },
                          validator: (dynamic value) {
                            if (_controller.isTerritoryExist.isTrue) {
                              var check = _controller.territoryList
                                  .firstWhereOrNull((element) =>
                                      element.Id == lead.value.TerritoryId);
                              if (check == null) {
                                return 'Territory'.tr + 'Is Required'.tr;
                              }
                            }
                            return null;
                          },
                        ),
                      ),
                      Obx(
                        () => _controller.isAssignToLoading.value
                            ? CommonDummyDropdown(label: 'Assign To'.tr)
                            : CommonMultiSelect(
                                label: 'Assign To'.tr,
                                initvalue: _controller.leadAssignees,
                                listOfItem: _controller.userList,
                                onConfirm: (List results) {
                                  _controller.leadAssignees.clear();
                                  for (var i in results) {
                                    _controller.leadAssignees.addIf(
                                        !_controller.leadAssignees
                                            .contains(i.toString()),
                                        i.toString());
                                  }
                                },
                              ),
                      ),
                    ],
                  ),
                ],
              ),
            CardWiseStructure(
              show: kShowCardWiseGroupView,
              children: [
                CommonTextField(
                  label: 'Remarks'.tr,
                  value: lead.value.Description ?? '',
                  maxLine: 3,
                  onChanged: (String val) {
                    lead.value.Description = val;
                  },
                  isMandatory:
                      _controller.checkDynamicFieldValidaion('Description'),
                  validator: (value) {
                    if (_controller.checkDynamicFieldValidaion('Description')) {
                      if (IsNullOrEmpty(value)) {
                        return 'Description'.tr + 'Is Required'.tr;
                      }
                    }
                    return null;
                  },
                ),
              ],
            ),
            /////////////////////////////////////////
            ///                                   ///
            ///         Shipping Address          ///
            ///                                   ///
            /////////////////////////////////////////
            if(_controller.isHideSiteAddressInLead.value == false)
            Visibility(
              visible: _controller.checkShippingAddressHideForEditLead(),
              child: CardWiseStructure(
                show: !kShowCardWiseGroupView,
                child: ExpansionTile(
                  tilePadding: stInvertTilePadding,
                  title: const ExpansionTileTitle('Site Address'),
                  children: (_controller.isSALoading.value)
                      ? []
                      : [
                          CommonTextField(
                            label: 'Contact Name'.tr,
                            value:
                                _controller.address.value.ConsigneeName.value,
                            onChanged: (String value) {
                              _controller.address.value.ConsigneeName = value;
                            },
                          ),
                          CommonTextField(
                            label: 'Contact No'.tr,
                            value: _controller.address.value.ContactNo.value,
                            onChanged: (String value) {
                              _controller.address.value.ContactNo = value;
                            },
                            textInputType:
                                const TextInputType.numberWithOptions(
                                    signed: true, decimal: true),
                            directValidate: true,
                            validator: (String? contactNo) {
                              if (_controller.validateContactNo) {
                                if (contactNo.hasValue) {
                                  if (contactNo.value.length != 10) {
                                    return 'Contact No must be of 10 digit'.tr;
                                  }
                                }
                              }
                              return null;
                            },
                          ),
                          CommonTextField(
                            label: 'Address 1'.tr,
                            value: _controller.address.value.AddressLine1.value,
                            onChanged: (String value) {
                              _controller.address.value.AddressLine1 = value;
                            },
                          ),
                          CommonTextField(
                            label: 'Address 2'.tr,
                            value: _controller.address.value.AddressLine2.value,
                            onChanged: (String value) {
                              _controller.address.value.AddressLine2 = value;
                            },
                          ),
                          CommonDropDown(
                            visible: kIsInternationBusiness,
                            label: kCountryLable,
                            value: _controller.address.value.Country.value,
                            dropDownElements: _controller.shippingCountryList,
                            onChanged: (dynamic newSelectedValue) async {
                              await onShippingCountryChange(newSelectedValue);
                            },
                          ),
                          Obx(
                            () => _controller.isSDTCLoading.isTrue
                                ? CommonDummyDropdown(label: kStateLable)
                                : CommonDropDown(
                                    label: kStateLable,
                                    value:
                                        _controller.address.value.State.value,
                                    dropDownElements:
                                        _controller.shippingStateList,
                                    onChanged:
                                        (dynamic newSelectedValue) async {
                                      await onShippingStateChange(
                                          newSelectedValue);
                                    },
                                  ),
                          ),
                          Obx(
                            () => _controller.isSDTCLoading.isTrue
                                ? CommonDummyDropdown(label: kDistrictLable)
                                : CommonDropDown(
                                    visible: !kHideDistrict,
                                    label: kDistrictLable,
                                    value: _controller
                                        .address.value.District.value,
                                    dropDownElements:
                                        _controller.shippingDistrictList,
                                    onChanged:
                                        (dynamic newSelectedValue) async {
                                      await onShippingDistrictChange(
                                          newSelectedValue);
                                    },
                                  ),
                          ),
                          Obx(
                            () => _controller.isSDTCLoading.isTrue
                                ? CommonDummyDropdown(label: kTalukaLable)
                                : CommonDropDown(
                                    visible: !kHideTaluka,
                                    label: kTalukaLable,
                                    value:
                                        _controller.address.value.Taluka.value,
                                    dropDownElements:
                                        _controller.shippingTalukaList,
                                    onChanged:
                                        (dynamic newSelectedValue) async {
                                      await onShippingTalukaChange(
                                          newSelectedValue);
                                    },
                                  ),
                          ),
                          Obx(
                            () => _controller.isSDTCLoading.isTrue
                                ? CommonDummyDropdown(label: kCityLable)
                                : CommonDropDown(
                                    label: kCityLable,
                                    value: _controller.address.value.City.value,
                                    dropDownElements:
                                        _controller.shippingCityList,
                                    onChanged:
                                        (dynamic newSelectedValue) async {
                                      _controller.address.value.City =
                                          newSelectedValue.Id;
                                    },
                                  ),
                          ),
                          CommonTextField(
                            label: kZipCode,
                            value: _controller.address.value.ZipCode.value,
                            textInputType: kZipCodeTextInput,
                            onChanged: (String value) {
                              _controller.address.value.ZipCode = value;
                            },
                            directValidate: true,
                            validator: (value) {
                              if (_controller.address.value.ZipCode.hasValue) {
                                int zipCodeNumber = ValidateZipCode(
                                    _controller.zipCodeValidationCountryWise,
                                    _controller.address.value.Country.value,
                                    _controller.countryList.toList(),
                                    _controller.address.value.ZipCode.value);
                                if (zipCodeNumber != 0) {
                                  return '$kZipCode must be of $zipCodeNumber digit';
                                }
                              }
                              return null;
                            },
                          ),
                          CommonTextField(
                            label: kLabelGSTNumber,
                            value: _controller.address.value.GSTNumber.value,
                            onChanged: (String value) {
                              _controller.address.value.GSTNumber = value;
                            },
                          ),
                        ],
                ),
              ),
            ),
            /////////////////////////////////////////
            ///                                   ///
            ///           Other Details           ///
            ///                                   ///
            /////////////////////////////////////////
            Visibility(
              visible: _controller.additionalFieldsWidgetList.isNotEmpty,
              child: CardWiseStructure(
                show: !kShowCardWiseGroupView,
                child: ExpansionTile(
                  initiallyExpanded: true,
                  tilePadding: stInvertTilePadding,
                  childrenPadding: stListViewPadding,
                  title: const ExpansionTileTitle('Other Details'),
                  children: _controller.additionalFieldsWidgetList.toList(),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  // #region on country ,state ,district ,taluka change methods
  onCountryChange(newSelectedValue) async {
    KIsLoading.value = true;
    _controller.isSDTCLoading.value = true;
    _controller.update();
    try {
      lead.value.Country = newSelectedValue.Id;
      await _controller.onCountryChange();
      await _controller.getAssigneeByLeadRules();
    } catch (ex) {
      InsertLog(ex);
    }
    _controller.isSDTCLoading.value = false;
    KIsLoading.value = false;
    _controller.update();
  }

  onStateChange(newSelectedValue) async {
    _controller.isSDTCLoading.value = true;
    KIsLoading.value = true;
    try {
      if (newSelectedValue != null) {
        lead.value.State = newSelectedValue.Id;
        _controller.districtList.clear();
        _controller.talukaList.clear();
        _controller.cityList.clear();
        lead.value.District = null;
        lead.value.Taluka = null;
        lead.value.City = null;
        await _controller.getDistrictData(newSelectedValue.Id);
        await _controller.getCityData(newSelectedValue.Id);
      }

      if (_controller.isTerritoryReadOnly.isTrue &&
          _controller.isTerritoryExist.isTrue) {
        await _controller.getTerritoryIdByLocation(stateId: lead.value.State);
      }
      await _controller.getAssigneeByLeadRules();
    } catch (ex) {
      InsertLog(ex);
    }
    _controller.isSDTCLoading.value = false;
    KIsLoading.value = false;
  }

  onDistrictChange(newSelectedValue) async {
    KIsLoading.value = true;
    _controller.isSDTCLoading.value = true;
    try {
      if (newSelectedValue != null) {
        lead.value.District = newSelectedValue.Id;
        lead.value.City = null;
        lead.value.Taluka = null;
        await _controller.getTalukaData(newSelectedValue.Id);
        await _controller.getCityData(newSelectedValue.Id);
      }
    } catch (ex) {
      InsertLog(ex);
    }
    KIsLoading.value = false;
    _controller.isSDTCLoading.value = false;
    _controller.update();
  }

  onTalukaChange(newSelectedValue) async {
    try {
      KIsLoading.value = true;
      _controller.isSDTCLoading.value = true;
      _controller.update();
      if (newSelectedValue != null) {
        lead.value.Taluka = newSelectedValue.Id;
        await _controller.getCityData(newSelectedValue.Id);
      }
      KIsLoading.value = false;
      _controller.isSDTCLoading.value = false;
      _controller.update();
    } catch (ex) {
      _controller.isSDTCLoading.value = false;
      KIsLoading.value = false;
      _controller.update();
    }
  }

  onCityChange(newSelectedValue) async {
    try {
      lead.value.City = newSelectedValue.Id;

      if (_controller.isTerritoryReadOnly.isTrue &&
          _controller.isTerritoryExist.isTrue) {
        await _controller.getTerritoryIdByLocation(
            cityId: lead.value.City, stateId: lead.value.State);
      }
      await _controller.getAssigneeByLeadRules();
    } catch (e) {
      InsertLog(e);
    }
  }
  // #endregion

  // #region on Shipping country ,state ,district ,taluka change methods
  Future<void> onShippingCountryChange(newSelectedValue) async {
    try {
      KIsLoading.value = true;
      _controller.isSDTCLoading.value = true;
      _controller.update();
      _controller.address.value.Country = newSelectedValue.Id;
      await _controller.onShippingCountryChange();
      _controller.isSDTCLoading.value = false;
      KIsLoading.value = false;
      _controller.update();
    } catch (ex) {
      _controller.isSDTCLoading.value = false;
      KIsLoading.value = false;
      _controller.update();
    }
  }

  Future<void> onShippingStateChange(newSelectedValue) async {
    try {
      _controller.isSDTCLoading.value = true;
      KIsLoading.value = true;
      _controller.update();
      if (newSelectedValue != null) {
        _controller.address.value.State = newSelectedValue.Id;
        _controller.address.value.District = null;
        _controller.address.value.Taluka = null;
        _controller.address.value.City = null;
        await _controller.getShippingDistrictData(newSelectedValue.Id);
        await _controller.getShippingCityData(newSelectedValue.Id);
      }
      _controller.isSDTCLoading.value = false;
      KIsLoading.value = false;
      _controller.update();
    } catch (ex) {
      _controller.isSDTCLoading.value = false;
      KIsLoading.value = false;
      _controller.update();
    }
  }

  Future<void> onShippingDistrictChange(newSelectedValue) async {
    try {
      KIsLoading.value = true;
      _controller.isSDTCLoading.value = true;
      _controller.update();
      if (newSelectedValue != null) {
        _controller.address.value.District = newSelectedValue.Id;
        _controller.address.value.City = null;
        _controller.address.value.Taluka = null;
        await _controller.getShippingTalukaData(newSelectedValue.Id);
        await _controller.getShippingCityData(newSelectedValue.Id);
      }
      KIsLoading.value = false;
      _controller.isSDTCLoading.value = false;
      _controller.update();
    } catch (ex) {
      _controller.isSDTCLoading.value = false;
      KIsLoading.value = false;
      _controller.update();
    }
  }

  Future<void> onShippingTalukaChange(newSelectedValue) async {
    try {
      KIsLoading.value = true;
      _controller.isSDTCLoading.value = true;
      _controller.update();
      if (newSelectedValue != null) {
        _controller.address.value.Taluka = newSelectedValue.Id;
        await _controller.getShippingCityData(newSelectedValue.Id);
      }
      KIsLoading.value = false;
      _controller.isSDTCLoading.value = false;
      _controller.update();
    } catch (ex) {
      _controller.isSDTCLoading.value = false;
      KIsLoading.value = false;
      _controller.update();
    }
  }
// #endregion
}

class CompetitorPage extends StatelessWidget {
  const CompetitorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => CollapsibleCard(
        textStyle: stCCNonExpandedHeaderTextStyle,
        visible: !IsNullOrEmpty(lead.value.Id) &&
            ((hasRights('LEAD_Competitor', 'VIEW') ||
                    hasRole('Administrator')) &&
                isModuleVisible('LEAD_Competitor')),
        onExpansionChanged: (isExpanded) async {
          if (isExpanded) {
            KIsLoading.value = true;
            _controller.update();
            _controller.competitorList.value = <CompetitorDataListModel>[];
            await _controller.getCompetetiorList();
            KIsLoading.value = false;
            _controller.update();
          }
        },
        header: 'Competitor'.tr,
        onPressedIconButton: () {
          _controller.onCompetitorTap(null);
        },
        showAddButton: !kIsApprovalPending.value &&
            (hasRights('LEAD_Competitor', 'EDIT') ||
                hasRole('Administrator')) &&
            isModuleVisible('LEAD_Competitor'),
        child: _controller.showCompLoading.isTrue
            ? const Center(child: CircularProgressIndicator.adaptive())
            : _controller.competitorList.isNotEmpty
                ? ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _controller.competitorList.length,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      var item = _controller.competitorList[index];
                      return Competitor(competitor: item);
                    },
                  )
                : Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(child: Text('No Records Found'.tr)),
                  ),
      ),
    );
  }
}

class Competitor extends StatelessWidget {
  const Competitor({super.key, required this.competitor});
  final CompetitorDataListModel competitor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _controller.onCompetitorTap(competitor);
      },
      child: ListTile(
        title: Text(competitor.CompetitorName ?? ''),
        trailing: Text(getCurrencyFormat('₹', competitor.Amount)),
        subtitle: !IsNullOrEmpty(competitor.Remarks)
            ? Text(competitor.Remarks ?? '')
            : null,
      ),
    );
  }
}


class CreateLeadItem extends StatelessWidget {
  const CreateLeadItem({super.key, required this.items});
  final List<CheckLeadList> items;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(
          'Open Leads Details'.tr,
        ),
      body: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        child: ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            return Card(
              // key: ValueKey('${item.Id}-${index}'),
              shape: stCardShape,
              elevation: 10,
              color: Colors.white,
              child: Container(
                margin: const EdgeInsets.all(15),
                child: GestureDetector(
                  onTap: (){
                    // _controller = Get.put(EditLeadController());
                    Get.back(result: item.Id);
                    // _controller.editLead(item.Id);
                  },
                  behavior: HitTestBehavior.translucent,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonOrderNoAndDateWidget(
                        // key: ValueKey('order-${item.Id}-${index}'),
                        orderNo: '${item.LeadPrefix}',
                        orderDate: item.LeadDate,
                      ),
                      if (!IsNullOrEmpty(item.CompanyName))
                        IconWithText(
                          item.CompanyName ?? '',
                          padding: const EdgeInsets.only(bottom: 5.0),
                          style: stHeader1,
                        ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: IconWithText(
                              item.FullCustomerName ?? '',
                              showOverflow: true,
                              style: TextStyle(
                                fontSize: IsNullOrEmpty(item.CompanyName)
                                    ? header1
                                    : header2,
                                color: Colors.black,
                                fontWeight: IsNullOrEmpty(item.CompanyName)
                                    ? FontWeight.w500
                                    : null,
                              ),
                            ),
                          ),
                          StatusWidget(
                            item.LeadStatus,
                            colorCode: item.ColorCode,
                            alignment: Alignment.centerRight,
                          ),
                        ],
                      ),
                      CommonAddressWidget(
                        fullAddress: item.FullAddress ?? '',
                      ),
                      IconWithText(
                        // getFormatedProductLineCategoryName(item.ProductLine,
                        //     item.CategoryName, item.SubCategoryName),
                            item.CategoryName,
                        padding: const EdgeInsets.only(bottom: 5.0),
                        customSpace: '  ',
                        icon: FontAwesome.cubes_solid,
                      ),
                      IconWithText(
                        SetAssigneeToList(item.LeadAssignees),
                        visible: !IsNullOrEmpty(item.LeadAssignees),
                        padding: const EdgeInsets.only(bottom: 5.0),
                        icon: FontAwesome.user_large_solid,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}