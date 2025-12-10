// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/app_constants.dart' as _const;
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/style.dart';

import '../../../all_models.dart';
import '../../Others/app.dart';

bool showLoading = false;

class WBSDateView extends StatefulWidget {
  const WBSDateView({Key? key, required this.process}) : super(key: key);
  final OrderProcessViewModel process;
  @override
  State<WBSDateView> createState() => _WBSDateViewState();
}

class _WBSDateViewState extends State<WBSDateView> {
  final _formKey = GlobalKey<FormBuilderState>();
  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar(widget.process.Name ?? ''),
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: FormBuilder(
              key: _formKey,
              child: Card(
                margin: const EdgeInsets.all(10),
                elevation: 5,
                shape: stCardShape,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonDateTimePicker(
                        label: 'Actual Start Date',
                        time: false,
                        value: widget.process.ASD,
                        onChanged: (DateTime? newValue) {
                          widget.process.ASD = newValue;
                        },
                      ),
                      CommonDateTimePicker(
                        label: 'Actual Completion Date',
                        time: false,
                        value: widget.process.ACD,
                        onChanged: (DateTime? newValue) {
                          widget.process.ACD = newValue;
                        },
                        directValidate: true,
                        validator: (DateTime? newDate) {
                          if (newDate != null) {
                            if (widget.process.ASD != null) {
                              if (newDate.compareTo(widget.process.ASD!) < 0) {
                                return 'Completion Date can not be small than Starting Date';
                              }
                            }
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        bottomNavigationBar: Container(
          margin: const EdgeInsets.only(bottom: 5),
          color: Colors.white,
          height: 40,
          child: Row(children: [
            Expanded(
              child: Container(
                margin: const EdgeInsets.only(left: 10, right: 10),
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(5))),
                child: ElevatedButton(
                  onPressed: () {
                    Get.back();
                  },
                  child: Center(child: Text('Cancel'.tr)),
                ),
              ),
            ),
            Visibility(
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
                      if (_formKey.currentState!.validate()) {
                        await saveIndividualOrderProcess();
                      }
                    },
                  ),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  saveIndividualOrderProcess() async {
    try {
      setState(() {
        _const.KIsLoading.value = true;
      });
      var orderProcess = OrderProcess();
      APIRepository http = APIRepository();
      orderProcess.Id = widget.process.Id;
      orderProcess.OrderId = widget.process.OrderId;
      orderProcess.ASD = widget.process.ASD;
      orderProcess.ACD = widget.process.ACD;
      orderProcess.OrderType = 'CustomerOrder';
      orderProcess.ProcessName = widget.process.ProcessName;
      orderProcess.ProcessStatusId = widget.process.ProcessStatusId;

      var response = await http.SaveData(
          'Order', 'SaveIndividualOrderProcess', orderProcess.toJson());
      if (response != null) {
        widget.process.ACD = orderProcess.ACD;
        widget.process.ASD = orderProcess.ASD;
        Get.back();
        showToastMessage(
          'Saved Successfully',
          Type: 1,
        );
      }
      setState(() {
        _const.KIsLoading.value = false;
      });
    } catch (ex) {
      InsertLog(ex);
      rethrow;
    }
  }
}
