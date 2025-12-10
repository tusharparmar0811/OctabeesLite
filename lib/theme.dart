import 'package:flutter/material.dart';
import 'package:octabees/Modules/Others/style.dart';

const Color defaultBlueColor = Color(0xFF005288);
const Color blueBackgroundColor = Color(0xff2196f3);
ThemeData theme(BuildContext context) {
  return ThemeData(
    useMaterial3: false,
    buttonTheme: const ButtonThemeData(
      buttonColor: defaultBlueColor,
    ),
    scaffoldBackgroundColor: const Color(0xFFE8EAF6),
    // appBarTheme: Theme.of(context).appBarTheme.copyWith(
    //     systemOverlayStyle:
    //         const SystemUiOverlayStyle(statusBarColor: Colors.transparent)),
    visualDensity: VisualDensity.adaptivePlatformDensity,
    pageTransitionsTheme: const PageTransitionsTheme(builders: {
      TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      TargetPlatform.android: OpenUpwardsPageTransitionsBuilder(),
      TargetPlatform.windows: ZoomPageTransitionsBuilder(),
    }),
    cardTheme: CardTheme(
      color: Colors.white,
      elevation: 5,
      shape: stCardShape,
    ),
    iconTheme: const IconThemeData(color: defaultBlueColor),
    fontFamily: '',
    disabledColor: Colors.grey,
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      elevation: 5,
      foregroundColor: Colors.white,
      backgroundColor: blueBackgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30.0),
      ),
    ),
    bottomAppBarTheme: const BottomAppBarTheme(
      color: blueBackgroundColor,
      height: 50,
      elevation: 5,
    ),
  );
}
