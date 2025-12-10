// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_table.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DataTableSearch _$DataTableSearchFromJson(Map<String, dynamic> json) =>
    DataTableSearch()
      ..draw = json['draw'] as String
      ..length = json['length'] as int
      ..start = json['start'] as int
      ..Search = json['Search'] as String?
      ..PlId = json['PlId'] as String?;

Map<String, dynamic> _$DataTableSearchToJson(DataTableSearch instance) =>
    <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
    };

DatatableCommon _$DatatableCommonFromJson(Map<String, dynamic> json) =>
    DatatableCommon()..RowCount = json['RowCount'] as int?;

Map<String, dynamic> _$DatatableCommonToJson(DatatableCommon instance) =>
    <String, dynamic>{
      'RowCount': instance.RowCount,
    };
