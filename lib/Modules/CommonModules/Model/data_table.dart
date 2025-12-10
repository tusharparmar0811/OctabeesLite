// ignore_for_file: non_constant_identifier_names

import 'package:json_annotation/json_annotation.dart';

part 'data_table.g.dart';

@JsonSerializable()
class DataTableSearch {
  String draw = '';
  int length = 10;
  int start = 0;
  String? Search = '';
  String? PlId = '';

  DataTableSearch();
  factory DataTableSearch.fromJson(Map<String, dynamic> json) =>
      _$DataTableSearchFromJson(json);
  Map<String, dynamic> toJson() => _$DataTableSearchToJson(this);
}

@JsonSerializable()
class DatatableCommon {
  int? RowCount = 0;
  DatatableCommon();
  factory DatatableCommon.fromJson(Map<String, dynamic> json) =>
      _$DatatableCommonFromJson(json);
  Map<String, dynamic> toJson() => _$DatatableCommonToJson(this);
}
