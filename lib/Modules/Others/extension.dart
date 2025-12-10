//
// extension on string class to parse/construct a duration
//

import 'package:get/get_rx/src/rx_types/rx_types.dart';

extension DurationParsing on String {
  Duration parseDuration() {
    // accepts C# TimeSpan [-]d.hh:mm:ss.ff
    final regexp = RegExp(
        r'(?:(?<ne>-))?(?:(?:(?<dd>0*[0-9]+)[.])?(?:(?<HH>0*[2][0-3]|0*[1][0-9]|0*[0-9])[:]))?(?<mm>(?<=:)0*[0-5]?[0-9]|0*[5-9]?[0-9](?=[:]))(?:[:](?<ss>0*[0-5]?[0-9](?:[.][0-9]{0,7})?))?');

    final match = regexp.firstMatch(this);
    int days = int.parse((match?.namedGroup('dd')) ?? '0');
    int hours = int.parse((match?.namedGroup('HH')) ?? '0');
    int mins = int.parse((match?.namedGroup('mm')) ?? '0');
    int usecs =
        (double.parse((match?.namedGroup('ss')) ?? '0.0') * 1000000).round();
    bool negative = match?.namedGroup('ne') == '-';

    final duration =
        Duration(days: days, hours: hours, minutes: mins, microseconds: usecs);

    return negative ? Duration.zero - duration : duration;
  }
}

// static extensions are not allowed, so closest might be
// this pattern implemented using method above
extension DurationExt on Duration {
  static Duration fromString(String str) {
    return str.parseDuration();
  }
}

extension RxStringExtension on RxString {
// both hasValue and isnotempty are same do the changes in both if needed else do not change it
  /// `hasValue` checks the value is `empty, null, blank space, GUID empty or Not`
  bool get hasValue {
    if ((value).replaceAll(' ', '') != '') {
      if (isGuidEmpty) {
        return false;
      } else {
        return true;
      }
    } else {
      return false;
    }
  }

  /// `isGuidEmpty` checks the value is `GUID empty` or not
  bool get isGuidEmpty {
    return (value) == '00000000-0000-0000-0000-000000000000';
  }

  /// `isEmpty` checks the value is `empty, null, blank space`
  bool get isEmpty {
    return (value).replaceAll(' ', '') == '';
  }
}

extension StringExtension on String? {
  /// `value` method returns empty string if value is null or value
  String get value {
    return this ?? '';
  }

  /// `string` method returns empty string if value is null or value
  String get string {
    return this ?? '';
  }

  /// `isGuidEmpty` checks the value is `GUID empty` or not
  bool get isGuidEmpty {
    return (this ?? '') == '00000000-0000-0000-0000-000000000000';
  }

  /// `isEmpty` checks the value is `empty, null, blank space`
  bool get isEmpty {
    return (this ?? '').replaceAll(' ', '') == '';
  }

  // both hasValue and isnotempty are same do the changes in both if needed else do not change it
  /// `hasValue` checks the value is `empty, null, blank space, GUID empty or Not`
  bool get hasValue {
    if ((this ?? '').replaceAll(' ', '') != '' && this != 'null') {
      if (isGuidEmpty) {
        return false;
      } else {
        return true;
      }
    } else {
      return false;
    }
  }

  /// `toLowerCase`  this checks value and return in lowercase
  String toLowerCase() {
    return value.toLowerCase();
  }

  /// `isNotEmpty` checks the value is `empty, null, blank space, GUID empty or Not`
  bool get isNotEmpty {
    if ((this ?? '').replaceAll(' ', '') != '' && this != 'null') {
      if (isGuidEmpty) {
        return false;
      } else {
        return true;
      }
    } else {
      return false;
    }
  }

  /// `toInt` method convert `Stirng? => Int` or retuns 0 as output
  int toInt() {
    int ret = 0;
    if (hasValue) {
      var doubleOutput = double.tryParse(value) ?? 0;
      ret = doubleOutput.toInt();
    }
    return ret;
  }

  /// `toDouble` method convert `Stirng? => Double` or retuns 0.00 as output
  double toDouble() {
    double ret = 0.00;
    if (hasValue) {
      ret = double.tryParse(value) ?? 0.00;
    }
    return ret;
  }

  bool get isTrue {
    if (hasValue) {
      if (value.toLowerCase().trim() == 'true') {
        return true;
      }
    }
    return false;
  }
}

extension DoubleExtension on double? {
  /// `string` method convert `Double? into String` or retuns empty String for display in view type Widgets
  String get string {
    if (this != null) {
      return toString();
    } else {
      return '';
    }
  }

  /// `value` returns the value or 0.00 if its null
  double get value {
    return this ?? 0.00;
  }

  // `toFixed` method is creating the double for specific decimal and create work flow easy
  double toFixed(int? decimals) {
    return double.parse(value.toStringAsFixed(decimals.value));
  }

  String toStringAsFixed(int? decimals) {
    return value.toStringAsFixed(decimals ?? 0);
  }

  double toPrecision(int? decimals) {
    return value.toPrecision(decimals.value);
  }
}

extension IntExtension on int? {
  /// `string` method convert `int? into String` or retuns empty String for display in view type Widgets
  String get string {
    if (this != null) {
      return toString();
    } else {
      return '';
    }
  }

  /// `value` returns the value or 0 if its null
  int get value {
    return this ?? 0;
  }

  bool get hasValue {
    if (this == null) {
      return false;
    }
    return true;
  }
}

extension ListExtension on List? {
  /// returns the empty List if its null
  List get value {
    return this ?? [];
  }

  bool get isEmpty {
    if (this == null) {
      return true;
    } else if (value.isEmpty) {
      return true;
    } else {
      return false;
    }
  }

  bool get isNotEmpty {
    if (this == null) {
      return false;
    } else if (value.isEmpty) {
      return false;
    } else {
      return true;
    }
  }
}

extension BoolExtension on bool? {
  /// returns the empty List if its null
  bool get value {
    return this ?? false;
  }

  bool get isTrue {
    return value == true;
  }

  bool get isFalse {
    return value == false;
  }
}

extension Range on num {
  bool isBetween(num from, num to) {
    return from < this && this < to;
  }
}

extension DynamicCasting on dynamic {
  T? as<T>() => this is T ? this as T : null;
}
