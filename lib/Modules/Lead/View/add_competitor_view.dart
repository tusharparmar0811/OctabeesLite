import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/style.dart';

import '../../Others/common_widgets.dart';
import '../Controller/add_competitor_controller.dart';

late AddCompetitorController _controller;

class AddCompetitorPage extends StatefulWidget {
  const AddCompetitorPage({super.key});

  @override
  State<AddCompetitorPage> createState() => _AddCompetitorPageState();
}

class _AddCompetitorPageState extends State<AddCompetitorPage> {
  final _formKey = GlobalKey<FormBuilderState>();
  @override
  void initState() {
    _controller = Get.put(AddCompetitorController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            KIsLoading.value = true;
            if (_formKey.currentState!.validate()) {
              _controller.savecompetitor();
            } else {
              showToastMessage('Please Fill Required Details');
            }
            KIsLoading.value = false;
          },
          icon: const Icon(Icons.save),
          label: const Text('Save'),
        ),
        appBar: commonAppBar('Competitors'),
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Obx(
            () {
              if (_controller.showCompLoading.value == true) {
                return Container();
              } else {
                return FormBuilder(
                  key: _formKey,
                  child: Card(
                    margin: const EdgeInsets.all(10),
                    shape: stCardShape,
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        children: [
                          CommonTextField(
                            isMandatory: true,
                            isEnable: IsNullOrEmpty(
                                _controller.competitorDetails.value.Id),
                            key: ObjectKey(_controller
                                .competitorDetails.value.CompetitorId),
                            value: _controller
                                    .competitorDetails.value.CompetitorName ??
                                '',
                            label: 'Competitor Name',
                            onTap: () async {
                              await _controller.onCompetitorNameTap();
                            },
                            icons:
                                const Icon(FontAwesome.magnifying_glass_solid),
                            onIconTap: () async {
                              await _controller.onCompetitorNameTap();
                            },
                            validator: (String? value) {
                              if (IsNullOrEmpty(_controller
                                  .competitorDetails.value.CompetitorId)) {
                                return 'Competitor Name'.tr + 'Is Required'.tr;
                              }
                              return null;
                            },
                          ),
                          CommonTextField(
                            textInputType:
                                const TextInputType.numberWithOptions(
                                    decimal: true, signed: true),
                            isMandatory: true,
                            value:
                                '${_controller.competitorDetails.value.Amount ?? 0.00}',
                            label: 'Amount',
                            onChanged: (value) {
                              _controller.competitorDetails.value.Amount =
                                  double.tryParse(value);
                            },
                            validator: (String? item) {
                              if (IsNullOrEmpty(item)) {
                                return 'Amount'.tr + 'Is Required'.tr;
                              }
                              if ((double.tryParse(item ?? '0.00') ?? 0.00) ==
                                  0.00) {
                                return 'Amount can not be zero';
                              }
                              return null;
                            },
                          ),
                          FormBuilderCheckbox(
                            name: 'Won',
                            title: const Text('Won'),
                            initialValue: _controller
                                .competitorDetails.value.IsOrderAssigned,
                            onChanged: (value) {
                              _controller.competitorDetails.value
                                  .IsOrderAssigned = value;
                            },
                          ),
                          CommonTextField(
                              value:
                                  _controller.competitorDetails.value.Remarks ??
                                      '',
                              label: 'Remarks',
                              onChanged: (value) {
                                _controller.competitorDetails.value.Remarks =
                                    value;
                              }),
                        ],
                      ),
                    ),
                  ),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
