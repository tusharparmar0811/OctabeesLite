import 'package:flutter/material.dart';
import 'package:octabees/Modules/Others/app_constants.dart';

TextInputDecoration(Color BorderColor, String labelText, Widget? suffixIcon) {
  return InputDecoration(
      focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey[600]!)),
      enabledBorder: UnderlineInputBorder(
        borderSide: BorderSide(color: BorderColor),
      ),
      labelText: labelText,
      // labelStyle: TextStyle(color: Colors.grey[700]),
      suffixIcon: suffixIcon);
}

const Color stDefaultBackgroundColor = Color(0xFFE8EAF6);

// #region this is used with card wise structure
final EdgeInsets? stTilePadding =
    kShowCardWiseGroupView ? null : EdgeInsets.zero;
final EdgeInsets stListViewPadding =
    kShowCardWiseGroupView ? const EdgeInsets.all(10) : EdgeInsets.zero;
final EdgeInsets? stInvertTilePadding =
    kShowCardWiseGroupView ? null : const EdgeInsets.only();
// #endregion

// #region define common Style here
final RoundedRectangleBorder stCardShape = RoundedRectangleBorder(
  borderRadius: BorderRadius.circular(15.0),
);
final RoundedRectangleBorder stCardShapeMini = RoundedRectangleBorder(
  borderRadius: BorderRadius.circular(10.0),
);
const stHeader1 = TextStyle(
    fontSize: header1, color: Colors.blue, fontWeight: FontWeight.w500);

// #endregion

// #region define simple padding  here

const EdgeInsets stPaddingBottom5 = EdgeInsets.only(bottom: 5);
const EdgeInsets stPaddingBottom8 = EdgeInsets.only(bottom: 8);
const EdgeInsets stPaddingBottom10 = EdgeInsets.only(bottom: 10);
const EdgeInsets stPaddingBottom20 = EdgeInsets.only(bottom: 20);
const EdgeInsets stPaddingZero = EdgeInsets.zero;

// #endregion

const TextStyle stCCNonExpandedHeaderTextStyle =
    TextStyle(fontSize: 15, fontWeight: FontWeight.bold);

const TextStyle stCCExpandedHeaderTextStyle =
    TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.blue);

const TextInputType stPriceTextInputType =
    TextInputType.numberWithOptions(decimal: true, signed: true);
