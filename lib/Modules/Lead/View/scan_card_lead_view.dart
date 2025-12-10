import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Lead/Controller/scan_card_lead_controller.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/all_models.dart';

late ScanCardLeadController controller;

class ScanCardLead extends StatefulWidget {
  const ScanCardLead({super.key});

  @override
  State<ScanCardLead> createState() => _ScanCardLeadState();
}

class _ScanCardLeadState extends State<ScanCardLead> {
  @override
  void initState() {
    controller = Get.put(ScanCardLeadController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        extendBody: true,
        floatingActionButtonLocation:
            FloatingActionButtonLocation.miniEndDocked,
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            controller.goToLead();
          },
          child: const Icon(Icons.arrow_forward),
        ),
        bottomNavigationBar: const BottomButtons(),
        appBar: commonAppBar('Business Card Details'),
        body: Card(
          margin: const EdgeInsets.all(5),
          elevation: 5,
          shape: stCardShape,
          child: Obx(
            () {
              if (controller.ocrRows.isEmpty) {
                return const Center(child: Text('No Text detected'));
              } else {
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: controller.ocrRows.length,
                  itemBuilder: (BuildContext context, int index) {
                    AdditionalFieldListModel item = controller.ocrRows[index];
                    TextEditingController editingController =
                        TextEditingController(text: item.FieldName);
                    return Column(
                      children: [
                        ListTile(
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.cancel_outlined,
                              color: Colors.red,
                            ),
                            onPressed: () {
                              KIsLoading.value = true;
                              controller.ocrRows.removeAt(index);
                              controller.ocrRows.refresh();
                              KIsLoading.value = false;
                            },
                          ),
                          title: DropDownUsingStringList(
                            key: ObjectKey(
                                'Previous${item.FieldFor}${item.FieldName}xxx'),
                            dropDownElements: controller.headerList,
                            value: item.FieldFor,
                            onChanged: (val) async {
                              var previouslySelectedItem = controller.ocrRows
                                  .where((p0) => p0.FieldFor == val)
                                  .toList();
                              if (previouslySelectedItem.isNotEmpty &&
                                  val != 'Add To Remarks') {
                                showToastMessage(
                                    'Previously Selected <b> $val </b> is Cleared',
                                    Type: 3);
                                for (var psi in previouslySelectedItem) {
                                  psi.FieldFor = null;
                                }
                              }
                              item.FieldFor = val;
                              controller.ocrRows.refresh();
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 0, 10, 5),
                          child: TextField(
                            controller: editingController,
                            onChanged: (val) {
                              item.FieldName = val;
                            },
                          ),
                        ),
                        const DottedLine(
                          dashColor: Colors.grey,
                          lineThickness: 2,
                        )
                      ],
                    );
                  },
                );
              }
            },
          ),
        ),
      ),
    );
  }
}

class BottomButtons extends StatelessWidget {
  const BottomButtons({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      notchMargin: 5,
      shape: const CircularNotchedRectangle(),
      color: Colors.blue,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            onPressed: () {
              controller.freshScan();
            },
            icon: const Icon(Icons.document_scanner_outlined),
            color: Colors.white,
          ),
          IconButton(
            onPressed: () {
              controller.scanBackSide();
            },
            icon: const Tooltip(
              message: 'Scan Another One',
              child: Icon(
                Icons.plus_one,
                size: 35,
              ),
            ),
            color: Colors.white,
          ),
          const SizedBox.square()
        ],
      ),
    );
  }
}

class DropDownUsingStringList extends StatefulWidget {
  final List<String>? dropDownElements;
  final Function? onChanged;
  final String? label;
  final String? value;
  final bool isMandatory;
  final bool directValidate;
  final String? Function(dynamic)? validator;

  const DropDownUsingStringList({
    Key? key,
    this.value,
    this.dropDownElements,
    this.onChanged,
    this.label,
    this.isMandatory = false,
    this.directValidate = false,
    this.validator,
  }) : super(key: key);

  @override
  State<DropDownUsingStringList> createState() =>
      _CommonDropDownUsingStringList();
}

class _CommonDropDownUsingStringList extends State<DropDownUsingStringList> {
  String _dropDownValue = '';
  @override
  void initState() {
    try {
      _dropDownValue = (widget.dropDownElements ?? [])
              .firstWhereOrNull((element) => element == widget.value) ??
          '';
    } catch (ex) {
      _dropDownValue = '';
    }
    super.initState();
  }

  @override
  void didUpdateWidget(DropDownUsingStringList oldWidget) {
    setState(() {
      try {
        _dropDownValue = (widget.dropDownElements ?? [])
                .firstWhereOrNull((element) => element == widget.value) ??
            '';
      } catch (ex) {
        InsertLog(ex);
      }
    });
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    List<DropdownMenuItem<String>> listItems = <DropdownMenuItem<String>>[];

    if ((widget.dropDownElements ?? <String>[]).isNotEmpty) {
      var getList = (widget.dropDownElements ?? <String>[]).toSet().toList();
      if (getList.isNotEmpty) {
        List<DropdownMenuItem<String>> ddElementsList =
            getList.map((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(item),
          );
        }).toList();

        listItems.addAll(ddElementsList);
      }
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(5, 0, 0, 5),
      child: DropdownButtonFormField<String>(
        validator: ((widget.isMandatory || widget.directValidate)
            ? widget.validator
            : null),
        isExpanded: true,
        menuMaxHeight: 500,
        alignment: Alignment.centerLeft,
        iconEnabledColor: Colors.blue,
        focusColor: Colors.white,
        style: const TextStyle(color: Colors.black, fontSize: 15),
        onChanged: (String? newSelectedValue) {
          setState(() {
            if ((newSelectedValue ?? '') != '') {
              // if (_dropDownValue != newSelectedValue.Name) {
              _dropDownValue = newSelectedValue ?? '';
              widget.onChanged!(newSelectedValue);
            }
            // }
          });
        },
        items: listItems,
        icon: const Icon(Icons.arrow_drop_down),
        iconSize: 35.0,
        hint: _dropDownValue.isNotEmpty
            ? Text(
                _dropDownValue,
                style: const TextStyle(color: Colors.black, fontSize: 16.0),
              )
            : Text(
                '${'Select'.tr} ${widget.label ?? ''}',
              ),
      ),
    );
  }
}
