// ignore_for_file: must_be_immutable, prefer_const_constructors

import 'dart:async';
import 'dart:convert';
import 'dart:ui' as ui;

import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:drop_down_list/drop_down_list.dart';
import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:intl/intl.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';
import 'package:octabees/Modules/CommonModules/Model/common_models.dart';
import 'package:octabees/Modules/CommonModules/View/call_log_view.dart';
import 'package:octabees/Modules/Others/app.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/app_routes.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/Services/common_services.dart';
import 'package:photo_view/photo_view.dart';

import '../../all_models.dart';
import 'package:octabees/Services/storage_service.dart';

RxList<DropdownList> productLineList = <DropdownList>[].obs;
RxList<DropdownList> categoryList = <DropdownList>[].obs;
RxList<DropdownList> subCategoryList = <DropdownList>[].obs;
var order = OrderModel().obs;

class IconWithText extends StatelessWidget {
  final IconData? icon;
  final Color? iconColor;
  final String? text;
  final TextStyle? style;
  final bool showOverflow;
  final double iconSize;
  final EdgeInsetsGeometry padding;
  final String customSpace;
  final int? maxLine;
  final bool visible;
  final TextAlign? textAlign;
  final AlignmentGeometry? alignment;
  final bool softWrap;
  final String? boldText;
  final TextStyle? boldStyle;
  final bool showBoldAfterText;
  final bool visibleIcon;

  const IconWithText(
    this.text, {
    super.key,
    this.icon,
    this.style,
    this.iconColor,
    this.showOverflow = false,
    this.iconSize = 15.0,
    this.padding = stPaddingBottom10,
    this.customSpace = ' ',
    this.maxLine,
    this.visible = true,
    this.textAlign,
    this.alignment,
    this.softWrap = true,
    this.boldText,
    this.boldStyle,
    this.showBoldAfterText = false,
    this.visibleIcon = true,
  });

//if you want to show overflow u must define proper maxlines
  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: visible,
      child: Container(
        alignment: alignment,
        padding: padding,
        child: RichText(
          softWrap: softWrap,
          textAlign: textAlign ?? TextAlign.start,
          overflow: showOverflow ? TextOverflow.ellipsis : TextOverflow.visible,
          maxLines: maxLine,
          text: TextSpan(
            children: [
              if (icon != null && !IsNullOrEmpty(text) && visibleIcon)
                WidgetSpan(
                  alignment: ui.PlaceholderAlignment.middle,
                  child: Icon(
                    icon,
                    size: iconSize,
                    color: iconColor ?? Colors.blue,
                  ),
                ),
              if (icon != null && !IsNullOrEmpty(text))
                TextSpan(text: customSpace),
              if (!IsNullOrEmpty(boldText) && !showBoldAfterText)
                TextSpan(
                  text: boldText ?? '',
                  style: boldStyle ??
                      const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              TextSpan(
                text: text ?? '',
                style: style ?? const TextStyle(color: Colors.black),
              ),
              if (!IsNullOrEmpty(boldText) && showBoldAfterText)
                TextSpan(
                  text: boldText ?? '',
                  style: boldStyle ??
                      const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

//this is a loading screen widget
class LoadingModel extends StatelessWidget {
  final Widget child;
  final bool? isLoading;
  final bool bottom;
  final bool top;

  const LoadingModel(
      {super.key,
      required this.child,
      this.isLoading,
      this.bottom = true,
      this.top = false});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: KIsLoading.value,
        blurEffectIntensity: 4,
        progressIndicator: const CircularProgressIndicator.adaptive(),
        dismissible: false,
        child: SafeArea(
          top: top,
          bottom: bottom,
          child: Container(
            // color: const Color(0xFFE8EAF6),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// To make Dropdown's item `disble` use "`bool? Enable;`" in your model and set its value to false.
/// To set `Icon` before Dropdown's item use "`MyIconData? DropdownIcon;`" in Model and set its value.
class CommonDropDown extends StatefulWidget {
  final List<dynamic>? dropDownElements;
  final Function? onChanged;
  final String? label;
  final String? value;
  final bool isEnable;
  final bool visible;
  final bool isMandatory;
  final bool directValidate;
  final String? Function(dynamic)? validator;
  final double iconSize;
  final bool isCompact;
  final AutovalidateMode? autovalidateMode;
  const CommonDropDown({
    super.key,
    this.value,
    this.dropDownElements,
    this.onChanged,
    this.label,
    this.isEnable = true,
    this.isMandatory = false,
    this.directValidate = false,
    this.validator,
    this.visible = true,
    this.iconSize = 13,
    this.isCompact = false,
    this.autovalidateMode,
  });

  @override
  State<CommonDropDown> createState() => _CommonDropDown();
}

class _CommonDropDown extends State<CommonDropDown> {
  String _dropDownValue = '';

  @override
  void initState() {
    try {
      if (!IsNullOrEmpty(widget.value) &&
          (widget.dropDownElements ?? <dynamic>[]).isNotEmpty) {
        _dropDownValue = ((widget.dropDownElements ?? <dynamic>[])
                .firstWhere((e) => e.Id == widget.value)
                .Name ??
            '');
      } else {
        _dropDownValue = '';
      }
    } catch (ex) {
      _dropDownValue = '';
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    List<DropdownMenuItem<dynamic>> listItems = <DropdownMenuItem<dynamic>>[];

    if ((widget.dropDownElements ?? <dynamic>[]).isNotEmpty) {
      var getList = (widget.dropDownElements ?? <dynamic>[]).toSet().toList();
      // var item = DropdownMenuItem<dynamic>(
      //   value: null,
      //   child: Text('Select'.tr + ' ' + (widget.label ?? '')),
      // );
      // listItems.add(item);

      if (getList.isNotEmpty) {
        List<DropdownMenuItem<dynamic>> ddElementsList = getList.map(
          (dynamic item) {
            var item2 = item.toJson();
            bool isEnable =
                item2.containsKey('Enable') ? (item.Enable ?? true) : true;
            return DropdownMenuItem<dynamic>(
              enabled: isEnable,
              value: item,
              child: RichText(
                text: TextSpan(
                  style: TextStyle(color: isEnable ? null : Colors.grey),
                  children: [
                    if (item2.containsKey('DropdownIcon') &&
                        item.DropdownIcon != null)
                      WidgetSpan(
                        alignment: ui.PlaceholderAlignment.middle,
                        child: Icon(
                          item.DropdownIcon,
                          size: widget.iconSize,
                          color: isEnable ? null : Colors.grey,
                        ),
                      ),
                    if (item2.containsKey('DropdownIcon') &&
                        item.DropdownIcon != null)
                      const TextSpan(text: ' '),
                    TextSpan(
                        text: item.Name ?? '-',
                        style: TextStyle(
                            color: isEnable ? Colors.black : Colors.grey)),
                  ],
                ),
              ),
            );
          },
        ).toList();

        listItems.addAll(ddElementsList);
      }
    }

    return Visibility(
      visible: widget.visible,
      child: Container(
        padding: const EdgeInsets.all(4.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!IsNullOrEmpty(widget.label))
              RichText(
                text: TextSpan(
                  text: widget.label,
                  style: TextStyle(
                      color: widget.isEnable ? Colors.blue : Colors.grey),
                  children: !widget.isMandatory
                      ? null
                      : const <TextSpan>[
                          TextSpan(
                            text: ' *',
                            style: TextStyle(color: kMandatoryColor),
                          ),
                        ],
                ),
              ),
            Container(
              padding: const EdgeInsets.only(left: 4.0),
              child: DropdownButtonFormField<dynamic>(
                autovalidateMode: widget.autovalidateMode,
                decoration:
                    const InputDecoration(constraints: BoxConstraints()),
                enableFeedback: true,
                validator: ((widget.isMandatory || widget.directValidate)
                    ? widget.validator
                    : null),
                isExpanded: true,
                menuMaxHeight: 300,
                alignment: Alignment.topLeft,
                iconEnabledColor: Colors.blue,
                focusColor: Colors.white,
                style: const TextStyle(color: Colors.black, fontSize: 15),
                onChanged: !widget.isEnable
                    ? null
                    : (dynamic newSelectedValue) {
                        setState(() {
                          if ((newSelectedValue ?? '') != '') {
                            // if (_dropDownValue != newSelectedValue.Name) {
                            _dropDownValue = newSelectedValue.Name;
                            widget.onChanged!(newSelectedValue);
                          }
                          // }
                        });
                      },
                items: listItems,
                icon: const Icon(Icons.arrow_drop_down),
                iconSize: widget.isCompact ? 24.0 : 35.0,
                hint: _dropDownValue.isNotEmpty
                    ? Text(
                        _dropDownValue,
                        style: TextStyle(
                            color: widget.isEnable ? Colors.black : Colors.grey,
                            fontSize: 15.0),
                      )
                    : Text(
                        '${'Select'.tr} ${!widget.isCompact ? (widget.label ?? '') : ''}'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// `Default Type = 4 [Warning]`
///
/// [ Type: 1 => Success ] [ Type: 2 => Error ] [ Type: 3 => Acknowledgement ] [ Type: 4 => Warning ]  [ Type: 5 => Grey color ]

void showToastMessage(
  String message, {
  int? duration = 2,
  // ignore: non_constant_identifier_names
  int Type = 4,
  bool hideTitle = false,
  Color? toastColor,
}) {
  Color? color;
  var title = '';
  if (Type == 1) {
    color = Colors.green;
    title = 'success'.tr;
    message = message != '' ? message : 'saveSuccessfully'.tr;
  } else if (Type == 2) {
    color = Colors.redAccent;
    title = 'error'.tr;
    message = message != '' ? message : 'errorWhileSavingData'.tr;
  } else if (Type == 3) {
    color = Colors.blue;
    title = 'acknowledge'.tr;
  } else if (Type == 4) {
    color = Colors.yellow.shade800;
    title = 'warning'.tr;
  } else if (Type == 5) {
    color = toastColor ?? Colors.grey;
    hideTitle = true;
  }

  Future.delayed(const Duration(milliseconds: 10), () {
    Get.snackbar(title, message,
        messageText: message.contains('</') ? parseHtmlText(message) : null,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.fromLTRB(20, 20, 20, 20),
        backgroundColor: color,
        dismissDirection: DismissDirection.down,
        colorText: Colors.black,
        titleText: hideTitle ? Container() : null);
  });
}

class CommonTextField extends StatefulWidget {
  const CommonTextField({
    super.key,
    this.value,
    this.label,
    this.isEnable = true,
    this.isTextDisable = false,
    this.icons,
    this.onTap,
    this.onIconTap,
    this.maxLine = 1,
    this.textInputType,
    this.onChanged,
    this.onEditingComplete,
    this.isMandatory = false,
    this.directValidate = false,
    this.validator,
    this.decoration,
    this.autoFocus = false,
    this.textPadding = EdgeInsets.zero,
    this.visible = true,
    this.autovalidateMode,
    this.onFieldSubmitted,
    this.onFocusChange,
    this.controller,
    this.labelColor = Colors.blue,
    this.hintText,
    this.debounce = false,
    this.debounceDuration = const Duration(seconds: 1),
    this.focusNode,
  });
  final bool isEnable;
  final bool isTextDisable;
  final Icon? icons;
  final String? value;
  final String? label;
  final VoidCallback? onTap;
  final bool isMandatory;
  final bool directValidate;
  final InputDecoration? decoration;
  final ValueChanged<String>? onChanged;
  final Function()? onEditingComplete;
  final ValueChanged<bool>? onFocusChange;
  final ValueChanged<String>? onFieldSubmitted;
  final Function()? onIconTap;
  final int maxLine;
  final bool autoFocus;
  final TextInputType? textInputType;
  final EdgeInsetsGeometry textPadding;
  final String? Function(String?)? validator;
  final bool visible;
  final AutovalidateMode? autovalidateMode;
  final Color labelColor;
  final TextEditingController? controller;
  final String? hintText;
  final bool debounce;
  final Duration debounceDuration;
  final FocusNode? focusNode;

  @override
  State<CommonTextField> createState() => _CommonTextFieldState();
}

class _CommonTextFieldState extends State<CommonTextField> {
  Timer searchOnStoppedTyping = Timer(const Duration(seconds: 0), () {});
  bool showLoading = false;
  final RegExp phoneNumberRegExp = RegExp(r'^[0-9+]+$');
  final RegExp numberRegExp = RegExp(r'\d');
  final RegExp digitRegExp = RegExp(r'^\d+(\.\d{0,6})?$');

  @override
  void didUpdateWidget(covariant CommonTextField oldWidget) {
    if (oldWidget.value != widget.value) {
      setState(() {
        showLoading = true;
      });
      setState(() {
        showLoading = false;
      });
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    if (showLoading) {
      return Container();
    } else {
      return Visibility(
        visible: widget.visible,
        child: Container(
          padding: const EdgeInsets.all(4.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Visibility(
                visible: !IsNullOrEmpty(widget.label),
                child: Container(
                  padding: widget.textPadding,
                  child: RichText(
                    text: TextSpan(
                      text: widget.label,
                      style: TextStyle(
                          color: (widget.isEnable || widget.isTextDisable)
                              ? widget.labelColor
                              : Colors.grey),
                      children: !widget.isMandatory
                          ? null
                          : const <TextSpan>[
                              TextSpan(
                                  text: ' *',
                                  style: TextStyle(color: kMandatoryColor)),
                            ],
                    ),
                  ),
                ),
              ),
              Focus(
                onFocusChange: widget.onFocusChange,
                child: TextFormField(
                  focusNode: widget.focusNode,
                  controller: widget.controller,
                  autovalidateMode: widget.autovalidateMode,
                  autofocus: widget.autoFocus,
                  validator: ((widget.isMandatory || widget.directValidate)
                      ? widget.validator
                      : null),
                  // name: widget.label,3
                  keyboardType: widget.textInputType,
                  inputFormatters: <TextInputFormatter>[
                    if (widget.textInputType == TextInputType.phone)
                      FilteringTextInputFormatter.allow(phoneNumberRegExp)
                    else if (widget.textInputType == TextInputType.number)
                      FilteringTextInputFormatter.allow(numberRegExp)
                    else if (widget.textInputType == stPriceTextInputType)
                      FilteringTextInputFormatter.allow(digitRegExp)
                  ],
                  maxLines: widget.maxLine,
                  minLines: widget.maxLine,
                  style: TextStyle(
                      color: widget.isEnable
                          ? widget.isTextDisable
                              ? Colors.grey
                              : null
                          : Colors.grey),
                  initialValue: widget.value,
                  readOnly: !widget.isEnable,
                  enabled: widget.isEnable,
                  onEditingComplete: widget.onEditingComplete,
                  onChanged: (v) {
                    if (widget.onChanged != null && !widget.debounce) {
                      widget.onChanged!(v);
                    } else {
                      setState(() {
                        searchOnStoppedTyping.cancel();
                        searchOnStoppedTyping = Timer(widget.debounceDuration,
                            () => widget.onChanged!(v));
                      });
                    }
                  },
                  onFieldSubmitted: (v) {
                    if (widget.onFieldSubmitted != null) {
                      widget.onFieldSubmitted!(v);
                    }
                  },

                  // controller: _controller,
                  decoration: widget.decoration ??
                      InputDecoration(
                        hintText: widget.hintText,
                        suffixIcon: widget.onIconTap != null
                            ? IconButton(
                                onPressed: widget.onIconTap,
                                icon: widget.icons!,
                              )
                            : widget.icons,
                      ),
                  onTap: widget.onTap,
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
}

class CollapsibleCard extends StatefulWidget {
  final String header;
  final Widget? child;
  final Function? onPressedIconButton;
  final bool showAddButton;
  final String? addLabel;
  final Function(bool)? onExpansionChanged;
  final TextStyle? textStyle;
  final bool visible;
  final bool initiallyExpanded;
  final EdgeInsetsGeometry margin;
  final EdgeInsetsGeometry dividerPadding;
  final Widget? headerWidget;
  final double? height;
  final bool groupWiseCard;
  final Widget? leading;
  final ExpansionTileController? controller;

  const CollapsibleCard(
      {super.key,
      this.header = '',
      this.child,
      this.onPressedIconButton,
      this.showAddButton = false,
      this.onExpansionChanged,
      this.visible = true,
      this.initiallyExpanded = false,
      this.textStyle = stCCExpandedHeaderTextStyle,
      this.margin = const EdgeInsets.symmetric(horizontal: 10),
      this.dividerPadding = const EdgeInsets.symmetric(vertical: 5),
      this.headerWidget,
      this.addLabel,
      this.height,
      this.groupWiseCard = false,
      this.leading,
      this.controller});

  @override
  State<CollapsibleCard> createState() => _CollapsibleCardState();
}

class _CollapsibleCardState extends State<CollapsibleCard> {
  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    return Visibility(
      visible: widget.visible,
      child: Container(
        constraints: BoxConstraints(
            minWidth: screenSize.width, maxWidth: screenSize.width),
        child: CardWiseStructure(
          show: widget.groupWiseCard,
          child: Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              controller: widget.controller,
              leading: widget.leading,
              key: widget.key,
              // collapsedBackgroundColor: Colors.blue,
              // backgroundColor: Colors.yellow,
              onExpansionChanged: widget.onExpansionChanged,
              initiallyExpanded: widget.initiallyExpanded,
              title: widget.initiallyExpanded == true &&
                      widget.header == 'Segments'
                  ? (Text(widget.header, style: widget.textStyle))
                  : (widget.headerWidget ??
                      Text(widget.header, style: widget.textStyle)),
              children: [
                Container(
                  height: widget.height,
                  color: widget.groupWiseCard ? null : Colors.white,
                  margin: widget.margin,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.only(bottom: 10.0),
                        child: Wrap(
                          children: [
                            if (widget.showAddButton)
                              TextButton(
                                style: ButtonStyle(
                                  backgroundColor:
                                      MaterialStateProperty.all<Color>(
                                          Colors.transparent),
                                ),
                                child: DottedBorder(
                                  padding: const EdgeInsets.all(5),
                                  borderType: BorderType.RRect,
                                  color: Colors.blue,
                                  child: Center(
                                      child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      const Icon(FontAwesome.plus_solid,
                                          size: 18, color: Colors.blue),
                                      Text(
                                          ' ${(widget.addLabel ?? 'Add New'.tr)}'),
                                    ],
                                  )),
                                ),
                                onPressed: () => widget.onPressedIconButton!(),
                              ),
                            if (widget.showAddButton)
                              Padding(
                                padding: widget.dividerPadding,
                                child: const Divider(color: Colors.grey),
                              ),
                            if (widget.child != null) widget.child!
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget commonBillingProductsItemBuilder(
  dynamic billingItem, {
  Function()? edit,
  Function()? delete,
  String screenCode = '',
  bool showdescription = false,
  String currencysign = '',
  bool? deleteRight,
  bool? editRight,
}) {
  editRight ??= ((hasRights(screenCode, 'EDIT') || hasRole('Administrator')) &&
      isModuleVisible(screenCode));
  deleteRight ??=
      ((hasRights(screenCode, 'DELETE') || hasRole('Administrator')) &&
          isModuleVisible(screenCode));

  return ListTile(
    minVerticalPadding: 0,
    minLeadingWidth: 0,
    contentPadding: EdgeInsets.zero,
    title: Text("${billingItem.Name ?? ""}"),
    subtitle: !showdescription
        ? Text(
            "Qty: ${billingItem.NoOfUnit ?? ""} ${billingItem.UnitConversionUOM ?? ""}")
        : Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OverflowBar(
                alignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                      "Qty: ${billingItem.NoOfUnit ?? ""} ${billingItem.UnitConversionUOM ?? ""}"),
                  if (!IsNullOrEmpty(billingItem.TotalAmt.toString()))
                    Text(
                      getCurrencyFormat(currencysign, billingItem.TotalAmt),
                    ),
                ],
              ),
              IconWithText(
                billingItem.ItemDescription ?? '',
                padding: const EdgeInsets.all(5),
                icon: FontAwesome.note_sticky,
                iconColor: Colors.grey,
                maxLine: 2,
                style: const TextStyle(color: Colors.grey),
                showOverflow: true,
              )
            ],
          ),
    trailing: ((edit != null && editRight) || (delete != null && deleteRight))
        ? FittedBox(
            fit: BoxFit.fill,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (edit != null && editRight)
                  IconButton(
                    constraints: const BoxConstraints(),
                    padding: EdgeInsets.zero,
                    icon: const Icon(
                      FontAwesome.pencil_solid,
                      size: 20,
                      color: Colors.black,
                    ),
                    onPressed: edit,
                  ),
                const SizedBox(
                  width: 5,
                ),
                if (!kIsApprovalPending.value && delete != null && deleteRight)
                  IconButton(
                    constraints: const BoxConstraints(),
                    padding: EdgeInsets.zero,
                    icon: const Icon(
                      FontAwesome.trash_solid,
                      size: 20,
                      color: Colors.red,
                    ),
                    onPressed: delete,
                  ),
              ],
            ),
          )
        : const SizedBox(),
  );
}

showDeleteAlert(Function onConfirm,
    {String? customeHeader, String? customMessage}) {
  Get.defaultDialog(
      title: customeHeader ?? 'Delete',
      titleStyle: const TextStyle(color: Colors.red),
      middleText: customMessage ?? 'Are You Sure Want to Delete?',
      confirm: Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(5))),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red, // Background color
          ),
          onPressed: () {
            onConfirm();
            Get.back();
          },
          child: const Text(
            'Delete',
            style: TextStyle(color: Colors.white, fontSize: 16.0),
          ),
        ),
      ),
      cancel: Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(5))),
        child: ElevatedButton(
          onPressed: () {
            Get.back();
          },
          child: const Text(
            'Cancel',
            style: TextStyle(color: Colors.white, fontSize: 16.0),
          ),
        ),
      ),
      radius: 10.0);
}

class CommonDateTimePicker extends StatefulWidget {
  const CommonDateTimePicker({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.isEnable = true,
    this.time = true,
    this.firstDate,
    this.lastDate,
    this.isMandatory = false,
    this.directValidate = false,
    this.show12HoursFormat = false,
    this.validator,
    this.visible = true,
  });
  final String label;
  final DateTime? value;
  final bool isEnable;
  final bool time;
  final bool show12HoursFormat;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final Function(DateTime? date) onChanged;
  final bool isMandatory;
  final bool directValidate;
  final String? Function(DateTime?)? validator;
  final bool visible;

  @override
  State<CommonDateTimePicker> createState() => _CommonDateTimePickerState();
}

class _CommonDateTimePickerState extends State<CommonDateTimePicker> {
  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: widget.visible,
      child: Container(
        padding: const EdgeInsets.all(4.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(
                text: widget.label,
                style: TextStyle(
                    color: widget.isEnable ? Colors.blue : Colors.grey),
                children: !widget.isMandatory
                    ? null
                    : const <TextSpan>[
                        TextSpan(
                            text: ' *',
                            style: TextStyle(color: kMandatoryColor)),
                      ],
              ),
            ),
            FormBuilderDateTimePicker(
              validator: ((widget.isMandatory || widget.directValidate)
                  ? widget.validator
                  : null),
              name: widget.label,
              enabled: widget.isEnable,
              initialValue: widget.value,
              style: TextStyle(
                  color: widget.isEnable ? Colors.black : Colors.grey),
              firstDate: widget.firstDate,
              lastDate: widget.lastDate,
              currentDate: DateTime.now(),
              inputType: widget.time ? InputType.both : InputType.date,
              format: widget.time
                  ? widget.show12HoursFormat
                      ? DateFormat('dd/MM/yyyy hh:mm a')
                      : DateFormat('dd/MM/yyyy HH:mm')
                  : DateFormat('dd/MM/yyyy'),
              onChanged: (datetime) => widget.onChanged(datetime),
              initialEntryMode: DatePickerEntryMode.calendarOnly,
            ),
          ],
        ),
      ),
    );
  }
}

class CommonTimePicker extends StatefulWidget {
  const CommonTimePicker({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.isEnable = true,
    this.isMandatory = false,
    this.directValidate = false,
    this.show12HoursFormat = false,
    this.validator,
    this.visible = true,
  });

  final String label;
  final DateTime? value;
  final bool isEnable;
  final bool show12HoursFormat;
  final Function(DateTime? time) onChanged;
  final bool isMandatory;
  final bool directValidate;
  final String? Function(DateTime?)? validator;
  final bool visible;

  @override
  State<CommonTimePicker> createState() => _CommonTimePickerState();
}

class _CommonTimePickerState extends State<CommonTimePicker> {
  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: widget.visible,
      child: Container(
        padding: const EdgeInsets.all(4.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(
                text: widget.label,
                style: TextStyle(
                    color: widget.isEnable ? Colors.blue : Colors.grey),
                children: !widget.isMandatory
                    ? null
                    : const <TextSpan>[
                        TextSpan(
                          text: ' *',
                          style: TextStyle(color: kMandatoryColor),
                        ),
                      ],
              ),
            ),
            FormBuilderDateTimePicker(
              validator: ((widget.isMandatory || widget.directValidate)
                  ? widget.validator
                  : null),
              name: widget.label,
              enabled: widget.isEnable,
              initialValue: widget.value,
              style: TextStyle(
                  color: widget.isEnable ? Colors.black : Colors.grey),
              inputType: InputType.time,
              format: widget.show12HoursFormat
                  ? DateFormat('hh:mm a')
                  : DateFormat('HH:mm'),
              onChanged: (time) => widget.onChanged(time),
              initialEntryMode: DatePickerEntryMode.calendarOnly,
            ),
          ],
        ),
      ),
    );
  }
}

class CommonButton extends StatelessWidget {
  const CommonButton({
    super.key,
    required this.label,
    this.width = double.maxFinite,
    this.backgoundColor = const Color(0xFF0181cc),
    this.autofocus = false,
    this.visible = true,
    this.borderRadius = 15.0,
    this.iconSize = 18.0,
    this.onPressed,
    this.icon,
  });
  final String label;
  final double width;
  final Color backgoundColor;
  final Function()? onPressed;
  final IconData? icon;
  final bool autofocus;
  final bool visible;
  final double borderRadius;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      padding: const EdgeInsets.all(8.0),
      child: Visibility(
        visible: visible,
        child: SizedBox(
          width: double.maxFinite,
          child: TextButton(
            autofocus: autofocus,
            style: TextButton.styleFrom(
              backgroundColor: backgoundColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(borderRadius),
              ),
            ),
            //
            onPressed: onPressed,
            child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 0),
                child: IconWithText(
                  label,
                  customSpace: '  ',
                  alignment: Alignment.center,
                  icon: icon,
                  iconColor: Colors.white,
                  iconSize: iconSize,
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18),
                  padding: const EdgeInsets.all(5),
                )),
          ),
        ),
      ),
    );
  }
}

@Deprecated(
    'Use `CommonButton` widget instead of method to increase the speed of application')
commonButton({
  required String label,
  double width = double.maxFinite,
  Color backgoundColor = const Color(0xFF0181cc),
  Function()? onPressed,
  IconData? icon,
  bool autofocus = false,
  bool visible = true,
  double borderRadius = 15.0,
}) {
  return Visibility(
    visible: visible,
    child: SizedBox(
      width: double.maxFinite,
      child: TextButton(
        autofocus: autofocus,
        style: TextButton.styleFrom(
          backgroundColor: backgoundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        //
        onPressed: onPressed,
        child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 0),
            child: IconWithText(
              label,
              icon: icon,
              iconColor: Colors.white,
              iconSize: 18,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18),
              padding: const EdgeInsets.all(5),
            )
            //  Text(
            //   label,
            //   style: const TextStyle(fontSize: 16, color: Colors.white),
            //   textAlign: TextAlign.center,
            // ),
            ),
      ),
    ),
  );
}

commonIconAboveTextButton(
  String label, {
  Color iconTextColor = Colors.blue,
  Function()? onPressed,
  IconData? icon,
  EdgeInsetsGeometry padding = const EdgeInsets.fromLTRB(30, 5, 30, 0),
  TextStyle? textStyle,
  bool visible = true,
  Decoration? decoration,
  double? maxWidth,
  double? maxHeight,
  double? iconSize,
}) {
  return Visibility(
    visible: visible,
    child: Container(
      width: maxWidth,
      height: maxHeight,
      decoration: decoration,
      padding: padding,
      child: TextButton(
        onPressed: onPressed,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: iconTextColor,
              size: iconSize,
            ),
            Text(
              label,
              style: textStyle ?? TextStyle(color: iconTextColor),
            )
          ],
        ),
      ),
    ),
  );
}

class CommonImageBuilder extends StatelessWidget {
  const CommonImageBuilder({
    super.key,
    required this.tag,
    required this.url,
  });
  final String url;
  final String tag;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Hero(
        tag: tag,
        child: CachedNetworkImage(
          imageUrl: url,
          progressIndicatorBuilder: (context, url, downloadProgress) =>
              const Center(child: CircularProgressIndicator.adaptive()),
          errorWidget: (context, url, error) => commonIconAboveTextButton(
              'No Preview',
              icon: Icons.error_outline,
              iconTextColor: Colors.black,
              padding: EdgeInsets.zero),
        ),
      ),
    );
  }
}

class StatusWidget extends StatelessWidget {
  const StatusWidget(
    this.statusName, {
    super.key,
    this.colorCode,
    this.alignment,
    this.visible = true,
    this.borderRadius = 10,
    this.onTap,
    this.color,
    this.padding = const EdgeInsets.fromLTRB(7, 5, 7, 7),
  });
  final String? colorCode;
  final String? statusName;
  final bool visible;
  final double borderRadius;
  final AlignmentGeometry? alignment;
  final VoidCallback? onTap;
  final Color? color;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    bool isWhite = false;
    if (color == null) {
      if ((colorCode ?? 'white').toLowerCase() == 'white' ||
          (colorCode ?? '#FFFFFF').toLowerCase() == '#ffffff') {
        isWhite = true;
      }
    } else if (color == Colors.white) {
      isWhite = true;
    }

    if (!IsNullOrEmpty(statusName) && visible) {
      return GestureDetector(
        onTap: onTap,
        child: Container(
          alignment: alignment,
          child: ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
            child: Container(
              color: color ?? HexColor(colorCode ?? ''),
              padding: padding,
              child: Text(
                statusName ?? '',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: isWhite ? Colors.black : Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ),
      );
    } else {
      return const SizedBox();
    }
  }
}

/// used this in Dynamic forms only
class TextForSerialNo extends StatefulWidget {
  const TextForSerialNo({
    super.key,
    this.label = '',
    this.prefixIcon,
    this.suffixIcon,
    this.controller,
    this.onChanged,
    this.textInputType,
    this.onPrefixIconTap,
    this.onSuffixIconTap,
    this.onSubmitted,
    this.isMandatory = false,
    this.validator,
    this.isEnable = true,
  });

  final TextInputType? textInputType;
  final Icon? prefixIcon;
  final Icon? suffixIcon;
  final TextEditingController? controller;
  final VoidCallback? onPrefixIconTap;
  final VoidCallback? onSuffixIconTap;
  final ValueChanged<String?>? onSubmitted;
  final ValueChanged<String>? onChanged;
  final String label;
  final bool isMandatory;
  final bool isEnable;
  final String? Function(String?)? validator;

  @override
  State<TextForSerialNo> createState() => _TextForSerialNoState();
}

class _TextForSerialNoState extends State<TextForSerialNo> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              text: widget.label,
              style:
                  TextStyle(color: widget.isEnable ? Colors.blue : Colors.grey),
              children: !widget.isMandatory
                  ? null
                  : const <TextSpan>[
                      TextSpan(
                          text: ' *', style: TextStyle(color: kMandatoryColor)),
                    ],
            ),
          ),
          FormBuilderTextField(
              enabled: widget.isEnable,
              onSubmitted: widget.onSubmitted,
              name: widget.label,
              controller: widget.controller,
              // onChanged: (v) => widget.onChanged!(v!),
              decoration: InputDecoration(
                  suffixIcon: widget.onSuffixIconTap != null
                      ? IconButton(
                          onPressed: widget.onSuffixIconTap,
                          icon: widget.suffixIcon!)
                      : widget.suffixIcon,
                  prefixIcon: widget.onPrefixIconTap != null
                      ? IconButton(
                          onPressed: widget.onPrefixIconTap,
                          icon: widget.prefixIcon!)
                      : widget.prefixIcon),
              validator: !widget.isMandatory ? null : widget.validator
              // onSubmitted: widget.,
              ),
        ],
      ),
    );
  }
}

class CommonDummyDropdown extends StatelessWidget {
  const CommonDummyDropdown({
    super.key,
    required this.label,
    this.value,
    this.isDisable = false,
    this.boldValue = false,
  });
  final String label;
  final String? value;
  final bool isDisable;
  final bool boldValue;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(2),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: isDisable
                ? const TextStyle(color: Colors.grey)
                : const TextStyle(color: Colors.blue),
          ),
          Container(
            margin: const EdgeInsets.fromLTRB(10, 20, 0, 10),
            alignment: Alignment.centerLeft,
            child: Text(
              value ?? ('Select '.tr + label),
              style: boldValue
                  ? const TextStyle(
                      color: Colors.black, fontWeight: FontWeight.bold)
                  : isDisable
                      ? const TextStyle(color: Colors.grey)
                      : null,
            ),
          ),
          Divider(
            height: 2,
            color: isDisable ? Colors.grey : Colors.black,
          ),
        ],
      ),
    );
  }
}

class CommonMultiSelect extends StatefulWidget {
  const CommonMultiSelect({
    super.key,
    this.label,
    this.onConfirm,
    // this.onSaved,
    this.onSelectionChanged,
    this.listOfItem,
    this.initvalue,
    this.isMandatory = false,
    this.directValidate = false,
    this.isEnable = true,
    this.validator,
    this.visible = true,
  });

  final List<dynamic>? listOfItem;
  final ValueChanged<List>? onConfirm;
  final ValueChanged<List>? onSelectionChanged;
  // final ValueChanged<List>? onSaved;
  final String? label;
  final List<String>? initvalue;
  final bool isEnable;
  final bool visible;
  final bool isMandatory;
  final bool directValidate;
  final String? Function(List<dynamic>?)? validator;

  @override
  State<CommonMultiSelect> createState() => _CommonMultiSelectState();
}

class _CommonMultiSelectState extends State<CommonMultiSelect> {
  List<MultiSelectItem<String>> multiSelectList = [];

  @override
  void initState() {
    if (widget.listOfItem != null) {
      for (var items in widget.listOfItem!) {
        multiSelectList.add(MultiSelectItem<String>(items.Id, items.Name));
      }
    }
    super.initState();
  }

  @override
  void didUpdateWidget(covariant CommonMultiSelect oldWidget) {
    multiSelectList.clear();
    if (widget.listOfItem != null) {
      for (var items in widget.listOfItem!) {
        multiSelectList.add(MultiSelectItem<String>(items.Id, items.Name));
      }
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: widget.visible,
      child: Container(
        padding: const EdgeInsets.only(
            top: 05.0, bottom: 10.0, left: 5.0, right: 5.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Visibility(
              visible: !IsNullOrEmpty(widget.label),
              child: RichText(
                text: TextSpan(
                  text: widget.label,
                  style: TextStyle(
                      color: widget.isEnable ? Colors.blue : Colors.grey),
                  children: !widget.isMandatory
                      ? null
                      : const <TextSpan>[
                          TextSpan(
                              text: ' *',
                              style: TextStyle(color: kMandatoryColor)),
                        ],
                ),
              ),
            ),
            MultiSelectBottomSheetField(
              searchable: true,
              items: multiSelectList,
              onSelectionChanged: (List results) {
                if (widget.onSelectionChanged != null) {
                  widget.onSelectionChanged!(results);
                }
              },
              // onSaved: (List results) {
              //   if (widget.onSaved != null) {
              //     widget.onSaved!(results);
              //   }
              // },
              onConfirm: (List results) {
                if (widget.onConfirm != null) {
                  widget.onConfirm!(results);
                }
              },
              validator: ((widget.isMandatory || widget.directValidate)
                  ? widget.validator
                  : null),
              buttonIcon: const Icon(Icons.expand_circle_down_outlined,
                  color: Colors.blue),
              // dialogWidth: double.maxFinite,
              // dialogHeight: 400,
              initialChildSize: 0.6,
              maxChildSize: 0.8,
              title: const Text('', style: TextStyle(color: Colors.blue)),
              selectedColor: Colors.blue,
              buttonText: const Text('Select any value',
                  style: TextStyle(color: Colors.grey)),
              initialValue: widget.initvalue ?? [],
              selectedItemsTextStyle:
                  const TextStyle(fontWeight: FontWeight.bold),
              chipDisplay: MultiSelectChipDisplay(
                // chipWidth: (Get.width / 2) - 60,
                textStyle: const TextStyle(fontSize: 12, color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void showAlertDialog(
  String title,
  String message, {
  Color? titleColor,
  Function? onConfirm,
  Function? onCancel,
  String? confirmText,
  Color? confirmColor,
  String? cancelText,
  Color? cancelColor,
  Widget? content,
  bool closeAutoOnCancel = true,
}) {
  Get.defaultDialog(
      title: title,
      titleStyle: TextStyle(color: titleColor ?? Colors.red),
      middleText: message,
      content: content,
      confirm: Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(5))),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: confirmColor ?? Colors.green, // Background color
          ),
          onPressed: () {
            if (onConfirm != null) {
              onConfirm();
            }
          },
          child: Text(
            confirmText ?? 'OK',
            style: const TextStyle(color: Colors.white, fontSize: 16.0),
          ),
        ),
      ),
      cancel: Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(5))),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: cancelColor ?? Colors.blue, // Background color
          ),
          onPressed: () async {
            if (onCancel != null) {
              await onCancel();
            }
            if (closeAutoOnCancel) {
              Get.back();
            }
          },
          child: Text(
            cancelText ?? 'Cancel',
            style: const TextStyle(color: Colors.white, fontSize: 16.0),
          ),
        ),
      ),
      radius: 10.0);
}

AppBar commonAppBar(
  String title, {
  List<Widget>? actions,
  Widget? bottom,
  double height = kMinInteractiveDimension,
}) {
  List<Widget>? homeAction;
  // if (kDebugMode) {
  //   homeAction = [
  //     Padding(
  //       padding: const EdgeInsets.all(8.0),
  //       child: IconButton(
  //           onPressed: () {
  //             Get.offAllNamed(
  //               Routes.LAYOUT,
  //               predicate: (route) {
  //                 clearAllCommonVariables();
  //                 return true;
  //               },
  //             );
  //           },
  //           icon: const Icon(
  //             FontAwesome.house,
  //             color: Colors.blue,
  //             size: 15,
  //           )),
  //     ),
  //     Padding(
  //       padding: const EdgeInsets.all(8.0),
  //       child: IconButton(
  //           onPressed: () {
  //             _const.kShowCardWiseGroupView = !_const.kShowCardWiseGroupView;
  //             Get.back();
  //           },
  //           icon: Icon(
  //             FontAwesome.id_card,
  //             color: _const.kShowCardWiseGroupView ? Colors.blue : Colors.grey,
  //             size: 15,
  //           )),
  //     ),
  //   ];
  // }
  return AppBar(
    backgroundColor: Colors.white,
    iconTheme: const IconThemeData(
      color: Colors.black,
    ),
    centerTitle: false,
    title: Text(
      title,
      style: const TextStyle(fontSize: 18, color: Colors.black),
    ),
    systemOverlayStyle: SystemUiOverlayStyle.dark,
    actions: actions ?? homeAction,
    bottom: bottom != null
        ? PreferredSize(
            preferredSize: Size.fromHeight(height),
            child: bottom,
          )
        : null,
  );
}

class CommonDropDownUsingStringList extends StatefulWidget {
  final List<String>? dropDownElements;
  final Function? onChanged;
  final String? label;
  final String? value;
  final bool isEnable;
  final bool visible;
  final bool isMandatory;
  final bool directValidate;
  final String? Function(dynamic)? validator;

  const CommonDropDownUsingStringList({
    super.key,
    this.value,
    this.dropDownElements,
    this.onChanged,
    this.label,
    this.isEnable = true,
    this.isMandatory = false,
    this.directValidate = false,
    this.validator,
    this.visible = true,
  });

  @override
  State<CommonDropDownUsingStringList> createState() =>
      _CommonDropDownUsingStringList();
}

class _CommonDropDownUsingStringList
    extends State<CommonDropDownUsingStringList> {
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
  void didUpdateWidget(CommonDropDownUsingStringList oldWidget) {
    setState(() {
      try {
        _dropDownValue = (widget.dropDownElements ?? [])
                .firstWhereOrNull((element) => element == widget.value) ??
            '';
      } catch (ex) {
        _dropDownValue = '';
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
            child: Text(
              item,
            ),
          );
        }).toList();

        listItems.addAll(ddElementsList);
      }
    }

    return Visibility(
      visible: widget.visible,
      child: Container(
        padding: const EdgeInsets.all(4.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.label.isNotEmpty)
              RichText(
                text: TextSpan(
                  text: widget.label,
                  style: TextStyle(
                      color: widget.isEnable ? Colors.blue : Colors.grey),
                  children: !widget.isMandatory
                      ? null
                      : const <TextSpan>[
                          TextSpan(
                              text: ' *',
                              style: TextStyle(color: kMandatoryColor)),
                        ],
                ),
              )
            else
              const SizedBox(
                height: 4,
              ),
            Container(
              padding: const EdgeInsets.all(4.0),
              child: DropdownButtonFormField<String>(
                validator: ((widget.isMandatory || widget.directValidate)
                    ? widget.validator
                    : null),
                isExpanded: true,
                menuMaxHeight: 300,
                alignment: Alignment.topLeft,
                iconEnabledColor: Colors.blue,
                focusColor: Colors.white,
                style: const TextStyle(color: Colors.black, fontSize: 15),
                onChanged: !widget.isEnable
                    ? null
                    : (String? newSelectedValue) {
                        FocusManager.instance.primaryFocus?.unfocus();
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
                        style: TextStyle(
                            color: widget.isEnable ? Colors.black : Colors.grey,
                            fontSize: 15.0),
                      )
                    : Text('${'Select'.tr} ${widget.label ?? ''}'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class GroupLabel extends StatelessWidget {
  const GroupLabel({
    super.key,
    this.labelName,
    this.padding = const EdgeInsets.fromLTRB(0, 10, 10, 10),
  });
  final String? labelName;
  final EdgeInsetsGeometry? padding;
  @override
  Widget build(BuildContext context) {
    return Container(
        padding: padding, child: ExpansionTileTitle(labelName.value));
  }
}

class ApprovalPage extends StatelessWidget {
  const ApprovalPage({
    super.key,
    this.approvalDetail,
    this.margin = EdgeInsets.zero,
    this.msg,
    this.approvalWorkFlowId,
    this.callback,
  });
  final LastApprovalDetailsModel? approvalDetail;
  final String? approvalWorkFlowId;
  final EdgeInsets margin;
  final String? msg;
  final Function? callback;
  @override
  Widget build(BuildContext context) {
    if ((approvalDetail != null && approvalDetail?.IsApprovalPending == true) ||
        msg != null) {
      return GestureDetector(
        onTap: () async {
          if (approvalWorkFlowId != null && kDebugMode) {
            var map = {
              'OrderType': kOrderType,
              'OrderId': KBasicInfoId.string,
              'ApprovalWorkFlowId': approvalWorkFlowId,
              'title': kOrderType,
            };
            await Get.toNamed(Routes.ApprovalDetail, arguments: map);
            if (callback != null) {
              callback!();
            }
          }
        },
        child: Card(
          margin: margin,
          shape: stCardShapeMini,
          elevation: 5,
          child: Container(
            width: double.maxFinite,
            padding: const EdgeInsets.all(10),
            child: IconWithText(
              msg ?? 'Approval Pending from ${approvalDetail?.ApprovalFrom}',
              padding: EdgeInsets.zero,
              icon: FontAwesome.asterisk_solid,
              iconColor: Colors.orange,
              maxLine: 2,
              style: const TextStyle(color: Colors.orange),
            ),
          ),
        ),
      );
    } else {
      return const SizedBox();
    }
  }
}

Widget viewAdditionalFieldListing(
  ViewAdditinalFieldDetails additionalItem, {
  bool showAnsWithoutValue = false,
}) {
  if ((additionalItem.Answer != '' && additionalItem.Answer != null) ||
      showAnsWithoutValue) {
    return Container(
      padding: const EdgeInsets.only(left: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            additionalItem.FieldName?.trimLeft() ?? '',
            style:
                const TextStyle(fontSize: header2, fontWeight: FontWeight.w500),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(5, 5, 0, 5),
            child: Text(additionalItem.Answer ?? '',
                style: const TextStyle(fontSize: 13, color: Colors.grey),
                textAlign: TextAlign.justify),
          ),
        ],
      ),
    );
  } else {
    return Container();
  }
}

class CommonOtherDetailsWidget extends StatelessWidget {
  const CommonOtherDetailsWidget({super.key, this.additionalFieldData});
  final List<AdditionalFieldGroupModel>? additionalFieldData;
  @override
  Widget build(BuildContext context) {
    return CollapsibleCard(
      textStyle: stCCNonExpandedHeaderTextStyle,
      visible: (additionalFieldData != null && additionalFieldData!.isNotEmpty),
      header: 'Other Details',
      child: (additionalFieldData ?? []).isNotEmpty
          ? ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: additionalFieldData?.length,
              itemBuilder: (BuildContext context, int index) {
                var child = additionalFieldData![index];
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(child.GroupName ?? ''),
                    ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: child.AdditionalFieldList!.length,
                        itemBuilder: (BuildContext context, int index) {
                          var subChild = child.AdditionalFieldList![index];
                          return viewAdditionalFieldListing(subChild);
                        }),
                  ],
                );
              },
            )
          : Container(
              margin: const EdgeInsets.all(15.0),
              child: Text('No Records Found'.tr,
                  style: const TextStyle(fontSize: 15.0, color: Colors.black)),
            ),
    );
  }
}

class CommonCustomerDetails extends StatelessWidget {
  const CommonCustomerDetails({
    super.key,
    this.companyName,
    this.contactNo,
    this.customerName,
    this.email,
    this.address,
    this.plccsc,
    this.openCallLog = false,
    this.visible = true,
    this.isKeyCustomer = false,
    this.emailCallBack,
    this.sendEmailRights = false,
    this.latitude,
    this.longitude,
    required this.primaryId,
  });
  final String primaryId;
  final String? companyName;
  final String? contactNo;
  final String? customerName;
  final String? email;
  final String? address;
  final String? plccsc;
  final bool openCallLog;
  final bool visible;
  final bool isKeyCustomer;
  final VoidCallback? emailCallBack;
  final bool sendEmailRights;
  final String? latitude;
  final String? longitude;

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: visible,
      child: Column(
        children: [
          Card(
            elevation: 5,
            shape: stCardShape,
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: CommonCustomerDetailsWidget(
                companyName: companyName,
                contactNo: contactNo,
                customerName: customerName,
                email: email,
                address: address,
                plccsc: plccsc,
                isKeyCustomer: isKeyCustomer,
              ),
            ),
          ),
          CommonActionButtons(
            contactNo: contactNo,
            openCallLog: openCallLog,
            emailCallBack: emailCallBack,
            basicInfoId: primaryId,
            sendEmailRights: sendEmailRights,
            latitude: latitude,
            longitude: longitude,
          ),
        ],
      ),
    );
  }
}

class CommonCustomerDetailsWidget extends StatelessWidget {
  const CommonCustomerDetailsWidget({
    super.key,
    this.companyName,
    this.contactNo,
    this.customerName,
    this.email,
    this.address,
    this.plccsc,
    this.isKeyCustomer = false,
  });
  final String? companyName;
  final String? contactNo;
  final String? customerName;
  final String? email;
  final String? address;
  final String? plccsc;
  final bool isKeyCustomer;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IconWithText(
          companyName ?? '',
          visible: companyName.hasValue,
          icon: isKeyCustomer ? Icons.star : null,
          iconSize: 20,
          iconColor: Colors.yellow.shade700,
          padding: const EdgeInsets.only(bottom: 5),
          style: const TextStyle(
              color: Colors.blue, fontSize: 18, fontWeight: FontWeight.w500),
        ),
        Container(
          padding:
              companyName.hasValue ? null : const EdgeInsets.only(top: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: IconWithText(
                  customerName ?? '',
                  visible: customerName.hasValue,
                  icon: FontAwesome.user_large_solid,
                  iconSize: 15,
                ),
              ),
              IconWithText(
                contactNo ?? '',
                padding: const EdgeInsets.only(bottom: 10.0, left: 5),
                icon: FontAwesome.phone_solid,
                visible: contactNo.hasValue,
              ),
            ],
          ),
        ),
        IconWithText(
          email ?? '',
          icon: FontAwesome.envelope,
          customSpace: '  ',
          visible: email.hasValue,
        ),
        CommonAddressWidget(fullAddress: address ?? ''),
        IconWithText(
          plccsc ?? '',
          icon: FontAwesome.cubes_solid,
          iconSize: 13,
          visible: plccsc.hasValue,
        ),
      ],
    );
  }
}

class CommonAddressWidget extends StatelessWidget {
  const CommonAddressWidget(
      {super.key,
      required this.fullAddress,
      this.padding,
      this.addressIcon = FontAwesome.location_dot_solid});
  final String? fullAddress;
  final EdgeInsetsGeometry? padding;
  final IconData addressIcon;
  @override
  Widget build(BuildContext context) {
    if (fullAddress.isEmpty) {
      return const SizedBox.shrink();
    }
    return IconWithText(
      fullAddress,
      textAlign: fullAddress.value.length > 100 ? TextAlign.justify : null,
      padding: padding ?? const EdgeInsets.only(bottom: 5.0),
      icon: addressIcon,
      iconColor: Colors.grey,
      style: const TextStyle(
        fontSize: header4,
        color: Colors.grey,
      ),
    );
  }
}

class CommonDescriptionWidget extends StatelessWidget {
  const CommonDescriptionWidget({
    super.key,
    required this.description,
    this.padding,
    this.icon = FontAwesome.note_sticky,
    this.customSpace = '  ',
  });
  final String description;
  final String customSpace;
  final EdgeInsetsGeometry? padding;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    if (!kIsTextProductDescriptionEnable || description.isEmpty) {
      return const SizedBox(
        height: 5,
      );
    }
    return Padding(
      padding: stPaddingBottom10,
      child: RichText(
        softWrap: true,
        overflow: TextOverflow.ellipsis,
        maxLines: 2,
        text: TextSpan(
          children: [
            WidgetSpan(
              alignment: ui.PlaceholderAlignment.middle,
              child: Icon(
                icon,
                size: 10,
                color: Colors.grey,
              ),
            ),
            TextSpan(text: customSpace.value),
            TextSpan(
              text: description,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

class CommonCardWithLeadingIcon extends StatelessWidget {
  final void Function()? onTap;
  final String text;
  final TextStyle? style;
  final IconData? icon;
  final Color? iconColor;
  final Color setpratorColor;
  final bool visible;
  const CommonCardWithLeadingIcon({
    super.key,
    this.onTap,
    this.style,
    required this.text,
    this.icon,
    this.iconColor,
    this.setpratorColor = Colors.white,
    this.visible = true,
  });

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: visible,
      child: GestureDetector(
        onTap: onTap,
        child: Card(
          margin: const EdgeInsets.fromLTRB(10, 10, 10, 0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
          elevation: 5,
          child: Row(
            children: [
              if (icon != null)
                Container(
                  decoration: BoxDecoration(
                      border: Border(
                    right: BorderSide(width: 2, color: setpratorColor),
                  )),
                  padding: const EdgeInsets.all(10),
                  child: Icon(
                    icon,
                    color: iconColor,
                  ),
                ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(
                    text,
                    style: style,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ImageZoomPage extends StatefulWidget {
  const ImageZoomPage({super.key, required this.imageUrl});
  final String imageUrl;

  @override
  State<ImageZoomPage> createState() => _ImageZoomPageState();
}

class _ImageZoomPageState extends State<ImageZoomPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar('Preview'),
      body: PhotoView(
        imageProvider: NetworkImage(widget.imageUrl),
      ),
    );
  }
}

class CardWiseStructure extends StatelessWidget {
  final bool show;
  final List<Widget>? children;
  final Widget? child;
  final bool visible;

  const CardWiseStructure({
    super.key,
    this.show = false,
    this.children,
    this.child,
    this.visible = true,
  });

  @override
  Widget build(BuildContext context) {
    if (show) {
      //this change is for CollapsibleCard
      if (child != null) {
        return Visibility(visible: visible, child: child!);
      }
      return Visibility(
        visible: visible,
        child: Card(
          shape: stCardShape,
          elevation: 10,
          child: Container(
            padding: const EdgeInsets.all(10),
            child: Column(children: children!),
          ),
        ),
      );
    } else {
      if (child != null) {
        return Visibility(
            visible: visible,
            child: Card(shape: stCardShape, elevation: 10, child: child));
      }
      return Visibility(
        visible: visible,
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, children: children!),
      );
    }
  }
}

class CommonOrderNoAndDateWidget extends StatelessWidget {
  const CommonOrderNoAndDateWidget({
    super.key,
    this.orderNo,
    this.orderDate,
    this.orderDateString,
    this.orderNoIcon = FontAwesome.hashtag_solid,
    this.orderNoIconColor = Colors.grey,
    this.orderNoTextStyle,
    this.showTime = false,
  });
  final String? orderNo;
  final DateTime? orderDate;
  final String? orderDateString;
  final IconData? orderNoIcon;
  final Color? orderNoIconColor;
  final TextStyle? orderNoTextStyle;
  final bool showTime;

  @override
  Widget build(BuildContext context) {
    return OverflowBar(
      alignment: MainAxisAlignment.spaceBetween,
      children: [
        IconWithText(
          orderNo ?? '',
          padding: const EdgeInsets.only(bottom: 5.0),
          icon: orderNoIcon,
          iconColor: orderNoIconColor,
          iconSize: 12,
          customSpace: ' ',
          style: orderNoTextStyle ??
              const TextStyle(color: Colors.grey, fontSize: header4),
        ),
        if (orderDate != null)
          IconWithText(
            GetDateInFormat(orderDate, showDateTime: showTime),
            padding: const EdgeInsets.only(bottom: 5.0),
            icon: FontAwesome.calendar_days,
            style: const TextStyle(fontSize: header4, color: Colors.black),
          ),
        if (!IsNullOrEmpty(orderDateString))
          IconWithText(
            orderDateString,
            padding: const EdgeInsets.only(bottom: 5.0),
            icon: FontAwesome.calendar_days,
            style: const TextStyle(fontSize: header4, color: Colors.black),
          ),
      ],
    );
  }
}

/// this function is used to show percent when user upload any files
showpercent(RxInt uploaded, RxInt total) {
  if (total.value == 0) {
    total.value = 1;
  }
  Future.delayed(Durations.long1, () {
    return Get.defaultDialog(
      barrierDismissible: false,
      title: 'Uploading..',
      content: Obx(() {
        double percent = uploaded.value / total.value;
        return SizedBox(
          height: 70,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              LinearProgressIndicator(value: percent, minHeight: 10),
              const SizedBox(height: 16.0),
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${(percent * 100).toInt()}%'),
                    IconWithText(
                      '${getFileSizeString(
                        bytes: uploaded.value,
                      )} / ${getFileSizeString(
                        bytes: total.value,
                      )}',
                      icon: FontAwesome.file,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  });
}

class DividerDotted extends StatelessWidget {
  const DividerDotted({super.key, this.height = 0});
  final double height;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: height),
      child: const DottedLine(
        dashColor: Color.fromARGB(255, 167, 166, 166),
        dashLength: 1,
      ),
    );
  }
}

class CommonMultiSelectString extends StatefulWidget {
  const CommonMultiSelectString({
    super.key,
    this.label,
    this.onConfirm,
    // this.onSaved,
    this.onSelectionChanged,
    this.listOfItem,
    this.initvalue,
    this.isMandatory = false,
    this.directValidate = false,
    this.isEnable = true,
    this.validator,
    this.visible = true,
  });

  final List<dynamic>? listOfItem;
  final ValueChanged<List>? onConfirm;
  final ValueChanged<List>? onSelectionChanged;
  // final ValueChanged<List>? onSaved;
  final String? label;
  final List<String>? initvalue;
  final bool isEnable;
  final bool visible;
  final bool isMandatory;
  final bool directValidate;
  final String? Function(List<dynamic>?)? validator;

  @override
  State<CommonMultiSelectString> createState() =>
      _CommonMultiSelectStringState();
}

class _CommonMultiSelectStringState extends State<CommonMultiSelectString> {
  List<MultiSelectItem<String>> multiSelectList = [];

  @override
  void initState() {
    if (widget.listOfItem != null) {
      for (var items in widget.listOfItem!) {
        multiSelectList.add(MultiSelectItem<String>(items, items));
      }
    }
    super.initState();
  }

  @override
  void didUpdateWidget(covariant CommonMultiSelectString oldWidget) {
    multiSelectList.clear();
    if (widget.listOfItem != null) {
      for (var items in widget.listOfItem!) {
        multiSelectList.add(MultiSelectItem<String>(items, items));
      }
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: widget.visible,
      child: Container(
        padding: const EdgeInsets.only(
            top: 05.0, bottom: 10.0, left: 5.0, right: 5.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Visibility(
              visible: !IsNullOrEmpty(widget.label),
              child: RichText(
                text: TextSpan(
                  text: widget.label,
                  style: TextStyle(
                      color: widget.isEnable ? Colors.blue : Colors.grey),
                  children: !widget.isMandatory
                      ? null
                      : const <TextSpan>[
                          TextSpan(
                            text: ' *',
                            style: TextStyle(color: kMandatoryColor),
                          ),
                        ],
                ),
              ),
            ),
            MultiSelectDialogField(
              searchable: true,
              items: multiSelectList,
              onSelectionChanged: (List results) {
                if (widget.onSelectionChanged != null) {
                  widget.onSelectionChanged!(results);
                }
              },
              onConfirm: (List results) {
                if (widget.onConfirm != null) {
                  widget.onConfirm!(results);
                }
              },
              validator: ((widget.isMandatory || widget.directValidate)
                  ? widget.validator
                  : null),
              buttonIcon: const Icon(
                Icons.expand_circle_down_outlined,
                color: Colors.blue,
              ),
              dialogWidth: double.maxFinite,
              dialogHeight: 400,
              title: const Text('', style: TextStyle(color: Colors.blue)),
              selectedColor: Colors.blue,
              buttonText: const Text('Select any value',
                  style: TextStyle(color: Colors.grey)),
              initialValue: widget.initvalue ?? [],
              selectedItemsTextStyle:
                  const TextStyle(fontWeight: FontWeight.bold),
              chipDisplay: MultiSelectChipDisplay(
                // chipWidth: (Get.width / 2) - 60,
                textStyle: const TextStyle(fontSize: 12, color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

commonConvertedOrderNumberCard({
  String? number,
  bool show = false,
  String? orderNumber = '',
  String? orderName = '',
}) {
  if (!IsNullOrEmpty(number) || !IsNullOrEmpty(orderNumber)) {
    List<String> splitlist = [];
    if (kOrderType == 'SubOrder') {
      show = true;
      splitlist = (number ?? '').split(',');
      if (splitlist.isNotEmpty) {
        orderName = splitlist[0].toString();
      }
      if (splitlist.length > 1) {
        orderNumber = splitlist[1].toString();
      }
    } else if (number.value.contains('||NR')) {
      splitlist = number.value.split('||NR');
      if (splitlist.isNotEmpty) {
        orderNumber = splitlist[0];
        if (splitlist.length > 1) {
          orderName = splitlist[1].replaceAll('<b>', '').replaceAll('</b>', '');
        }
      }
    } else if (number.value.contains(',')) {
      splitlist = number.value.split(',');
      if (splitlist.isNotEmpty) {
        orderName = splitlist[0];
        if (splitlist.length > 1) {
          orderNumber =
              splitlist[1].replaceAll('<b>', '').replaceAll('</b>', '');
        }
      }
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: RichText(
        softWrap: true,
        textAlign: TextAlign.start,
        text: TextSpan(
          children: [
            const WidgetSpan(
              alignment: ui.PlaceholderAlignment.middle,
              child: Icon(
                FontAwesome.arrow_right_solid,
                size: 12,
                color: Colors.grey,
              ),
            ),
            const TextSpan(
              text: ' ',
            ),
            const WidgetSpan(
              alignment: ui.PlaceholderAlignment.middle,
              child: Icon(
                FontAwesome.hashtag_solid,
                size: 12,
                color: Colors.blue,
              ),
            ),
            TextSpan(
              text: orderNumber,
              style: const TextStyle(color: Colors.blue, fontSize: 12),
            ),
            if (show)
              const TextSpan(
                text: ' | ',
                style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 15),
              ),
            if (show)
              TextSpan(
                text: (orderName ?? '').replaceAll('(', ' ('),
                style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 14),
              ),
          ],
        ),
      ),
    );
  } else {
    return const SizedBox.shrink();
  }
}

class ExpansionTileTitle extends StatelessWidget {
  const ExpansionTileTitle(
    this.label, {
    super.key,
  });
  final String label;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: kShowCardWiseGroupView ? Alignment.center : null,
      child: Text(
        label,
        style: const TextStyle(
            color: Colors.black, fontWeight: FontWeight.bold, fontSize: 14),
      ),
    );
  }
}

/// used in Toastmessage to show any text Bold
RichText parseHtmlText(
  String htmlText, {
  Color? simpleTextColor = Colors.black,
  Color? boldTextColor = Colors.black,
}) {
  final RegExp tagRegExp = RegExp(r'<b>(.*?)<\/b>');
  final List<TextSpan> textSpans = [];
  int start = 0;

  for (final Match match in tagRegExp.allMatches(htmlText)) {
    final String beforeText = htmlText.substring(start, match.start);
    final String? boldText = match.group(1);

    if (beforeText.isNotEmpty) {
      textSpans.add(
        TextSpan(
          text: beforeText,
          style: TextStyle(color: simpleTextColor),
        ),
      );
    }

    textSpans.add(TextSpan(
      text: boldText,
      style: TextStyle(fontWeight: FontWeight.bold, color: boldTextColor),
    ));

    start = match.end;
  }

  if (start < htmlText.length) {
    textSpans.add(TextSpan(
      text: htmlText.substring(start),
      style: TextStyle(color: simpleTextColor),
    ));
  }

  return RichText(
    text: TextSpan(children: textSpans),
  );
}

/// used in actions for listing and customer
class CardButton extends StatelessWidget {
  const CardButton({
    super.key,
    required this.child,
    this.height = 45,
    this.width = 45,
    this.buttonColor = Colors.white,
    this.onPressed,
  });
  final Widget child;
  final double height;
  final double width;
  final Color buttonColor;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Card(
        elevation: 10,
        shape: stCardShape,
        child: Container(
          height: height,
          width: width,
          padding: const EdgeInsets.all(8.0),
          child: child,
        ),
      ),
    );
  }
}

class TopBannerCard extends StatelessWidget {
  const TopBannerCard({
    super.key,
    required this.label,
    required this.value,
    required this.backgroundColor,
  });
  final String label;
  final String value;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      margin: const EdgeInsets.all(5),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(5),
        child: Container(
          width: double.maxFinite,
          // margin: const EdgeInsets.all(5),
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            border:
                Border(bottom: BorderSide(color: backgroundColor, width: 3)),
            boxShadow: const [
              BoxShadow(
                color: Colors.grey,
                offset: Offset(0.00, 1), //(x,y)
                blurRadius: 5,
              ),
            ],
            color: Colors.white,
            // gradient: LinearGradient(
            //     begin: Alignment.topCenter,
            //     end: Alignment.bottomCenter,
            //     colors: [
            //       Colors.white,
            //       Colors.white,
            //       Colors.white,
            //       Colors.white,
            //       Colors.white,
            //       backgroundColor
            //     ])
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                value,
                style: const TextStyle(fontWeight: FontWeight.bold),
                textAlign: TextAlign.justify,
              ),
              Text(
                label,
                style: const TextStyle(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SmallBannerCard extends StatelessWidget {
  SmallBannerCard({
    super.key,
    required this.label,
    required this.value,
    required this.backgroundColor,
    this.child,
  });
  final String label;
  final String value;
  final Color backgroundColor;
  Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(1),
      child: ClipRRect(
        child: Container(
          // width: double.maxFinite,
          child: child == null
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      value,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      textAlign: TextAlign.justify,
                    ),
                    Text(
                      label,
                      style: const TextStyle(color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    child ?? Container(),
                    Text(
                      label,
                      style: const TextStyle(color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

/// used to show the action button in listing and view as well
class CommonActionButtons extends StatelessWidget {
  final localStorage = Storage();

  /// this widget is used for common action performed by clinet in list and in view as well
  CommonActionButtons({
    super.key,
    this.contactNo,
    this.openCallLog = false,
    this.emailCallBack,
    this.editButtonVisible = false,
    this.onEditPressed,
    required this.basicInfoId,
    this.sendEmailRights = false,
    this.onViewPressed,
    this.viewButtonVisible = false,
    this.latitude,
    this.longitude,
  });

  final String? contactNo;
  final bool openCallLog;
  final ui.VoidCallback? emailCallBack;
  final bool editButtonVisible;
  final VoidCallback? onEditPressed;
  final bool viewButtonVisible;
  final VoidCallback? onViewPressed;
  final String basicInfoId;
  final bool sendEmailRights;
  final String? latitude;
  final String? longitude;
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
        future: localStorage.getItem('ChatApplicationDetails'),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            // Show a loading indicator while waiting for the future
            return CircularProgressIndicator();
          }

          if (snapshot.hasError) {
            // Handle error (if any)
            return Text('Error: ${snapshot.error}');
          }
          String? chatApplication = jsonDecode(
              snapshot.data != null && snapshot.data != ''
                  ? snapshot.data.toString()
                  : '{"ChatApplication":"WHATSAPP"}')['ChatApplication'];

          Icon chatApplicationIcon = Icon(
            FontAwesome.whatsapp_brand,
            color: Colors.green,
            size: 25,
          );

          // Use switch case to select the appropriate icon
          switch (chatApplication) {
            case 'WHATSAPP':
              chatApplicationIcon = Icon(
                FontAwesome.whatsapp_brand,
                color: Colors.green,
                size: 25,
              );
              break;

            case 'VIBER':
              chatApplicationIcon = Icon(
                FontAwesome.viber_brand,
                color: Colors.deepPurple,
                size: 25,
              );
              break;
          }
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (contactNo.hasValue)
                  CardButton(
                    onPressed: () {
                      launchURL(url: contactNo ?? '');
                      if (openCallLog) {
                        Get.to(() => const CallLogView(),
                            arguments: [basicInfoId]);
                      }
                    },
                    child: const Icon(
                      Icons.call,
                      color: Colors.blue,
                      size: 25,
                    ),
                  ),
                if (contactNo.hasValue)
                  CardButton(
                    onPressed: () {
                      launchURL(url: contactNo ?? '', action: 'sms');
                    },
                    child: const Icon(
                      Icons.message,
                      color: Colors.blue,
                      size: 25,
                    ),
                  ),
                if (contactNo.hasValue)
                  CardButton(
                    onPressed: () async {
                      switch (chatApplication) {
                        case 'WHATSAPP':
                          await openWhatsApp(contactNo);
                          break;

                        case 'VIBER':
                          await openViber(contactNo);
                          break;

                        default:
                          await openWhatsApp(contactNo);
                      }
                    },
                    child: Padding(
                        padding: EdgeInsets.all(3.0),
                        child: chatApplicationIcon),
                  ),
                if (emailCallBack != null && sendEmailRights)
                  CardButton(
                    onPressed: emailCallBack,
                    child: const Icon(
                      Icons.email,
                      color: Colors.blue,
                      size: 25,
                    ),
                  ),
                if (viewButtonVisible)
                  CardButton(
                    onPressed: onViewPressed,
                    child: const Icon(
                      Bootstrap.eye_fill,
                      color: Colors.blue,
                      size: 20,
                    ),
                  ),
                if (editButtonVisible)
                  CardButton(
                    onPressed: onEditPressed,
                    child: const Icon(
                      Icons.create_sharp,
                      color: Colors.blue,
                      size: 20,
                    ),
                  ),
                if (latitude.hasValue && longitude.hasValue)
                  CardButton(
                    onPressed: () {
                      openMap(latitude, longitude);
                    },
                    child: const Icon(
                      Icons.location_on_outlined,
                      color: Colors.red,
                      size: 25,
                    ),
                  ),
              ],
            ),
          );
        });
  }
}

/// this is created as we do not use icon every where
/// to bold the text only use this as IconWithText is heavy widget
class TextWithBoldText extends StatelessWidget {
  final String? text;
  final TextStyle? style;
  final bool showOverflow;
  final int? maxLine;
  final bool visible;
  final TextAlign? textAlign;
  final AlignmentGeometry? alignment;
  final bool softWrap;
  final String? boldText;
  final TextStyle? boldStyle;
  final bool showBoldBeforeText;
  final String customSpace;

  const TextWithBoldText(
    this.text, {
    super.key,
    this.style,
    this.showOverflow = false,
    this.maxLine,
    this.visible = true,
    this.textAlign,
    this.alignment,
    this.softWrap = true,
    this.boldText,
    this.boldStyle,
    this.showBoldBeforeText = false,
    this.customSpace = ' ',
  });

//if you want to show overflow u must define proper maxlines
  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: visible,
      child: Container(
        alignment: alignment,
        child: RichText(
          softWrap: softWrap,
          textAlign: textAlign ?? TextAlign.start,
          overflow: showOverflow ? TextOverflow.ellipsis : TextOverflow.visible,
          maxLines: maxLine,
          text: TextSpan(
            children: [
              if (boldText.hasValue && showBoldBeforeText)
                TextSpan(
                  text: boldText ?? '',
                  style: boldStyle ??
                      const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              if (showBoldBeforeText) TextSpan(text: customSpace),
              TextSpan(
                text: text ?? '',
                style: style ?? const TextStyle(color: Colors.black),
              ),
              if (!showBoldBeforeText) TextSpan(text: customSpace),
              if (boldText.hasValue && !showBoldBeforeText)
                TextSpan(
                  text: boldText ?? '',
                  style: boldStyle ??
                      const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

///this widget used for show Card in same place CollapsibleCard is used same structures
/// it looks the same as collapsible card but do not expands used for navigate to new page
class CommonTab extends StatelessWidget {
  const CommonTab({super.key, required this.label});
  final String label;
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: stCardShape,
      elevation: 10,
      color: Colors.white,
      child: ListTile(
        title: Text(
          label,
          style: stCCNonExpandedHeaderTextStyle,
        ),
        trailing: const Icon(
          Icons.keyboard_arrow_right,
          size: 25,
        ),
      ),
    );
  }
}

class CommonSearchableDropDown extends StatefulWidget {
  const CommonSearchableDropDown({
    super.key,
    this.value,
    this.dropDownElements,
    this.onChanged,
    this.onClear,
    this.label,
    this.isEnable = false,
    this.isMandatory = false,
    this.directValidate = false,
    this.validator,
    this.visible = true,
    this.autovalidateMode,
  });

  final List<dynamic>? dropDownElements;
  final Function? onChanged;
  final Function? onClear;
  final String? label;
  final String? value;
  final bool isEnable;
  final bool visible;
  final bool isMandatory;
  final bool directValidate;
  final AutovalidateMode? autovalidateMode;

  final String? Function(dynamic)? validator;

  @override
  State<CommonSearchableDropDown> createState() =>
      _CommonSearchableDropDownState();
}

class _CommonSearchableDropDownState extends State<CommonSearchableDropDown> {
  TextEditingController txtcontroller = TextEditingController();

// #region methods for creation of Dropdown
  void onTextFieldTap() {
    List<SelectedListItem> listItems = <SelectedListItem>[];
    try {
      if ((widget.dropDownElements ?? []).isNotEmpty) {
        var getList = (widget.dropDownElements ?? []).toSet().toList();
        if (getList.isNotEmpty) {
          List<SelectedListItem> ddElementsList = getList.map(
            (dynamic item) {
              return SelectedListItem(value: jsonEncode(item), name: item.Name);
            },
          ).toList();

          listItems.addAll(ddElementsList);
        }
      }
    } catch (ex) {
      showToastMessage('Error while setting Dropdown');
    }
    DropDownState(
      DropDown(
        isDismissible: true,
        bottomSheetTitle: Text(
          widget.label.value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20.0,
          ),
        ),
        data: listItems,
        selectedItems: (List<SelectedListItem> selectedList) {
          /// this will return the full selectd Object in Json Form
          if (selectedList.isNotEmpty) {
            txtcontroller.text = selectedList[0].name;
            var selectedValue = jsonDecode(selectedList[0].value ?? '');
            if (widget.onChanged != null) {
              widget.onChanged!(selectedValue);
            }
          }
        },
        enableMultipleSelection: false,
      ),
      heightOfBottomSheet: Get.height,
    ).showModal(context);
  }

  @override
  void initState() {
    createListing();
    super.initState();
  }

  createListing() {
    try {
      if (widget.value.hasValue &&
          (widget.dropDownElements ?? <dynamic>[]).isNotEmpty) {
        txtcontroller.text = ((widget.dropDownElements ?? <dynamic>[])
                .firstWhere((e) => e.Id == widget.value)
                .Name ??
            '');
      } else {
        txtcontroller.text = '';
      }
    } catch (ex) {
      txtcontroller.text = '';
    }
  }

  @override
  void didUpdateWidget(covariant CommonSearchableDropDown oldWidget) {
    setState(() {
      txtcontroller.text = '';
    });
    setState(() {
      try {
        if (widget.value.hasValue &&
            (widget.dropDownElements ?? <dynamic>[]).isNotEmpty) {
          var filteredList = ((widget.dropDownElements ?? <dynamic>[])
              .where((e) => e.Id == widget.value)
              .toList());
          txtcontroller.text = filteredList.isNotEmpty
              ? txtcontroller.text = filteredList.first.Name ?? ''
              : '';
        }
      } catch (ex) {
        InsertLog(ex);
      }
    });
    super.didUpdateWidget(oldWidget);
  }

// #endregion
  @override
  Widget build(BuildContext context) {
    if (!widget.visible.value) {
      return const SizedBox.shrink();
    } else {
      return Padding(
        padding: const EdgeInsets.all(4.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Visibility(
              visible: widget.label.isNotEmpty,
              child: RichText(
                text: TextSpan(
                  text: widget.label,
                  style: const TextStyle(color: Colors.blue),
                  children: !widget.isMandatory
                      ? null
                      : const <TextSpan>[
                          TextSpan(
                              text: ' *',
                              style: TextStyle(color: kMandatoryColor)),
                        ],
                ),
              ),
            ),
            TextFormField(
              controller: txtcontroller,
              autovalidateMode: widget.autovalidateMode,
              onChanged: (val) {},
              onTap: () {
                try {
                  onTextFieldTap();
                } finally {
                  FocusScope.of(context).unfocus();
                }
              },
              readOnly: true,
              decoration: InputDecoration(
                suffixIcon: InkWell(
                  child: const Icon(
                    Icons.cancel,
                  ),
                  onTap: () {
                    try {
                      setState(() {
                        txtcontroller.text = '';
                      });
                      onTextFieldTap();
                      if (widget.onClear != null) {
                        widget.onClear!();
                      }
                    } finally {
                      FocusScope.of(context).unfocus();
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      );
    }
  }
}

class ShowSegmentData extends StatelessWidget {
  const ShowSegmentData({
    super.key,
    this.productline,
    this.category,
    this.subcategory,
    this.status,
    this.borderRadius = 10,
    this.color,
    this.colorCode,
    this.padding = const EdgeInsets.fromLTRB(7, 5, 7, 7),
  });

  final String? productline;
  final String? category;
  final String? subcategory;
  final String? status;
  final double borderRadius;
  final Color? color;
  final String? colorCode;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Segments',
          style: TextStyle(
            fontWeight: ui.FontWeight.bold,
          ),
        ),
        if (productline.hasValue)
          const SizedBox(
            height: 10,
          ),
        if (productline.hasValue)
          IconWithText(
            getFormatedProductLineCategoryName(
                productline, category, subcategory),
            customSpace: '  ',
            icon: FontAwesome.cubes_solid,
            padding: const EdgeInsets.only(bottom: 5),
          ),
        if (status.hasValue)
          if (status.hasValue)
            ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
              child: Container(
                color: Colors.blue,
                padding: padding,
                child: Text(
                  status ?? '',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
      ],
    );
  }
}

void showErrorDialog(String title, String message) {
    Get.defaultDialog(
      title: title,
      content: Text(message),
      confirm: ElevatedButton(
        onPressed: () => Get.back(),
        child: const Text('OK'),
      ),
    );
  }
  extension SerializableList on List<BaseEntity> {
  List<Map<String, dynamic>> toJsonList() {
    return this.map((e) => e.toJson()).toList();
  }
}