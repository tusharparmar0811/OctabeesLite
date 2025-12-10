// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'common_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BaseEntity _$BaseEntityFromJson(Map<String, dynamic> json) => BaseEntity()
  ..Id = json['Id'] as String?
  ..IsDelete = json['IsDelete'] as bool?
  ..CreatedBy = json['CreatedBy'] as String?
  ..CreatedDate = json['CreatedDate'] == null
      ? null
      : DateTime.parse(json['CreatedDate'] as String)
  ..UpdatedBy = json['UpdatedBy'] as String?
  ..UpdatedDate = json['UpdatedDate'] == null
      ? null
      : DateTime.parse(json['UpdatedDate'] as String);

Map<String, dynamic> _$BaseEntityToJson(BaseEntity instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
    };

ErrorLogViewModel _$ErrorLogViewModelFromJson(Map<String, dynamic> json) =>
    ErrorLogViewModel()
      ..Message = json['Message'] as String?
      ..InnerException = json['InnerException'] as String?
      ..StackTrace = json['StackTrace'] as String?;

Map<String, dynamic> _$ErrorLogViewModelToJson(ErrorLogViewModel instance) =>
    <String, dynamic>{
      'Message': instance.Message,
      'InnerException': instance.InnerException,
      'StackTrace': instance.StackTrace,
    };

Note _$NoteFromJson(Map<String, dynamic> json) => Note()
  ..NoteContent = json['NoteContent'] as String?
  ..NoteTitle = json['NoteTitle'] as String?
  ..ReferenceId = json['ReferenceId'] as String?
  ..BusinessId = json['BusinessId'] as String?
  ..NoteToCustomer = json['NoteToCustomer'] as bool
  ..InternalConversation = json['InternalConversation'] as bool?
  ..IsQuery = json['IsQuery'] as bool?
  ..OrderType = json['OrderType'] as String?
  ..Assignto = json['Assignto'] as String?;

Map<String, dynamic> _$NoteToJson(Note instance) => <String, dynamic>{
      'NoteContent': instance.NoteContent,
      'NoteTitle': instance.NoteTitle,
      'ReferenceId': instance.ReferenceId,
      'BusinessId': instance.BusinessId,
      'NoteToCustomer': instance.NoteToCustomer,
      'InternalConversation': instance.InternalConversation,
      'IsQuery': instance.IsQuery,
      'OrderType': instance.OrderType,
      'Assignto': instance.Assignto,
    };

NoteSearch _$NoteSearchFromJson(Map<String, dynamic> json) => NoteSearch()
  ..draw = json['draw'] as String
  ..length = json['length'] as int
  ..start = json['start'] as int
  ..Search = json['Search'] as String?
  ..PlId = json['PlId'] as String?
  ..ReferenceId = json['ReferenceId'] as String?
  ..LeadId = json['LeadId'] as String?
  ..QuoteId = json['QuoteId'] as String?
  ..CustomerId = json['CustomerId'] as String?
  ..ConvertLeadId = json['ConvertLeadId'] as String?
  ..ConvertQuoteId = json['ConvertQuoteId'] as String?
  ..ConvertCOId = json['ConvertCOId'] as String?
  ..PageType = json['PageType'] as String?;

Map<String, dynamic> _$NoteSearchToJson(NoteSearch instance) =>
    <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'ReferenceId': instance.ReferenceId,
      'LeadId': instance.LeadId,
      'QuoteId': instance.QuoteId,
      'CustomerId': instance.CustomerId,
      'ConvertLeadId': instance.ConvertLeadId,
      'ConvertQuoteId': instance.ConvertQuoteId,
      'ConvertCOId': instance.ConvertCOId,
      'PageType': instance.PageType,
    };

LookupViewModel _$LookupViewModelFromJson(Map<String, dynamic> json) =>
    LookupViewModel()
      ..Id = json['Id'] as String?
      ..LeadStatusId = json['LeadStatusId'] as String?
      ..CategoryId = json['CategoryId'] as String?
      ..ParentId = json['ParentId'] as String?
      ..Name = json['Name'] as String?
      ..SubValue = json['SubValue'] as String?
      ..ParentName = json['ParentName'] as String?
      ..Order = json['Order'] as int?;

Map<String, dynamic> _$LookupViewModelToJson(LookupViewModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'LeadStatusId': instance.LeadStatusId,
      'CategoryId': instance.CategoryId,
      'ParentId': instance.ParentId,
      'Name': instance.Name,
      'SubValue': instance.SubValue,
      'ParentName': instance.ParentName,
      'Order': instance.Order,
    };

locationServiceModel _$locationServiceModelFromJson(
        Map<String, dynamic> json) =>
    locationServiceModel()
      ..address = json['address'] as String?
      ..latitude = (json['latitude'] as num?)?.toDouble()
      ..longitude = (json['longitude'] as num?)?.toDouble()
      ..timestamp = json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String)
      ..altitude = (json['altitude'] as num?)?.toDouble()
      ..accuracy = (json['accuracy'] as num?)?.toDouble()
      ..heading = (json['heading'] as num?)?.toDouble()
      ..speed = (json['speed'] as num?)?.toDouble()
      ..speedAccuracy = (json['speedAccuracy'] as num?)?.toDouble()
      ..isMocked = json['isMocked'] as bool?;

Map<String, dynamic> _$locationServiceModelToJson(
        locationServiceModel instance) =>
    <String, dynamic>{
      'address': instance.address,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'timestamp': instance.timestamp?.toIso8601String(),
      'altitude': instance.altitude,
      'accuracy': instance.accuracy,
      'heading': instance.heading,
      'speed': instance.speed,
      'speedAccuracy': instance.speedAccuracy,
      'isMocked': instance.isMocked,
    };

CountryViewModel _$CountryViewModelFromJson(Map<String, dynamic> json) =>
    CountryViewModel()
      ..CountryId = json['CountryId'] as String?
      ..Name = json['Name'] as String?
      ..Order = json['Order'] as int?;

Map<String, dynamic> _$CountryViewModelToJson(CountryViewModel instance) =>
    <String, dynamic>{
      'CountryId': instance.CountryId,
      'Name': instance.Name,
      'Order': instance.Order,
    };

FormValidation _$FormValidationFromJson(Map<String, dynamic> json) =>
    FormValidation()
      ..Id = json['Id'] as String?
      ..IsDelete = json['IsDelete'] as bool?
      ..CreatedBy = json['CreatedBy'] as String?
      ..CreatedDate = json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String)
      ..UpdatedBy = json['UpdatedBy'] as String?
      ..UpdatedDate = json['UpdatedDate'] == null
          ? null
          : DateTime.parse(json['UpdatedDate'] as String)
      ..ValidationType = json['ValidationType'] as int?
      ..ValidationForId = $enumDecodeNullable(
          _$FormValidationTypesEnumMap, json['ValidationForId'])
      ..ConversionTo = json['ConversionTo'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..CategoryId = json['CategoryId'] as String?
      ..SubCategoryId = json['SubCategoryId'] as String?
      ..StatusId = json['StatusId'] as String?
      ..TenantId = json['TenantId'] as String?
      ..ValidationFields = json['ValidationFields'] as String?
      ..CreateNewValidationFields = json['CreateNewValidationFields'] as String?
      ..ValidationFor = json['ValidationFor'] as String?
      ..ModuleId = json['ModuleId'] as String?
      ..EntityId = json['EntityId'] as String?
      ..ProductLineIdList = (json['ProductLineIdList'] as List<dynamic>)
          .map((e) => e as String)
          .toList();

Map<String, dynamic> _$FormValidationToJson(FormValidation instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'ValidationType': instance.ValidationType,
      'ValidationForId': _$FormValidationTypesEnumMap[instance.ValidationForId],
      'ConversionTo': instance.ConversionTo,
      'ProductLineId': instance.ProductLineId,
      'CategoryId': instance.CategoryId,
      'SubCategoryId': instance.SubCategoryId,
      'StatusId': instance.StatusId,
      'TenantId': instance.TenantId,
      'ValidationFields': instance.ValidationFields,
      'CreateNewValidationFields': instance.CreateNewValidationFields,
      'ValidationFor': instance.ValidationFor,
      'ModuleId': instance.ModuleId,
      'EntityId': instance.EntityId,
      'ProductLineIdList': instance.ProductLineIdList,
    };

const _$FormValidationTypesEnumMap = {
  FormValidationTypes.Lead: 'Lead',
  FormValidationTypes.Quotation: 'Quotation',
  FormValidationTypes.CustomerOrderNew: 'CustomerOrderNew',
  FormValidationTypes.CustomerOrder: 'CustomerOrder',
  FormValidationTypes.PurchaseOrder: 'PurchaseOrder',
  FormValidationTypes.Tender: 'Tender',
  FormValidationTypes.Bill: 'Bill',
  FormValidationTypes.Invoice: 'Invoice',
  FormValidationTypes.SubOrder: 'SubOrder',
  FormValidationTypes.OMProjects: 'OMProjects',
  FormValidationTypes.Vendor: 'Vendor',
  FormValidationTypes.ExpenseBooking: 'ExpenseBooking',
  FormValidationTypes.Customer: 'Customer',
  FormValidationTypes.SubProject: 'SubProject',
  FormValidationTypes.EmployeeProfile: 'EmployeeProfile',
};

FormValidtionCount _$FormValidtionCountFromJson(Map<String, dynamic> json) =>
    FormValidtionCount()
      ..DocumentFormValidation =
          (json['DocumentFormValidation'] as List<dynamic>)
              .map((e) => e as String)
              .toList()
      ..StatusFormValidation = json['StatusFormValidation'] as int?
      ..requiredStatusName = json['requiredStatusName'] as String?
      ..DocumentNames = json['DocumentNames'] as String?
      ..FieldNames = json['FieldNames'] as String?;

Map<String, dynamic> _$FormValidtionCountToJson(FormValidtionCount instance) =>
    <String, dynamic>{
      'DocumentFormValidation': instance.DocumentFormValidation,
      'StatusFormValidation': instance.StatusFormValidation,
      'requiredStatusName': instance.requiredStatusName,
      'DocumentNames': instance.DocumentNames,
      'FieldNames': instance.FieldNames,
    };

CallLog _$CallLogFromJson(Map<String, dynamic> json) => CallLog()
  ..CallDateTime = json['CallDateTime'] == null
      ? null
      : DateTime.parse(json['CallDateTime'] as String)
  ..NextCallDateTime = json['NextCallDateTime'] == null
      ? null
      : DateTime.parse(json['NextCallDateTime'] as String)
  ..CallDescription = json['CallDescription'] as String?
  ..CallStatus = json['CallStatus'] as String?
  ..ReferenceId = json['ReferenceId'] as String?
  ..BusinessId = json['BusinessId'] as String?
  ..StatusName = json['StatusName'] as String?;

Map<String, dynamic> _$CallLogToJson(CallLog instance) => <String, dynamic>{
      'CallDateTime': instance.CallDateTime?.toIso8601String(),
      'NextCallDateTime': instance.NextCallDateTime?.toIso8601String(),
      'CallDescription': instance.CallDescription,
      'CallStatus': instance.CallStatus,
      'ReferenceId': instance.ReferenceId,
      'BusinessId': instance.BusinessId,
      'StatusName': instance.StatusName,
    };

Template _$TemplateFromJson(Map<String, dynamic> json) => Template()
  ..draw = json['draw'] as String
  ..length = json['length'] as int
  ..start = json['start'] as int
  ..Search = json['Search'] as String?
  ..PlId = json['PlId'] as String?
  ..TemplateName = json['TemplateName'] as String?
  ..TemplateType = json['TemplateType'] as int?
  ..TemplateFor = json['TemplateFor'] as int?
  ..ProductLineId = json['ProductLineId'] as String?
  ..CategoryId = json['CategoryId'] as String?
  ..SubCategoryId = json['SubCategoryId'] as String?
  ..RefrenceId = json['RefrenceId'] as String?
  ..TemplateReferenceId = json['TemplateReferenceId'] as String?;

Map<String, dynamic> _$TemplateToJson(Template instance) => <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'TemplateName': instance.TemplateName,
      'TemplateType': instance.TemplateType,
      'TemplateFor': instance.TemplateFor,
      'ProductLineId': instance.ProductLineId,
      'CategoryId': instance.CategoryId,
      'SubCategoryId': instance.SubCategoryId,
      'RefrenceId': instance.RefrenceId,
      'TemplateReferenceId': instance.TemplateReferenceId,
    };

DocumentTemplate _$DocumentTemplateFromJson(Map<String, dynamic> json) =>
    DocumentTemplate()
      ..Id = json['Id'] as String?
      ..IsDelete = json['IsDelete'] as bool?
      ..CreatedBy = json['CreatedBy'] as String?
      ..CreatedDate = json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String)
      ..UpdatedBy = json['UpdatedBy'] as String?
      ..UpdatedDate = json['UpdatedDate'] == null
          ? null
          : DateTime.parse(json['UpdatedDate'] as String)
      ..Template = json['Template'] as String?
      ..TemplateName = json['TemplateName'] as String?
      ..TemplateType = json['TemplateType'] as int?
      ..Token = json['Token'] as String?
      ..Subject = json['Subject'] as String?
      ..From = json['From'] as String?
      ..To = json['To'] as String?
      ..TemplateFor = json['TemplateFor'] as int?
      ..IsDefaultTemplate = json['IsDefaultTemplate'] as bool?
      ..ProductLineId = json['ProductLineId'] as String?
      ..RefrenceId = json['RefrenceId'] as String?
      ..TemplateReferenceId = json['TemplateReferenceId'] as String?
      ..TermsAndConditions = json['TermsAndConditions'] as String?
      ..BranchId = json['BranchId'] as String?
      ..CC = json['CC'] as String?
      ..BCC = json['BCC'] as String?
      ..TenantId = json['TenantId'] as String?
      ..Category = json['Category'] as String?
      ..SubCategory = json['SubCategory'] as String?
      ..IsHeader = json['IsHeader'] as bool?
      ..IsFooter = json['IsFooter'] as bool?
      ..SMSDLTTEID = json['SMSDLTTEID'] as String?
      ..SMSSenderId = json['SMSSenderId'] as String?
      ..IsSystemTemplate = json['IsSystemTemplate'] as bool?
      ..SMSAPITemplateId = json['SMSAPITemplateId'] as String?
      ..EmailAttchmentList = (json['EmailAttchmentList'] as List<dynamic>?)
          ?.map((e) => Document.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$DocumentTemplateToJson(DocumentTemplate instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'Template': instance.Template,
      'TemplateName': instance.TemplateName,
      'TemplateType': instance.TemplateType,
      'Token': instance.Token,
      'Subject': instance.Subject,
      'From': instance.From,
      'To': instance.To,
      'TemplateFor': instance.TemplateFor,
      'IsDefaultTemplate': instance.IsDefaultTemplate,
      'ProductLineId': instance.ProductLineId,
      'RefrenceId': instance.RefrenceId,
      'TemplateReferenceId': instance.TemplateReferenceId,
      'TermsAndConditions': instance.TermsAndConditions,
      'BranchId': instance.BranchId,
      'CC': instance.CC,
      'BCC': instance.BCC,
      'TenantId': instance.TenantId,
      'Category': instance.Category,
      'SubCategory': instance.SubCategory,
      'IsHeader': instance.IsHeader,
      'IsFooter': instance.IsFooter,
      'SMSDLTTEID': instance.SMSDLTTEID,
      'SMSSenderId': instance.SMSSenderId,
      'IsSystemTemplate': instance.IsSystemTemplate,
      'SMSAPITemplateId': instance.SMSAPITemplateId,
      'EmailAttchmentList':
          instance.EmailAttchmentList?.map((e) => e.toJson()).toList(),
    };

TemplateList _$TemplateListFromJson(Map<String, dynamic> json) => TemplateList()
  ..Id = json['Id'] as String?
  ..TemplateName = json['TemplateName'] as String?
  ..TemplateType = json['TemplateType'] as int?
  ..TemplateTypeName = json['TemplateTypeName'] as String?
  ..Subject = json['Subject'] as String?
  ..From = json['From'] as String?
  ..To = json['To'] as String?
  ..Template = json['Template'] as String?
  ..FromName = json['FromName'] as String?
  ..IsDefaultTemplate = json['IsDefaultTemplate'] as bool?
  ..TemplateFor = json['TemplateFor'] as int?
  ..ProductLineId = json['ProductLineId'] as String?
  ..RefrenceId = json['RefrenceId'] as String?
  ..TemplateForName = json['TemplateForName'] as String?
  ..TermsAndConditions = json['TermsAndConditions'] as String?
  ..BranchId = json['BranchId'] as String?
  ..CC = json['CC'] as String?
  ..BCC = json['BCC'] as String?
  ..EmailAttchmentList = (json['EmailAttchmentList'] as List<dynamic>)
      .map((e) => Document.fromJson(e as Map<String, dynamic>))
      .toList()
  ..IsHeader = json['IsHeader'] as bool?
  ..IsFooter = json['IsFooter'] as bool?
  ..IsSystemTemplate = json['IsSystemTemplate'] as bool?
  ..SMSDLTTEID = json['SMSDLTTEID'] as String?
  ..SMSSenderId = json['SMSSenderId'] as String?
  ..Category = json['Category'] as String?
  ..SubCategory = json['SubCategory'] as String?
  ..ProductLineName = json['ProductLineName'] as String?
  ..CategoryName = json['CategoryName'] as String?
  ..SubCategoryName = json['SubCategoryName'] as String?
  ..BranchName = json['BranchName'] as String?
  ..Body = json['Body'] as String?
  ..SMSAPITemplateId = json['SMSAPITemplateId'] as String?;

Map<String, dynamic> _$TemplateListToJson(TemplateList instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'TemplateName': instance.TemplateName,
      'TemplateType': instance.TemplateType,
      'TemplateTypeName': instance.TemplateTypeName,
      'Subject': instance.Subject,
      'From': instance.From,
      'To': instance.To,
      'Template': instance.Template,
      'FromName': instance.FromName,
      'IsDefaultTemplate': instance.IsDefaultTemplate,
      'TemplateFor': instance.TemplateFor,
      'ProductLineId': instance.ProductLineId,
      'RefrenceId': instance.RefrenceId,
      'TemplateForName': instance.TemplateForName,
      'TermsAndConditions': instance.TermsAndConditions,
      'BranchId': instance.BranchId,
      'CC': instance.CC,
      'BCC': instance.BCC,
      'EmailAttchmentList': instance.EmailAttchmentList,
      'IsHeader': instance.IsHeader,
      'IsFooter': instance.IsFooter,
      'IsSystemTemplate': instance.IsSystemTemplate,
      'SMSDLTTEID': instance.SMSDLTTEID,
      'SMSSenderId': instance.SMSSenderId,
      'Category': instance.Category,
      'SubCategory': instance.SubCategory,
      'ProductLineName': instance.ProductLineName,
      'CategoryName': instance.CategoryName,
      'SubCategoryName': instance.SubCategoryName,
      'BranchName': instance.BranchName,
      'Body': instance.Body,
      'SMSAPITemplateId': instance.SMSAPITemplateId,
    };

OrderPDF _$OrderPDFFromJson(Map<String, dynamic> json) => OrderPDF()
  ..TemplateID = json['TemplateID'] as String?
  ..OrderID = json['OrderID'] as String?
  ..OrderType = json['OrderType'] as String?
  ..TemplateData = json['TemplateData'] as String?
  ..PaymentId = json['PaymentId'] as String?
  ..DocumentId = json['DocumentId'] as String?
  ..Termsandconditiondata = json['Termsandconditiondata'] as String?
  ..TermsAndConditions = json['TermsAndConditions'] as String?
  ..ProcessDocuments = json['ProcessDocuments'] as bool?
  ..CommonDispatchData = json['CommonDispatchData'] as String?
  ..Prefix = json['Prefix'] as String?
  ..IsHtmlPreview = json['IsHtmlPreview'] as bool?
  ..tenantId = json['tenantId'] as String?
  ..IsProformaInvoice = json['IsProformaInvoice'] as bool?
  ..ObjectURL = json['ObjectURL'] as String?
  ..Email = json['Email'] as String?
  ..ContactNo = json['ContactNo'] as String?
  ..Subject = json['Subject'] as String?
  ..ForApproval = json['ForApproval'] as bool?
  ..IsSendWhatsAPP = json['IsSendWhatsAPP'] as bool?;

Map<String, dynamic> _$OrderPDFToJson(OrderPDF instance) => <String, dynamic>{
      'TemplateID': instance.TemplateID,
      'OrderID': instance.OrderID,
      'OrderType': instance.OrderType,
      'TemplateData': instance.TemplateData,
      'PaymentId': instance.PaymentId,
      'DocumentId': instance.DocumentId,
      'Termsandconditiondata': instance.Termsandconditiondata,
      'TermsAndConditions': instance.TermsAndConditions,
      'ProcessDocuments': instance.ProcessDocuments,
      'CommonDispatchData': instance.CommonDispatchData,
      'Prefix': instance.Prefix,
      'IsHtmlPreview': instance.IsHtmlPreview,
      'tenantId': instance.tenantId,
      'IsProformaInvoice': instance.IsProformaInvoice,
      'ObjectURL': instance.ObjectURL,
      'Email': instance.Email,
      'ContactNo': instance.ContactNo,
      'Subject': instance.Subject,
      'ForApproval': instance.ForApproval,
      'IsSendWhatsAPP': instance.IsSendWhatsAPP,
    };

JSFile _$JSFileFromJson(Map<String, dynamic> json) => JSFile()
  ..DocumentByteData = json['DocumentByteData'] as String?
  ..lastModified = (json['lastModified'] as num?)?.toDouble()
  ..lastModifiedDate = json['lastModifiedDate'] == null
      ? null
      : DateTime.parse(json['lastModifiedDate'] as String)
  ..name = json['name'] as String?
  ..type = json['type'] as String?
  ..DataBuffer = json['DataBuffer'] as String?
  ..CreatedDateDatestring = json['CreatedDateDatestring'] as String?
  ..blobData = json['blobData'] as String?
  ..size = (json['size'] as num?)?.toDouble();

Map<String, dynamic> _$JSFileToJson(JSFile instance) => <String, dynamic>{
      'DocumentByteData': instance.DocumentByteData,
      'lastModified': instance.lastModified,
      'lastModifiedDate': instance.lastModifiedDate?.toIso8601String(),
      'name': instance.name,
      'type': instance.type,
      'DataBuffer': instance.DataBuffer,
      'CreatedDateDatestring': instance.CreatedDateDatestring,
      'blobData': instance.blobData,
      'size': instance.size,
    };

CallStatusModel _$CallStatusModelFromJson(Map<String, dynamic> json) =>
    CallStatusModel()
      ..LeadStatusId = json['LeadStatusId'] as String?
      ..Name = json['Name'] as String?
      ..Order = json['Order'] as int?;

Map<String, dynamic> _$CallStatusModelToJson(CallStatusModel instance) =>
    <String, dynamic>{
      'LeadStatusId': instance.LeadStatusId,
      'Name': instance.Name,
      'Order': instance.Order,
    };

Email _$EmailFromJson(Map<String, dynamic> json) => Email()
  ..To = json['To'] as String
  ..BCC = json['BCC'] as String
  ..CC = json['CC'] as String
  ..ReplyTo = json['ReplyTo'] as String
  ..ToList = (json['ToList'] as List<dynamic>).map((e) => e as String).toList()
  ..BCCList =
      (json['BCCList'] as List<dynamic>).map((e) => e as String).toList()
  ..CCList = (json['CCList'] as List<dynamic>).map((e) => e as String).toList()
  ..ReplyToList =
      (json['ReplyToList'] as List<dynamic>).map((e) => e as String).toList()
  ..From = json['From'] as String
  ..FromId = json['FromId'] as String
  ..Subject = json['Subject'] as String
  ..Body = json['Body'] as String
  ..AttachmentFullPath = (json['AttachmentFullPath'] as List<dynamic>)
      .map((e) => e as String)
      .toList()
  ..UserName = json['UserName'] as String
  ..Password = json['Password'] as String
  ..Port = json['Port'] as int
  ..EnableSsl = json['EnableSsl'] as bool
  ..AttachmentFileNames = (json['AttachmentFileNames'] as List<dynamic>)
      .map((e) => DocLibrarayAttachment.fromJson(e as Map<String, dynamic>))
      .toList()
  ..AttachmentIds =
      (json['AttachmentIds'] as List<dynamic>).map((e) => e as String).toList()
  ..EmailTemplate = json['EmailTemplate'] as String
  ..ReferenceId = json['ReferenceId'] as String
  ..UserId = json['UserId'] as String
  ..FromName = json['FromName'] as String
  ..DocumentTemplateId = json['DocumentTemplateId'] as String?
  ..EmailTemplateId = json['EmailTemplateId'] as String?
  ..PageType = json['PageType'] as String
  ..DocumentName = json['DocumentName'] as String
  ..DocumentByteData = json['DocumentByteData'] as String
  ..DataBuffer = json['DataBuffer'] as String
  ..VendorEmails = (json['VendorEmails'] as List<dynamic>)
      .map((e) => Dropdown.fromJson(e as Map<String, dynamic>))
      .toList()
  ..EmployeeEmails =
      (json['EmployeeEmails'] as List<dynamic>).map((e) => e as String).toList()
  ..UserRole = json['UserRole'] as String?;

Map<String, dynamic> _$EmailToJson(Email instance) => <String, dynamic>{
      'To': instance.To,
      'BCC': instance.BCC,
      'CC': instance.CC,
      'ReplyTo': instance.ReplyTo,
      'ToList': instance.ToList,
      'BCCList': instance.BCCList,
      'CCList': instance.CCList,
      'ReplyToList': instance.ReplyToList,
      'From': instance.From,
      'FromId': instance.FromId,
      'Subject': instance.Subject,
      'Body': instance.Body,
      'AttachmentFullPath': instance.AttachmentFullPath,
      'UserName': instance.UserName,
      'Password': instance.Password,
      'Port': instance.Port,
      'EnableSsl': instance.EnableSsl,
      'AttachmentFileNames': instance.AttachmentFileNames,
      'AttachmentIds': instance.AttachmentIds,
      'EmailTemplate': instance.EmailTemplate,
      'ReferenceId': instance.ReferenceId,
      'UserId': instance.UserId,
      'FromName': instance.FromName,
      'DocumentTemplateId': instance.DocumentTemplateId,
      'EmailTemplateId': instance.EmailTemplateId,
      'PageType': instance.PageType,
      'DocumentName': instance.DocumentName,
      'DocumentByteData': instance.DocumentByteData,
      'DataBuffer': instance.DataBuffer,
      'VendorEmails': instance.VendorEmails,
      'EmployeeEmails': instance.EmployeeEmails,
      'UserRole': instance.UserRole,
    };

DocLibrarayAttachment _$DocLibrarayAttachmentFromJson(
        Map<String, dynamic> json) =>
    DocLibrarayAttachment()
      ..UniqueFileName = json['UniqueFileName'] as String
      ..FileExtension = json['FileExtension'] as String
      ..DocumentName = json['DocumentName'] as String;

Map<String, dynamic> _$DocLibrarayAttachmentToJson(
        DocLibrarayAttachment instance) =>
    <String, dynamic>{
      'UniqueFileName': instance.UniqueFileName,
      'FileExtension': instance.FileExtension,
      'DocumentName': instance.DocumentName,
    };

DashboardCounter _$DashboardCounterFromJson(Map<String, dynamic> json) =>
    DashboardCounter()
      ..Label = json['Label'] as String
      ..Value = json['Value'] as String
      ..Description = json['Description'] as String
      ..Color = json['Color'] as String;

Map<String, dynamic> _$DashboardCounterToJson(DashboardCounter instance) =>
    <String, dynamic>{
      'Label': instance.Label,
      'Value': instance.Value,
      'Description': instance.Description,
      'Color': instance.Color,
    };

BIDashboardReport _$BIDashboardReportFromJson(Map<String, dynamic> json) =>
    BIDashboardReport()
      ..DataReportId = json['DataReportId'] as int?
      ..DataReportName = json['DataReportName'] as String?
      ..RoleName = json['RoleName'] as String?
      ..IsDefault = json['IsDefault'] as bool?
      ..ReportName = json['ReportName'] as String?;

Map<String, dynamic> _$BIDashboardReportToJson(BIDashboardReport instance) =>
    <String, dynamic>{
      'DataReportId': instance.DataReportId,
      'DataReportName': instance.DataReportName,
      'RoleName': instance.RoleName,
      'IsDefault': instance.IsDefault,
      'ReportName': instance.ReportName,
    };

ReqParam _$ReqParamFromJson(Map<String, dynamic> json) => ReqParam()
  ..Action = json['Action'] as String?
  ..ReportId = json['ReportId'] as int?
  ..UniqueName = json['UniqueName'] as String?
  ..ReportRefId = json['ReportRefId'] as String?
  ..Filters = (json['Filters'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as String?),
  )
  ..BranchId = json['BranchId'] as String?
  ..TenantId = json['TenantId'] as String?
  ..UserId = json['UserId'] as String?
  ..DataProjectName = json['DataProjectName'] as String?
  ..Owner = json['Owner'] as String?
  ..CurrencyFormat = json['CurrencyFormat'] as String?
  ..TabId = json['TabId'] as int?
  ..IsMobileApp = json['IsMobileApp'] as bool?;

Map<String, dynamic> _$ReqParamToJson(ReqParam instance) => <String, dynamic>{
      'Action': instance.Action,
      'ReportId': instance.ReportId,
      'UniqueName': instance.UniqueName,
      'ReportRefId': instance.ReportRefId,
      'Filters': instance.Filters,
      'BranchId': instance.BranchId,
      'TenantId': instance.TenantId,
      'UserId': instance.UserId,
      'DataProjectName': instance.DataProjectName,
      'Owner': instance.Owner,
      'CurrencyFormat': instance.CurrencyFormat,
      'TabId': instance.TabId,
      'IsMobileApp': instance.IsMobileApp,
    };

ComponentsRequest _$ComponentsRequestFromJson(Map<String, dynamic> json) =>
    ComponentsRequest()
      ..Id = json['Id'] as int?
      ..Name = json['Name'] as String?
      ..ToolType = json['ToolType'] as String?
      ..ColumnSize = json['ColumnSize'] as int?
      ..Results = json['Results']
      ..DataResults = json['DataResults']
      ..Position = json['Position'] as int?;

Map<String, dynamic> _$ComponentsRequestToJson(ComponentsRequest instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'Name': instance.Name,
      'ToolType': instance.ToolType,
      'ColumnSize': instance.ColumnSize,
      'Results': instance.Results,
      'DataResults': instance.DataResults,
      'Position': instance.Position,
    };

CounterModel _$CounterModelFromJson(Map<String, dynamic> json) => CounterModel()
  ..value = json['value'] as String?
  ..label = json['label'] as String?
  ..icon = json['icon'] as String?
  ..bgcolor = json['bgcolor'] as String?
  ..showinfo = json['showinfo'] as bool?
  ..info = json['info'] as String?
  ..StringFormat = json['StringFormat'] as String?
  ..ShowIcon = json['ShowIcon'] as bool?
  ..ShowSubReport = json['ShowSubReport'] as bool?
  ..ColumnName = json['ColumnName'] as String?;

Map<String, dynamic> _$CounterModelToJson(CounterModel instance) =>
    <String, dynamic>{
      'value': instance.value,
      'label': instance.label,
      'icon': instance.icon,
      'bgcolor': instance.bgcolor,
      'showinfo': instance.showinfo,
      'info': instance.info,
      'StringFormat': instance.StringFormat,
      'ShowIcon': instance.ShowIcon,
      'ShowSubReport': instance.ShowSubReport,
      'ColumnName': instance.ColumnName,
    };
