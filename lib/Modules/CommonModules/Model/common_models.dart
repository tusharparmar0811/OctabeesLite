// ignore_for_file: non_constant_identifier_names, constant_identifier_names, camel_case_types

import 'package:flutter/foundation.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:octabees/Modules/CommonModules/Model/data_table.dart';

import '../../../all_models.dart';

part 'common_models.g.dart';

@JsonSerializable()
class BaseEntity {
  String? Id;
  bool? IsDelete = false;
  String? CreatedBy;
  DateTime? CreatedDate;
  String? UpdatedBy;
  DateTime? UpdatedDate;
  BaseEntity();
  factory BaseEntity.fromJson(Map<String, dynamic> json) =>
      _$BaseEntityFromJson(json);
  Map<String, dynamic> toJson() => _$BaseEntityToJson(this);
}

@JsonSerializable()
class ErrorLogViewModel {
  String? Message = '';
  String? InnerException = '';
  String? StackTrace = '';

  ErrorLogViewModel();
  factory ErrorLogViewModel.fromJson(Map<String, dynamic> json) =>
      _$ErrorLogViewModelFromJson(json);
  Map<String, dynamic> toJson() => _$ErrorLogViewModelToJson(this);
}

@JsonSerializable()
class Note {
  String? NoteContent = '';
  String? NoteTitle = '';
  String? ReferenceId = '';
  String? BusinessId = '';
  bool NoteToCustomer = false;
  bool? InternalConversation;
  bool? IsQuery;
  String? OrderType;
  String? Assignto;
  Note();
  factory Note.fromJson(Map<String, dynamic> json) => _$NoteFromJson(json);
  Map<String, dynamic> toJson() => _$NoteToJson(this);
}

@JsonSerializable()
class NoteSearch extends DataTableSearch {
  String? ReferenceId;
  String? LeadId;
  String? QuoteId;
  String? CustomerId;
  String? ConvertLeadId;
  String? ConvertQuoteId;
  String? ConvertCOId;
  String? PageType;
  NoteSearch();
  factory NoteSearch.fromJson(Map<String, dynamic> json) =>
      _$NoteSearchFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$NoteSearchToJson(this);
}

@JsonSerializable()
class LookupViewModel {
  String? Id;
  String? LeadStatusId;
  String? CategoryId;
  String? ParentId;
  String? Name;
  String? SubValue;
  String? ParentName;
  int? Order;
  LookupViewModel();
  factory LookupViewModel.fromJson(Map<String, dynamic> json) =>
      _$LookupViewModelFromJson(json);
  Map<String, dynamic> toJson() => _$LookupViewModelToJson(this);
}

@JsonSerializable()
class locationServiceModel {
  String? address;
  double? latitude;
  double? longitude;
  DateTime? timestamp;
  double? altitude;
  double? accuracy;
  double? heading;
  double? speed;
  double? speedAccuracy;
  bool? isMocked;

  locationServiceModel();
  factory locationServiceModel.fromJson(Map<String, dynamic> json) =>
      _$locationServiceModelFromJson(json);
  Map<String, dynamic> toJson() => _$locationServiceModelToJson(this);
}

@JsonSerializable()
class CountryViewModel {
  String? CountryId;
  String? Name = '';
  int? Order;

  CountryViewModel();
  factory CountryViewModel.fromJson(Map<String, dynamic> json) =>
      _$CountryViewModelFromJson(json);
  Map<String, dynamic> toJson() => _$CountryViewModelToJson(this);
}

@JsonSerializable()
class FormValidation extends BaseEntity {
  int? ValidationType;
  FormValidationTypes? ValidationForId;
  String? ConversionTo = '';
  String? ProductLineId = '';
  String? CategoryId = '';
  String? SubCategoryId = '';
  String? StatusId = '';
  String? TenantId = '';
  String? ValidationFields = '';
  String? CreateNewValidationFields = '';
  String? ValidationFor = '';
  String? ModuleId = '';
  String? EntityId = '';
  List<String> ProductLineIdList = [];

  FormValidation();
  factory FormValidation.fromJson(Map<String, dynamic> json) =>
      _$FormValidationFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$FormValidationToJson(this);
}

enum FormValidationTypes {
  Lead(1),
  Quotation(2),
  CustomerOrderNew(3),
  CustomerOrder(4),
  PurchaseOrder(5),
  Tender(6),
  Bill(7),
  Invoice(8),
  SubOrder(9),
  OMProjects(10),
  Vendor(11),
  ExpenseBooking(12),
  Customer(13),
  SubProject(14),
  EmployeeProfile(15);

  const FormValidationTypes(this.value);
  final num value;
}

@JsonSerializable()
class FormValidtionCount {
  List<String> DocumentFormValidation = [];
  int? StatusFormValidation;
  String? requiredStatusName;
  String? DocumentNames;
  String? FieldNames;

  FormValidtionCount();
  factory FormValidtionCount.fromJson(Map<String, dynamic> json) =>
      _$FormValidtionCountFromJson(json);
  Map<String, dynamic> toJson() => _$FormValidtionCountToJson(this);
}

@JsonSerializable()
class CallLog {
  DateTime? CallDateTime;
  DateTime? NextCallDateTime;
  String? CallDescription;
  String? CallStatus;
  String? ReferenceId;
  String? BusinessId;
  String? StatusName;

  CallLog();
  factory CallLog.fromJson(Map<String, dynamic> json) =>
      _$CallLogFromJson(json);

  Map<String, dynamic> toJson() => _$CallLogToJson(this);
}

@JsonSerializable()
class Template extends DataTableSearch {
  String? TemplateName;
  int? TemplateType;
  int? TemplateFor;
  String? ProductLineId;
  String? CategoryId;
  String? SubCategoryId;
  String? RefrenceId;
  String? TemplateReferenceId;

  Template();
  factory Template.fromJson(Map<String, dynamic> json) =>
      _$TemplateFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$TemplateToJson(this);
}

@JsonSerializable(explicitToJson: true)
class DocumentTemplate extends BaseEntity {
  String? Template;
  String? TemplateName;
  String? get Name => TemplateName;
  int? TemplateType;
  String? Token;
  String? Subject;
  String? From;
  String? To;
  int? TemplateFor;
  bool? IsDefaultTemplate;
  String? ProductLineId;
  String? RefrenceId;
  String? TemplateReferenceId;
  String? TermsAndConditions;
  String? BranchId;
  String? CC;
  String? BCC;
  String? TenantId;
  String? Category;
  String? SubCategory;
  bool? IsHeader;
  bool? IsFooter;
  String? SMSDLTTEID;
  String? SMSSenderId;
  bool? IsSystemTemplate;
  String? SMSAPITemplateId;
  // MyIconData? DropdownIcon;

  List<Document>? EmailAttchmentList = <Document>[];
  DocumentTemplate();
  factory DocumentTemplate.fromJson(Map<String, dynamic> json) =>
      _$DocumentTemplateFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$DocumentTemplateToJson(this);
}

@JsonSerializable()
class TemplateList {
  String? Id;
  String? TemplateName;
  int? TemplateType;
  String? TemplateTypeName;
  String? Subject;
  String? From;
  String? To;
  String? Template;
  String? FromName;
  bool? IsDefaultTemplate;
  int? TemplateFor;
  String? ProductLineId;
  String? RefrenceId;
  String? TemplateForName;
  String? TermsAndConditions;
  String? BranchId;
  String? CC;
  String? BCC;
  List<Document> EmailAttchmentList = <Document>[];
  bool? IsHeader;
  bool? IsFooter;
  bool? IsSystemTemplate;
  String? SMSDLTTEID;
  String? SMSSenderId;
  String? Category;
  String? SubCategory;
  String? ProductLineName;
  String? CategoryName;
  String? SubCategoryName;
  String? BranchName;
  String? Body;

  String? SMSAPITemplateId;

  TemplateList();
  factory TemplateList.fromJson(Map<String, dynamic> json) =>
      _$TemplateListFromJson(json);

  Map<String, dynamic> toJson() => _$TemplateListToJson(this);
}

@JsonSerializable()
class OrderPDF {
  String? TemplateID;
  String? OrderID;
  String? OrderType;
  String? TemplateData;
  String? PaymentId;
  String? DocumentId;
  String? Termsandconditiondata;
  String? TermsAndConditions;
  bool? ProcessDocuments;
  String? CommonDispatchData;
  String? Prefix;
  bool? IsHtmlPreview;
  String? tenantId;
  bool? IsProformaInvoice;
  String? ObjectURL;
  String? Email;
  String? ContactNo;
  String? Subject;
  bool? ForApproval;

  bool? IsSendWhatsAPP;

  OrderPDF();
  factory OrderPDF.fromJson(Map<String, dynamic> json) =>
      _$OrderPDFFromJson(json);

  Map<String, dynamic> toJson() => _$OrderPDFToJson(this);
}

@JsonSerializable()
class JSFile {
  // @Uint8ListConverter()
  // Uint8List? DocumentByteData;
  String? DocumentByteData;
  double? lastModified;
  DateTime? lastModifiedDate;
  String? name;
  String? type;
  String? DataBuffer;
  String? CreatedDateDatestring;
  String? blobData;
  double? size;
  JSFile();
  factory JSFile.fromJson(Map<String, dynamic> json) => _$JSFileFromJson(json);

  Map<String, dynamic> toJson() => _$JSFileToJson(this);
}

@JsonSerializable()
class CallStatusModel {
  String? LeadStatusId;
  String? get Id => LeadStatusId;
  String? Name;
  int? Order;

  CallStatusModel();
  factory CallStatusModel.fromJson(Map<String, dynamic> json) =>
      _$CallStatusModelFromJson(json);

  Map<String, dynamic> toJson() => _$CallStatusModelToJson(this);
}

@JsonSerializable()
class Email {
  String To = '';
  String BCC = '';
  String CC = '';
  String ReplyTo = '';
  List<String> ToList = [];
  List<String> BCCList = [];
  List<String> CCList = [];
  List<String> ReplyToList = [];
  String From = '';
  String FromId = '';
  String Subject = '';

  String Body = '';

  List<String> AttachmentFullPath = [];
  String UserName = '';
  String Password = '';
  int Port = 0;
  bool EnableSsl = false;

  List<DocLibrarayAttachment> AttachmentFileNames = [];
  // List<Attachment> AttachmentsList =[];
  List<String> AttachmentIds = [];
  String EmailTemplate = '';
  String ReferenceId = '';
  String UserId = '';
  String FromName = '';
  String? DocumentTemplateId = '';
  String? EmailTemplateId = '';

  String PageType = '';
  String DocumentName = '';
  String DocumentByteData = '';
  String DataBuffer = '';
  List<Dropdown> VendorEmails = [];
  List<String> EmployeeEmails = [];
  String? UserRole = '';

  Email();
  factory Email.fromJson(Map<String, dynamic> json) => _$EmailFromJson(json);

  Map<String, dynamic> toJson() => _$EmailToJson(this);
}

class Uint8ListConverter implements JsonConverter<Uint8List?, List<int>?> {
  const Uint8ListConverter();

  @override
  Uint8List? fromJson(List<int>? json) {
    return json == null ? null : Uint8List.fromList(json);
  }

  @override
  List<int>? toJson(Uint8List? object) {
    return object?.toList();
  }
}

@JsonSerializable()
class DocLibrarayAttachment {
  String UniqueFileName = '';
  String FileExtension = '';
  String DocumentName = '';

  DocLibrarayAttachment();
  factory DocLibrarayAttachment.fromJson(Map<String, dynamic> json) =>
      _$DocLibrarayAttachmentFromJson(json);

  Map<String, dynamic> toJson() => _$DocLibrarayAttachmentToJson(this);
}

@JsonSerializable()
class DashboardCounter {
  String Label = '';
  String Value = '';
  String Description = '';
  String Color = '';

  DashboardCounter();
  factory DashboardCounter.fromJson(Map<String, dynamic> json) =>
      _$DashboardCounterFromJson(json);

  Map<String, dynamic> toJson() => _$DashboardCounterToJson(this);
}

@JsonSerializable()
class BIDashboardReport {
  int? DataReportId;
  String? DataReportName;
  String? RoleName;
  bool? IsDefault;
  String? ReportName;

  BIDashboardReport();
  factory BIDashboardReport.fromJson(Map<String, dynamic> json) =>
      _$BIDashboardReportFromJson(json);

  Map<String, dynamic> toJson() => _$BIDashboardReportToJson(this);
}

@JsonSerializable()
class ReqParam {
  String? Action;
  int? ReportId;
  String? UniqueName;
  String? ReportRefId;
  Map<String, String?>? Filters;
  String? BranchId;
  String? TenantId;
  String? UserId;
  String? DataProjectName;
  String? Owner;
  String? CurrencyFormat;
  int? TabId;
  bool? IsMobileApp;

  ReqParam();
  factory ReqParam.fromJson(Map<String, dynamic> json) =>
      _$ReqParamFromJson(json);

  Map<String, dynamic> toJson() => _$ReqParamToJson(this);
}

@JsonSerializable()
class ComponentsRequest {
  int? Id;
  String? Name;
  String? ToolType;
  int? ColumnSize;
  dynamic Results;
  dynamic DataResults;
  int? Position;

  ComponentsRequest();
  factory ComponentsRequest.fromJson(Map<String, dynamic> json) =>
      _$ComponentsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ComponentsRequestToJson(this);
}

@JsonSerializable()
class CounterModel {
  String? value;
  String? label;
  String? icon;
  String? bgcolor;
  bool? showinfo;
  String? info;
  String? StringFormat;
  bool? ShowIcon;
  bool? ShowSubReport;
  String? ColumnName;
  CounterModel();
  factory CounterModel.fromJson(Map<String, dynamic> json) =>
      _$CounterModelFromJson(json);

  Map<String, dynamic> toJson() => _$CounterModelToJson(this);
}
