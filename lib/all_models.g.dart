// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'all_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TimeSheet _$TimeSheetFromJson(Map<String, dynamic> json) => TimeSheet()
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
  ..UserId = json['UserId'] as String?
  ..CheckIn =
      json['CheckIn'] == null ? null : DateTime.parse(json['CheckIn'] as String)
  ..CheckOut = json['CheckOut'] == null
      ? null
      : DateTime.parse(json['CheckOut'] as String)
  ..CheckInLocation = json['CheckInLocation'] as String?
  ..CheckOutLocation = json['CheckOutLocation'] as String?
  ..OverTimeStatus = json['OverTimeStatus'] as String?
  ..OverTimeComments = json['OverTimeComments'] as String?
  ..EmployeeId = json['EmployeeId'] as String?
  ..Date = json['Date'] == null ? null : DateTime.parse(json['Date'] as String)
  ..DateString = json['DateString'] as String?
  ..CheckinLatitude = (json['CheckinLatitude'] as num?)?.toDouble()
  ..CheckinLongitude = (json['CheckinLongitude'] as num?)?.toDouble()
  ..CheckoutLatitude = (json['CheckoutLatitude'] as num?)?.toDouble()
  ..CheckoutLongitude = (json['CheckoutLongitude'] as num?)?.toDouble()
  ..Comments = json['Comments'] as String?
  ..UserActivityLog = json['UserActivityLog'] == null
      ? null
      : userActivityLog
          .fromJson(json['UserActivityLog'] as Map<String, dynamic>)
  ..UserActivityLogListing = (json['UserActivityLogListing'] as List<dynamic>?)
      ?.map((e) => UserActivityLogViewModel.fromJson(e as Map<String, dynamic>))
      .toList()
  ..ShiftId = json['ShiftId'] as String?
  ..BiometricId = json['BiometricId'] as String?
  ..AttendanceDate = json['AttendanceDate'] == null
      ? null
      : DateTime.parse(json['AttendanceDate'] as String);

Map<String, dynamic> _$TimeSheetToJson(TimeSheet instance) => <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'UserId': instance.UserId,
      'CheckIn': instance.CheckIn?.toIso8601String(),
      'CheckOut': instance.CheckOut?.toIso8601String(),
      'CheckInLocation': instance.CheckInLocation,
      'CheckOutLocation': instance.CheckOutLocation,
      'OverTimeStatus': instance.OverTimeStatus,
      'OverTimeComments': instance.OverTimeComments,
      'EmployeeId': instance.EmployeeId,
      'Date': instance.Date?.toIso8601String(),
      'DateString': instance.DateString,
      'CheckinLatitude': instance.CheckinLatitude,
      'CheckinLongitude': instance.CheckinLongitude,
      'CheckoutLatitude': instance.CheckoutLatitude,
      'CheckoutLongitude': instance.CheckoutLongitude,
      'Comments': instance.Comments,
      'UserActivityLog': instance.UserActivityLog?.toJson(),
      'UserActivityLogListing':
          instance.UserActivityLogListing?.map((e) => e.toJson()).toList(),
      'ShiftId': instance.ShiftId,
      'BiometricId': instance.BiometricId,
      'AttendanceDate': instance.AttendanceDate?.toIso8601String(),
    };

UserActivityLogViewModel _$UserActivityLogViewModelFromJson(
        Map<String, dynamic> json) =>
    UserActivityLogViewModel()
      ..CheckInDate = json['CheckInDate'] as String?
      ..CheckOutDate = json['CheckOutDate'] as String?
      ..CheckInLocation = json['CheckInLocation'] as String?
      ..CheckOutLocation = json['CheckOutLocation'] as String?
      ..OrderNo = json['OrderNo'] as String?
      ..TaskCategory = json['TaskCategory'] as String?
      ..Comments = json['Comments'] as String?;

Map<String, dynamic> _$UserActivityLogViewModelToJson(
        UserActivityLogViewModel instance) =>
    <String, dynamic>{
      'CheckInDate': instance.CheckInDate,
      'CheckOutDate': instance.CheckOutDate,
      'CheckInLocation': instance.CheckInLocation,
      'CheckOutLocation': instance.CheckOutLocation,
      'OrderNo': instance.OrderNo,
      'TaskCategory': instance.TaskCategory,
      'Comments': instance.Comments,
    };

TimeSheetData _$TimeSheetDataFromJson(Map<String, dynamic> json) =>
    TimeSheetData()
      ..TimeSheetId = json['TimeSheetId'] as String?
      ..CheckedLocation = json['CheckedLocation'] as String?
      ..Type = json['Type'] as int?
      ..Latitude = (json['Latitude'] as num?)?.toDouble()
      ..Longitude = (json['Longitude'] as num?)?.toDouble()
      ..ShiftId = json['ShiftId'] as String?
      ..CheckInRemarks = json['CheckInRemarks'] as String?
      ..CheckOutRemarks = json['CheckOutRemarks'] as String?;

Map<String, dynamic> _$TimeSheetDataToJson(TimeSheetData instance) =>
    <String, dynamic>{
      'TimeSheetId': instance.TimeSheetId,
      'CheckedLocation': instance.CheckedLocation,
      'Type': instance.Type,
      'Latitude': instance.Latitude,
      'Longitude': instance.Longitude,
      'ShiftId': instance.ShiftId,
      'CheckInRemarks': instance.CheckInRemarks,
      'CheckOutRemarks': instance.CheckOutRemarks,
    };

userActivityLog _$userActivityLogFromJson(Map<String, dynamic> json) =>
    userActivityLog()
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
      ..UserId = json['UserId'] as String?
      ..CheckInDate = json['CheckInDate'] == null
          ? null
          : DateTime.parse(json['CheckInDate'] as String)
      ..CheckOutDate = json['CheckOutDate'] == null
          ? null
          : DateTime.parse(json['CheckOutDate'] as String)
      ..CheckInLocation = json['CheckInLocation'] as String?
      ..CheckinLatitude = (json['CheckinLatitude'] as num?)?.toDouble()
      ..CheckinLongitude = (json['CheckinLongitude'] as num?)?.toDouble()
      ..CheckOutLocation = json['CheckOutLocation'] as String?
      ..CheckoutLatitude = (json['CheckoutLatitude'] as num?)?.toDouble()
      ..CheckoutLongitude = (json['CheckoutLongitude'] as num?)?.toDouble()
      ..ReferenceId = json['ReferenceId'] as String?
      ..TaskCategoryId = json['TaskCategoryId'] as String?
      ..Comments = json['Comments'] as String?
      ..Type = json['Type'] as int?;

Map<String, dynamic> _$userActivityLogToJson(userActivityLog instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'UserId': instance.UserId,
      'CheckInDate': instance.CheckInDate?.toIso8601String(),
      'CheckOutDate': instance.CheckOutDate?.toIso8601String(),
      'CheckInLocation': instance.CheckInLocation,
      'CheckinLatitude': instance.CheckinLatitude,
      'CheckinLongitude': instance.CheckinLongitude,
      'CheckOutLocation': instance.CheckOutLocation,
      'CheckoutLatitude': instance.CheckoutLatitude,
      'CheckoutLongitude': instance.CheckoutLongitude,
      'ReferenceId': instance.ReferenceId,
      'TaskCategoryId': instance.TaskCategoryId,
      'Comments': instance.Comments,
      'Type': instance.Type,
    };

TaskStatusDropDownModel _$TaskStatusDropDownModelFromJson(
        Map<String, dynamic> json) =>
    TaskStatusDropDownModel()
      ..TaskStatusId = json['TaskStatusId'] as String?
      ..Name = json['Name'] as String?
      ..Order = json['Order'] as int?
      ..ParentName = json['ParentName'] as String?
      ..Id = json['Id'] as String?;

Map<String, dynamic> _$TaskStatusDropDownModelToJson(
        TaskStatusDropDownModel instance) =>
    <String, dynamic>{
      'TaskStatusId': instance.TaskStatusId,
      'Name': instance.Name,
      'Order': instance.Order,
      'ParentName': instance.ParentName,
      'Id': instance.Id,
    };

OrderNoList _$OrderNoListFromJson(Map<String, dynamic> json) => OrderNoList()
  ..Id = json['Id'] as String?
  ..OrderNo = json['OrderNo'] as String?
  ..Name = json['Name'] as String?
  ..EntityName = json['EntityName'] as String?
  ..SearchCompanyName = json['SearchCompanyName'] as String?
  ..ProductLineId = json['ProductLineId'] as String?
  ..CategoryId = json['CategoryId'] as String?
  ..SubCategoryId = json['SubCategoryId'] as String?
  ..TotalAmount = (json['TotalAmount'] as num?)?.toDouble()
  ..DueAmount = (json['DueAmount'] as num?)?.toDouble()
  ..SubTotal = (json['SubTotal'] as num?)?.toDouble()
  ..OrderDate = json['OrderDate'] == null
      ? null
      : DateTime.parse(json['OrderDate'] as String)
  ..CustomerName = json['CustomerName'] == null
      ? null
      : DateTime.parse(json['CustomerName'] as String)
  ..FullAddress = json['FullAddress'] as String?
  ..OrderNoOnly = json['OrderNoOnly'] as String?;

Map<String, dynamic> _$OrderNoListToJson(OrderNoList instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'OrderNo': instance.OrderNo,
      'Name': instance.Name,
      'EntityName': instance.EntityName,
      'SearchCompanyName': instance.SearchCompanyName,
      'ProductLineId': instance.ProductLineId,
      'CategoryId': instance.CategoryId,
      'SubCategoryId': instance.SubCategoryId,
      'TotalAmount': instance.TotalAmount,
      'DueAmount': instance.DueAmount,
      'SubTotal': instance.SubTotal,
      'OrderDate': instance.OrderDate?.toIso8601String(),
      'CustomerName': instance.CustomerName?.toIso8601String(),
      'FullAddress': instance.FullAddress,
      'OrderNoOnly': instance.OrderNoOnly,
    };

SupportTicketSearch _$SupportTicketSearchFromJson(Map<String, dynamic> json) =>
    SupportTicketSearch()
      ..draw = json['draw'] as String
      ..length = json['length'] as int
      ..start = json['start'] as int
      ..Search = json['Search'] as String?
      ..PlId = json['PlId'] as String?
      ..CompanyName = json['CompanyName'] as String?
      ..ClientId = json['ClientId'] as String?
      ..OrderNo = json['OrderNo'] as String?
      ..Category = json['Category'] as String?
      ..Status = json['Status'] as String?
      ..FromDate = json['FromDate'] == null
          ? null
          : DateTime.parse(json['FromDate'] as String)
      ..ToDate = json['ToDate'] == null
          ? null
          : DateTime.parse(json['ToDate'] as String)
      ..BranchId = json['BranchId'] as String?
      ..ProcessStatus = json['ProcessStatus'] as String?
      ..ProductCategory = json['ProductCategory'] as String?
      ..ContactNo = json['ContactNo'] as String?
      ..AssignTo = json['AssignTo'] as String?
      ..Priority = json['Priority'] as String?
      ..Days = json['Days'] as int?
      ..RegisterBy = json['RegisterBy'] as String?
      ..AdditionalField = (json['AdditionalField'] as List<dynamic>?)
          ?.map((e) =>
              ViewAdditinalFieldDetails.fromJson(e as Map<String, dynamic>))
          .toList()
      ..IsFromMobileAPP = json['IsFromMobileAPP'] as bool?
      ..CommonSearch = json['CommonSearch'] as String?
      ..ComplaintNo = json['ComplaintNo'] as String?
      ..OrderId = json['OrderId'] as String?
      ..OrderType = json['OrderType'] as String?
      ..IsCustomer = json['IsCustomer'] as bool?
      ..customerTenantId = json['customerTenantId'] as String?
      ..ExternalUserCreatedBy = json['ExternalUserCreatedBy'] as String?
      ..RequestedBy = json['RequestedBy'] as String?
      ..Description = json['Description'] as String?
      ..RealProductCategory = json['RealProductCategory'] as String?
      ..ServiceDate = json['ServiceDate'] == null
          ? null
          : DateTime.parse(json['ServiceDate'] as String);

Map<String, dynamic> _$SupportTicketSearchToJson(
        SupportTicketSearch instance) =>
    <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'CompanyName': instance.CompanyName,
      'ClientId': instance.ClientId,
      'OrderNo': instance.OrderNo,
      'Category': instance.Category,
      'Status': instance.Status,
      'FromDate': instance.FromDate?.toIso8601String(),
      'ToDate': instance.ToDate?.toIso8601String(),
      'BranchId': instance.BranchId,
      'ProcessStatus': instance.ProcessStatus,
      'ProductCategory': instance.ProductCategory,
      'ContactNo': instance.ContactNo,
      'AssignTo': instance.AssignTo,
      'Priority': instance.Priority,
      'Days': instance.Days,
      'RegisterBy': instance.RegisterBy,
      'AdditionalField': instance.AdditionalField,
      'IsFromMobileAPP': instance.IsFromMobileAPP,
      'CommonSearch': instance.CommonSearch,
      'ComplaintNo': instance.ComplaintNo,
      'OrderId': instance.OrderId,
      'OrderType': instance.OrderType,
      'IsCustomer': instance.IsCustomer,
      'customerTenantId': instance.customerTenantId,
      'ExternalUserCreatedBy': instance.ExternalUserCreatedBy,
      'RequestedBy': instance.RequestedBy,
      'Description': instance.Description,
      'RealProductCategory': instance.RealProductCategory,
      'ServiceDate': instance.ServiceDate?.toIso8601String(),
    };

SupportTicketList _$SupportTicketListFromJson(Map<String, dynamic> json) =>
    SupportTicketList()
      ..RowCount = json['RowCount'] as int?
      ..Id = json['Id'] as String?
      ..complaintNo = json['complaintNo'] as String?
      ..TicketNo = json['TicketNo'] as int?
      ..OrderPrefix = json['OrderPrefix'] as String?
      ..OrderNo = json['OrderNo'] as int?
      ..CompanyName = json['CompanyName'] as String?
      ..CompanyId = json['CompanyId'] as String?
      ..AssignTo = json['AssignTo'] as String?
      ..ContactName = json['ContactName'] as String?
      ..ContactNo = json['ContactNo'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..CategoryId = json['CategoryId'] as String?
      ..SubCategoryId = json['SubCategoryId'] as String?
      ..OrderId = json['OrderId'] as String?
      ..PriorityId = json['PriorityId'] as String?
      ..Priority = json['Priority'] as String?
      ..Process = json['Process'] as String?
      ..Address = json['Address'] as String?
      ..Zipcode = json['Zipcode'] as String?
      ..CreatedDate = json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String)
      ..AssignOn = json['AssignOn'] == null
          ? null
          : DateTime.parse(json['AssignOn'] as String)
      ..ColorCode = json['ColorCode'] as String?
      ..DaysBetween = json['DaysBetween'] as int?
      ..TicketCategoryName = json['TicketCategoryName'] as String?
      ..TicketStatusName = json['TicketStatusName'] as String?
      ..SearchCompanyName = json['SearchCompanyName'] as String?
      ..TicketPrefix = json['TicketPrefix'] as String?
      ..CreatedUser = json['CreatedUser'] as String?
      ..AssignUser = json['AssignUser'] as String?
      ..SDate = json['SDate'] as String?
      ..TicketPrefixNo = json['TicketPrefixNo'] as String?
      ..OrderPrefixNo = json['OrderPrefixNo'] as String?
      ..TicketDate = json['TicketDate'] as String?
      ..CreatedBy = json['CreatedBy'] as String?
      ..EntityId = json['EntityId'] as String?
      ..ProductVariant = json['ProductVariant'] as String?
      ..Description = json['Description'] as String?
      ..FullAddress = json['FullAddress'] as String?
      ..StateName = json['StateName'] as String?
      ..CityName = json['CityName'] as String?
      ..CountryName = json['CountryName'] as String?
      ..DistrictName = json['DistrictName'] as String?
      ..Status = json['Status'] as String?
      ..ProductLineName = json['ProductLineName'] as String?
      ..ProductCategoryName = json['ProductCategoryName'] as String?
      ..ProductSubCategoryName = json['ProductSubCategoryName'] as String?
      ..RequestedBy = json['RequestedBy'] as String?
      ..CloseDate = json['CloseDate'] == null
          ? null
          : DateTime.parse(json['CloseDate'] as String)
      ..ServiceDate = json['ServiceDate'] == null
          ? null
          : DateTime.parse(json['ServiceDate'] as String)
      ..NotesCount = json['NotesCount'] as int?
      ..IsExternalTicket = json['IsExternalTicket'] as bool?
      ..IsApprovalPending = json['IsApprovalPending'] as int?;

Map<String, dynamic> _$SupportTicketListToJson(SupportTicketList instance) =>
    <String, dynamic>{
      'RowCount': instance.RowCount,
      'Id': instance.Id,
      'complaintNo': instance.complaintNo,
      'TicketNo': instance.TicketNo,
      'OrderPrefix': instance.OrderPrefix,
      'OrderNo': instance.OrderNo,
      'CompanyName': instance.CompanyName,
      'CompanyId': instance.CompanyId,
      'AssignTo': instance.AssignTo,
      'ContactName': instance.ContactName,
      'ContactNo': instance.ContactNo,
      'ProductLineId': instance.ProductLineId,
      'CategoryId': instance.CategoryId,
      'SubCategoryId': instance.SubCategoryId,
      'OrderId': instance.OrderId,
      'PriorityId': instance.PriorityId,
      'Priority': instance.Priority,
      'Process': instance.Process,
      'Address': instance.Address,
      'Zipcode': instance.Zipcode,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'AssignOn': instance.AssignOn?.toIso8601String(),
      'ColorCode': instance.ColorCode,
      'DaysBetween': instance.DaysBetween,
      'TicketCategoryName': instance.TicketCategoryName,
      'TicketStatusName': instance.TicketStatusName,
      'SearchCompanyName': instance.SearchCompanyName,
      'TicketPrefix': instance.TicketPrefix,
      'CreatedUser': instance.CreatedUser,
      'AssignUser': instance.AssignUser,
      'SDate': instance.SDate,
      'TicketPrefixNo': instance.TicketPrefixNo,
      'OrderPrefixNo': instance.OrderPrefixNo,
      'TicketDate': instance.TicketDate,
      'CreatedBy': instance.CreatedBy,
      'EntityId': instance.EntityId,
      'ProductVariant': instance.ProductVariant,
      'Description': instance.Description,
      'FullAddress': instance.FullAddress,
      'StateName': instance.StateName,
      'CityName': instance.CityName,
      'CountryName': instance.CountryName,
      'DistrictName': instance.DistrictName,
      'Status': instance.Status,
      'ProductLineName': instance.ProductLineName,
      'ProductCategoryName': instance.ProductCategoryName,
      'ProductSubCategoryName': instance.ProductSubCategoryName,
      'RequestedBy': instance.RequestedBy,
      'CloseDate': instance.CloseDate?.toIso8601String(),
      'ServiceDate': instance.ServiceDate?.toIso8601String(),
      'NotesCount': instance.NotesCount,
      'IsExternalTicket': instance.IsExternalTicket,
      'IsApprovalPending': instance.IsApprovalPending,
    };

SupportTicketModel _$SupportTicketModelFromJson(Map<String, dynamic> json) =>
    SupportTicketModel()
      ..Id = json['Id'] as String?
      ..TicketNo = json['TicketNo'] as int?
      ..TicketPrefix = json['TicketPrefix'] as String?
      ..BranchId = json['BranchId'] as String?
      ..OrderId = json['OrderId'] as String?
      ..CompanyId = json['CompanyId'] as String?
      ..ContactNo = json['ContactNo'] as String?
      ..Country = json['Country'] as String?
      ..State = json['State'] as String?
      ..City = json['City'] as String?
      ..ComplaintSubCategory = json['ComplaintSubCategory'] as String?
      ..District = json['District'] as String?
      ..Taluka = json['Taluka'] as String?
      ..Address1 = json['Address1'] as String?
      ..Address2 = json['Address2'] as String?
      ..Zipcode = json['Zipcode'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..Status = json['Status'] as String?
      ..Category = json['Category'] as String?
      ..BusinessId = json['BusinessId'] as String?
      ..Description = json['Description'] as String?
      ..OrderNo = json['OrderNo'] as String?
      ..ProductCategory = json['ProductCategory'] as String?
      ..SubProductCategory = json['SubProductCategory'] as String?
      ..AssignTo = json['AssignTo'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..SerialNo = json['SerialNo'] as String?
      ..Priority = json['Priority'] as String?
      ..ErrorMessageId = json['ErrorMessageId'] as String?
      ..OrderPrefix = json['OrderPrefix'] as String?
      ..ComplaintCustomerName = json['ComplaintCustomerName'] as String?
      ..ComplaintContactNo = json['ComplaintContactNo'] as String?
      ..ComplaintZipcode = json['ComplaintZipcode'] as String?
      ..ComplaintState = json['ComplaintState'] as String?
      ..ComplaintCity = json['ComplaintCity'] as String?
      ..ComplaintAddress1 = json['ComplaintAddress1'] as String?
      ..ComplaintAddress2 = json['ComplaintAddress2'] as String?
      ..ProductLine = json['ProductLine'] as String?
      ..ProductVariant = json['ProductVariant'] as String?
      ..ErrorMessage = json['ErrorMessage'] as String?
      ..TicketPrefixNo = json['TicketPrefixNo'] as String?
      ..OrderPrefixNo = json['OrderPrefixNo'] as String?
      ..BusinessName = json['BusinessName'] as String?
      ..CustomerCode = json['CustomerCode'] as String?
      ..ContactName = json['ContactName'] as String?
      ..ContactNumber = json['ContactNumber'] as String?
      ..EmailId = json['EmailId'] as String?
      ..PANNo = json['PANNo'] as String?
      ..GSTNumber = json['GSTNumber'] as String?
      ..ProductSubCategory = json['ProductSubCategory'] as String?
      ..CompanyName = json['CompanyName'] as String?
      ..CityName = json['CityName'] as String?
      ..SearchCompanyName = json['SearchCompanyName'] as String?
      ..SearchOrderNo = json['SearchOrderNo'] as String?
      ..RequestedBy = json['RequestedBy'] as String?
      ..ProductName = json['ProductName'] as String?
      ..ServiceDate = json['ServiceDate'] == null
          ? null
          : DateTime.parse(json['ServiceDate'] as String)
      ..IsApprovalPending = json['IsApprovalPending'] as int?
      ..TerritoryId = json['TerritoryId'] as String?
      ..DealerId = json['DealerId'] as String?
      ..OrderType = json['OrderType'] as String?
      ..IsStore = json['IsStore'] as bool?
      ..ComplaintCategoryList =
          (json['ComplaintCategoryList'] as List<dynamic>?)
              ?.map((e) =>
                  ComplaintCategoryListVM.fromJson(e as Map<String, dynamic>))
              .toList()
      ..AssignToList = (json['AssignToList'] as List<dynamic>?)
          ?.map((e) => assignToList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..LastApprovalDetails = json['LastApprovalDetails'] == null
          ? null
          : LastApprovalDetailsModel.fromJson(
              json['LastApprovalDetails'] as Map<String, dynamic>)
      ..CloseDate = json['CloseDate'] == null
          ? null
          : DateTime.parse(json['CloseDate'] as String)
      ..EmailAddress = json['EmailAddress'] as String?;

Map<String, dynamic> _$SupportTicketModelToJson(SupportTicketModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'TicketNo': instance.TicketNo,
      'TicketPrefix': instance.TicketPrefix,
      'BranchId': instance.BranchId,
      'OrderId': instance.OrderId,
      'CompanyId': instance.CompanyId,
      'ContactNo': instance.ContactNo,
      'Country': instance.Country,
      'State': instance.State,
      'City': instance.City,
      'ComplaintSubCategory': instance.ComplaintSubCategory,
      'District': instance.District,
      'Taluka': instance.Taluka,
      'Address1': instance.Address1,
      'Address2': instance.Address2,
      'Zipcode': instance.Zipcode,
      'ProductLineId': instance.ProductLineId,
      'Status': instance.Status,
      'Category': instance.Category,
      'BusinessId': instance.BusinessId,
      'Description': instance.Description,
      'OrderNo': instance.OrderNo,
      'ProductCategory': instance.ProductCategory,
      'SubProductCategory': instance.SubProductCategory,
      'AssignTo': instance.AssignTo,
      'ProductVariantId': instance.ProductVariantId,
      'SerialNo': instance.SerialNo,
      'Priority': instance.Priority,
      'ErrorMessageId': instance.ErrorMessageId,
      'OrderPrefix': instance.OrderPrefix,
      'ComplaintCustomerName': instance.ComplaintCustomerName,
      'ComplaintContactNo': instance.ComplaintContactNo,
      'ComplaintZipcode': instance.ComplaintZipcode,
      'ComplaintState': instance.ComplaintState,
      'ComplaintCity': instance.ComplaintCity,
      'ComplaintAddress1': instance.ComplaintAddress1,
      'ComplaintAddress2': instance.ComplaintAddress2,
      'ProductLine': instance.ProductLine,
      'ProductVariant': instance.ProductVariant,
      'ErrorMessage': instance.ErrorMessage,
      'TicketPrefixNo': instance.TicketPrefixNo,
      'OrderPrefixNo': instance.OrderPrefixNo,
      'BusinessName': instance.BusinessName,
      'CustomerCode': instance.CustomerCode,
      'ContactName': instance.ContactName,
      'ContactNumber': instance.ContactNumber,
      'EmailId': instance.EmailId,
      'PANNo': instance.PANNo,
      'GSTNumber': instance.GSTNumber,
      'ProductSubCategory': instance.ProductSubCategory,
      'CompanyName': instance.CompanyName,
      'CityName': instance.CityName,
      'SearchCompanyName': instance.SearchCompanyName,
      'SearchOrderNo': instance.SearchOrderNo,
      'RequestedBy': instance.RequestedBy,
      'ProductName': instance.ProductName,
      'ServiceDate': instance.ServiceDate?.toIso8601String(),
      'IsApprovalPending': instance.IsApprovalPending,
      'TerritoryId': instance.TerritoryId,
      'DealerId': instance.DealerId,
      'OrderType': instance.OrderType,
      'IsStore': instance.IsStore,
      'ComplaintCategoryList': instance.ComplaintCategoryList,
      'AssignToList': instance.AssignToList,
      'LastApprovalDetails': instance.LastApprovalDetails,
      'CloseDate': instance.CloseDate?.toIso8601String(),
      'EmailAddress': instance.EmailAddress,
    };

ComplaintCategoryListVM _$ComplaintCategoryListVMFromJson(
        Map<String, dynamic> json) =>
    ComplaintCategoryListVM()
      ..ComplaintCategoryId = json['ComplaintCategoryId'] as String?;

Map<String, dynamic> _$ComplaintCategoryListVMToJson(
        ComplaintCategoryListVM instance) =>
    <String, dynamic>{
      'ComplaintCategoryId': instance.ComplaintCategoryId,
    };

assignToList _$assignToListFromJson(Map<String, dynamic> json) =>
    assignToList()..AssignToId = json['AssignToId'] as String?;

Map<String, dynamic> _$assignToListToJson(assignToList instance) =>
    <String, dynamic>{
      'AssignToId': instance.AssignToId,
    };

LastApprovalDetailsModel _$LastApprovalDetailsModelFromJson(
        Map<String, dynamic> json) =>
    LastApprovalDetailsModel()
      ..IsApprovalPending = json['IsApprovalPending'] as bool?
      ..ApprovalBy = json['ApprovalBy'] as String?
      ..ApprovalFrom = json['ApprovalFrom'] as String?
      ..ApprovalStatus = json['ApprovalStatus'] as bool?
      ..ApprovedDate = json['ApprovedDate'] as String?
      ..ChangeOrderApproval = json['ChangeOrderApproval'] as bool?;

Map<String, dynamic> _$LastApprovalDetailsModelToJson(
        LastApprovalDetailsModel instance) =>
    <String, dynamic>{
      'IsApprovalPending': instance.IsApprovalPending,
      'ApprovalBy': instance.ApprovalBy,
      'ApprovalFrom': instance.ApprovalFrom,
      'ApprovalStatus': instance.ApprovalStatus,
      'ApprovedDate': instance.ApprovedDate,
      'ChangeOrderApproval': instance.ChangeOrderApproval,
    };

CommonIdNamePair _$CommonIdNamePairFromJson(Map<String, dynamic> json) =>
    CommonIdNamePair()
      ..IsActive = json['IsActive'] as bool?
      ..Id = json['Id'] as String?
      ..Name = json['Name'] as String?;

Map<String, dynamic> _$CommonIdNamePairToJson(CommonIdNamePair instance) =>
    <String, dynamic>{
      'IsActive': instance.IsActive,
      'Id': instance.Id,
      'Name': instance.Name,
    };

ComplaintOrder _$ComplaintOrderFromJson(Map<String, dynamic> json) =>
    ComplaintOrder()
      ..Address1 = json['Address1'] as String?
      ..Address2 = json['Address2'] as String?
      ..City = json['City'] as String?
      ..CompanyId = json['CompanyId'] as String?
      ..CompanyName = json['CompanyName'] as String?
      ..ContactName = json['ContactName'] as String?
      ..ContactNo = json['ContactNo'] as String?
      ..Country = json['Country'] as String?
      ..District = json['District'] as String?
      ..EntityName = json['EntityName'] as String?
      ..OrderId = json['OrderId'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..State = json['State'] as String?
      ..Taluka = json['Taluka'] as String?
      ..Zipcode = json['Zipcode'] as String?
      ..OrderNo = json['OrderNo'] as String?;

Map<String, dynamic> _$ComplaintOrderToJson(ComplaintOrder instance) =>
    <String, dynamic>{
      'Address1': instance.Address1,
      'Address2': instance.Address2,
      'City': instance.City,
      'CompanyId': instance.CompanyId,
      'CompanyName': instance.CompanyName,
      'ContactName': instance.ContactName,
      'ContactNo': instance.ContactNo,
      'Country': instance.Country,
      'District': instance.District,
      'EntityName': instance.EntityName,
      'OrderId': instance.OrderId,
      'ProductLineId': instance.ProductLineId,
      'State': instance.State,
      'Taluka': instance.Taluka,
      'Zipcode': instance.Zipcode,
      'OrderNo': instance.OrderNo,
    };

ProductCategoryList _$ProductCategoryListFromJson(Map<String, dynamic> json) =>
    ProductCategoryList()
      ..Id = json['Id'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..ParentCategoryId = json['ParentCategoryId'] as String?
      ..Code = json['Code'] as String?
      ..Name = json['Name'] as String?
      ..Description = json['Description'] as String?
      ..ProductLine = json['ProductLine'] as String?
      ..ParentCategory = json['ParentCategory'] as String?
      ..ProductCategoryPrefixNo = json['ProductCategoryPrefixNo'] as String?
      ..ProductCategoryNo = json['ProductCategoryNo'] as int?
      ..ProductAttributeField = (json['ProductAttributeField']
              as List<dynamic>?)
          ?.map(
              (e) => productAttributeField.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ProductLineList = (json['ProductLineList'] as List<dynamic>?)
          ?.map((e) => e as String?)
          .toList();

Map<String, dynamic> _$ProductCategoryListToJson(
        ProductCategoryList instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'ProductLineId': instance.ProductLineId,
      'ParentCategoryId': instance.ParentCategoryId,
      'Code': instance.Code,
      'Name': instance.Name,
      'Description': instance.Description,
      'ProductLine': instance.ProductLine,
      'ParentCategory': instance.ParentCategory,
      'ProductCategoryPrefixNo': instance.ProductCategoryPrefixNo,
      'ProductCategoryNo': instance.ProductCategoryNo,
      'ProductAttributeField': instance.ProductAttributeField,
      'ProductLineList': instance.ProductLineList,
    };

productAttributeField _$productAttributeFieldFromJson(
        Map<String, dynamic> json) =>
    productAttributeField()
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
      ..FieldName = json['FieldName'] as String?
      ..ProductAttributeType = $enumDecodeNullable(
          _$productAttributeTypeEnumMap, json['ProductAttributeType'])
      ..ProductCategoryId = json['ProductCategoryId'] as String?
      ..PredefinedValue = json['PredefinedValue'] as String?;

Map<String, dynamic> _$productAttributeFieldToJson(
        productAttributeField instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'FieldName': instance.FieldName,
      'ProductAttributeType':
          _$productAttributeTypeEnumMap[instance.ProductAttributeType],
      'ProductCategoryId': instance.ProductCategoryId,
      'PredefinedValue': instance.PredefinedValue,
    };

const _$productAttributeTypeEnumMap = {
  productAttributeType.TextBox: 'TextBox',
  productAttributeType.DropDown: 'DropDown',
  productAttributeType.CheckBox: 'CheckBox',
};

ProductVariantList _$ProductVariantListFromJson(Map<String, dynamic> json) =>
    ProductVariantList()
      ..ProductId = json['ProductId'] as String?
      ..ProductCategoryId = json['ProductCategoryId'] as String?
      ..ProductAttributeVariantId = json['ProductAttributeVariantId'] as String?
      ..ProductName = json['ProductName'] as String?
      ..Name = json['Name'] as String?
      ..ProductCategoryName = json['ProductCategoryName'] as String?
      ..Specifiction = json['Specifiction'] as String?
      ..SpecifictionWithoutMake = json['SpecifictionWithoutMake'] as String?
      ..MakeId = json['MakeId'] as String?
      ..Price = (json['Price'] as num?)?.toDouble()
      ..TAxPercentage = json['TAxPercentage'] as String?
      ..ProductCode = json['ProductCode'] as String?
      ..VariantCode = json['VariantCode'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..UnitOfMeasurement = json['UnitOfMeasurement'] as String?
      ..UnitOfMeasurementString = json['UnitOfMeasurementString'] as String?
      ..Description = json['Description'] as String?
      ..ProductRate = (json['ProductRate'] as num?)?.toDouble()
      ..HSNCode = json['HSNCode'] as String?
      ..ApplicableUomList = json['ApplicableUomList'] as String?
      ..ProductNamewithSpecification =
          json['ProductNamewithSpecification'] as String?;

Map<String, dynamic> _$ProductVariantListToJson(ProductVariantList instance) =>
    <String, dynamic>{
      'ProductId': instance.ProductId,
      'ProductCategoryId': instance.ProductCategoryId,
      'ProductAttributeVariantId': instance.ProductAttributeVariantId,
      'ProductName': instance.ProductName,
      'Name': instance.Name,
      'ProductCategoryName': instance.ProductCategoryName,
      'Specifiction': instance.Specifiction,
      'SpecifictionWithoutMake': instance.SpecifictionWithoutMake,
      'MakeId': instance.MakeId,
      'Price': instance.Price,
      'TAxPercentage': instance.TAxPercentage,
      'ProductCode': instance.ProductCode,
      'VariantCode': instance.VariantCode,
      'ProductVariantId': instance.ProductVariantId,
      'UnitOfMeasurement': instance.UnitOfMeasurement,
      'UnitOfMeasurementString': instance.UnitOfMeasurementString,
      'Description': instance.Description,
      'ProductRate': instance.ProductRate,
      'HSNCode': instance.HSNCode,
      'ApplicableUomList': instance.ApplicableUomList,
      'ProductNamewithSpecification': instance.ProductNamewithSpecification,
    };

complaintSubCategory _$complaintSubCategoryFromJson(
        Map<String, dynamic> json) =>
    complaintSubCategory()
      ..ID = json['ID'] as String?
      ..Name = json['Name'] as String?;

Map<String, dynamic> _$complaintSubCategoryToJson(
        complaintSubCategory instance) =>
    <String, dynamic>{
      'ID': instance.ID,
      'Name': instance.Name,
    };

supportTicket _$supportTicketFromJson(Map<String, dynamic> json) =>
    supportTicket()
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
      ..TicketNo = json['TicketNo'] as int?
      ..TicketPrefix = json['TicketPrefix'] as String?
      ..BranchId = json['BranchId'] as String?
      ..OrderId = json['OrderId'] as String?
      ..CompanyId = json['CompanyId'] as String?
      ..ContactNo = json['ContactNo'] as String?
      ..Country = json['Country'] as String?
      ..CompanyName = json['CompanyName'] as String?
      ..ProductName = json['ProductName'] as String?
      ..ProductSubCategory = json['ProductSubCategory'] as String?
      ..TicketPrefixNo = json['TicketPrefixNo'] as String?
      ..State = json['State'] as String?
      ..City = json['City'] as String?
      ..District = json['District'] as String?
      ..Taluka = json['Taluka'] as String?
      ..Address1 = json['Address1'] as String?
      ..Address2 = json['Address2'] as String?
      ..Zipcode = json['Zipcode'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..Status = json['Status'] as String?
      ..Category = json['Category'] as String?
      ..ComplaintSubCategory = json['ComplaintSubCategory'] as String?
      ..BusinessId = json['BusinessId'] as String?
      ..Description = json['Description'] as String?
      ..OrderNo = json['OrderNo'] as String?
      ..ProductCategory = json['ProductCategory'] as String?
      ..SubProductCategory = json['SubProductCategory'] as String?
      ..AssignTo = json['AssignTo'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..SerialNo = json['SerialNo'] as String?
      ..Priority = json['Priority'] as String?
      ..ErrorMessageId = json['ErrorMessageId'] as String?
      ..ServiceDate = json['ServiceDate'] == null
          ? null
          : DateTime.parse(json['ServiceDate'] as String)
      ..RequestedBy = json['RequestedBy'] as String?
      ..TerritoryId = json['TerritoryId'] as String?
      ..Entity = json['Entity'] == null
          ? null
          : entity.fromJson(json['Entity'] as Map<String, dynamic>)
      ..Branch = json['Branch'] == null
          ? null
          : branch.fromJson(json['Branch'] as Map<String, dynamic>)
      ..StatusName = json['StatusName'] as String?
      ..CityName = json['CityName'] as String?
      ..ProductVariant = json['ProductVariant'] as String?
      ..AdditionalFieldAnswer = (json['AdditionalFieldAnswer']
              as List<dynamic>?)
          ?.map(
              (e) => additionalFieldAnswer.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ComplaintCategory = (json['ComplaintCategory'] as List<dynamic>?)
          ?.map((e) => complaintCategory.fromJson(e as Map<String, dynamic>))
          .toList()
      ..DealerId = json['DealerId'] as String?
      ..IsExternalTicket = json['IsExternalTicket'] as bool?
      ..ExternalUserCreatedBy = json['ExternalUserCreatedBy'] as String?
      ..CloseDate = json['CloseDate'] == null
          ? null
          : DateTime.parse(json['CloseDate'] as String)
      ..ContactNumber = json['ContactNumber'] as String?
      ..EmailAddress = json['EmailAddress'] as String?
      ..SupportTicketAssignees = (json['SupportTicketAssignees']
              as List<dynamic>?)
          ?.map(
              (e) => supportTicketAssignees.fromJson(e as Map<String, dynamic>))
          .toList()
      ..AssignToList = (json['AssignToList'] as List<dynamic>?)
          ?.map((e) => assignToList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ComplaintCategoryList =
          (json['ComplaintCategoryList'] as List<dynamic>?)
              ?.map((e) =>
                  ComplaintCategoryListVM.fromJson(e as Map<String, dynamic>))
              .toList()
      ..LastApprovalDetails = json['LastApprovalDetails'] == null
          ? null
          : LastApprovalDetailsModel.fromJson(
              json['LastApprovalDetails'] as Map<String, dynamic>)
      ..OrderType = json['OrderType'] as String?
      ..ContactName = json['ContactName'] as String?;

Map<String, dynamic> _$supportTicketToJson(supportTicket instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'TicketNo': instance.TicketNo,
      'TicketPrefix': instance.TicketPrefix,
      'BranchId': instance.BranchId,
      'OrderId': instance.OrderId,
      'CompanyId': instance.CompanyId,
      'ContactNo': instance.ContactNo,
      'Country': instance.Country,
      'CompanyName': instance.CompanyName,
      'ProductName': instance.ProductName,
      'ProductSubCategory': instance.ProductSubCategory,
      'TicketPrefixNo': instance.TicketPrefixNo,
      'State': instance.State,
      'City': instance.City,
      'District': instance.District,
      'Taluka': instance.Taluka,
      'Address1': instance.Address1,
      'Address2': instance.Address2,
      'Zipcode': instance.Zipcode,
      'ProductLineId': instance.ProductLineId,
      'Status': instance.Status,
      'Category': instance.Category,
      'ComplaintSubCategory': instance.ComplaintSubCategory,
      'BusinessId': instance.BusinessId,
      'Description': instance.Description,
      'OrderNo': instance.OrderNo,
      'ProductCategory': instance.ProductCategory,
      'SubProductCategory': instance.SubProductCategory,
      'AssignTo': instance.AssignTo,
      'ProductVariantId': instance.ProductVariantId,
      'SerialNo': instance.SerialNo,
      'Priority': instance.Priority,
      'ErrorMessageId': instance.ErrorMessageId,
      'ServiceDate': instance.ServiceDate?.toIso8601String(),
      'RequestedBy': instance.RequestedBy,
      'TerritoryId': instance.TerritoryId,
      'Entity': instance.Entity,
      'Branch': instance.Branch,
      'StatusName': instance.StatusName,
      'CityName': instance.CityName,
      'ProductVariant': instance.ProductVariant,
      'AdditionalFieldAnswer': instance.AdditionalFieldAnswer,
      'ComplaintCategory': instance.ComplaintCategory,
      'DealerId': instance.DealerId,
      'IsExternalTicket': instance.IsExternalTicket,
      'ExternalUserCreatedBy': instance.ExternalUserCreatedBy,
      'CloseDate': instance.CloseDate?.toIso8601String(),
      'ContactNumber': instance.ContactNumber,
      'EmailAddress': instance.EmailAddress,
      'SupportTicketAssignees': instance.SupportTicketAssignees,
      'AssignToList': instance.AssignToList,
      'ComplaintCategoryList': instance.ComplaintCategoryList,
      'LastApprovalDetails': instance.LastApprovalDetails,
      'OrderType': instance.OrderType,
      'ContactName': instance.ContactName,
    };

additionalFieldAnswer _$additionalFieldAnswerFromJson(
        Map<String, dynamic> json) =>
    additionalFieldAnswer()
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
      ..AdditionalFieldId = json['AdditionalFieldId'] as String?
      ..Answer = json['Answer'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..AdditionalField = json['AdditionalField'] == null
          ? null
          : additionalField
              .fromJson(json['AdditionalField'] as Map<String, dynamic>)
      ..AdditionalFieldName = json['AdditionalFieldName'] as String?;

Map<String, dynamic> _$additionalFieldAnswerToJson(
        additionalFieldAnswer instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'AdditionalFieldId': instance.AdditionalFieldId,
      'Answer': instance.Answer,
      'ReferenceId': instance.ReferenceId,
      'AdditionalField': instance.AdditionalField?.toJson(),
      'AdditionalFieldName': instance.AdditionalFieldName,
    };

additionalField _$additionalFieldFromJson(Map<String, dynamic> json) =>
    additionalField()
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
      ..FieldName = json['FieldName'] as String?
      ..FieldType = json['FieldType'] as String?
      ..OptionalValue = json['OptionalValue'] as String?
      ..FieldFor = json['FieldFor'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..Order = json['Order'] as int?
      ..AdditionalFieldType = $enumDecodeNullable(
          _$additionalFieldTypeEnumMap, json['AdditionalFieldType'])
      ..GroupId = json['GroupId'] as String?
      ..IsMandatory = json['IsMandatory'] as bool?
      ..TenantId = json['TenantId'] as String?
      ..IsReadOnly = json['IsReadOnly'] as bool?
      ..CustomerCategoryId = json['CustomerCategoryId'] as String?
      ..CustomerSubCategoryId = json['CustomerSubCategoryId'] as String?
      ..GroupNameId = json['GroupNameId'] as String?
      ..CategoryList = (json['CategoryList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..SubCategoryList = (json['SubCategoryList'] as List<dynamic>?)
          ?.map((e) => IDValuePair.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$additionalFieldToJson(additionalField instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'FieldName': instance.FieldName,
      'FieldType': instance.FieldType,
      'OptionalValue': instance.OptionalValue,
      'FieldFor': instance.FieldFor,
      'ProductLineId': instance.ProductLineId,
      'Order': instance.Order,
      'AdditionalFieldType':
          _$additionalFieldTypeEnumMap[instance.AdditionalFieldType],
      'GroupId': instance.GroupId,
      'IsMandatory': instance.IsMandatory,
      'TenantId': instance.TenantId,
      'IsReadOnly': instance.IsReadOnly,
      'CustomerCategoryId': instance.CustomerCategoryId,
      'CustomerSubCategoryId': instance.CustomerSubCategoryId,
      'GroupNameId': instance.GroupNameId,
      'CategoryList': instance.CategoryList,
      'SubCategoryList': instance.SubCategoryList,
    };

const _$additionalFieldTypeEnumMap = {
  additionalFieldType.Field: 'Field',
  additionalFieldType.Group: 'Group',
};

complaintCategory _$complaintCategoryFromJson(Map<String, dynamic> json) =>
    complaintCategory()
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
      ..SupportTicketId = json['SupportTicketId'] as String?
      ..ComplaintCategoryId = json['ComplaintCategoryId'] as String?
      ..SupportTicket = json['SupportTicket'] == null
          ? null
          : supportTicket
              .fromJson(json['SupportTicket'] as Map<String, dynamic>);

Map<String, dynamic> _$complaintCategoryToJson(complaintCategory instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'SupportTicketId': instance.SupportTicketId,
      'ComplaintCategoryId': instance.ComplaintCategoryId,
      'SupportTicket': instance.SupportTicket,
    };

supportTicketAssignees _$supportTicketAssigneesFromJson(
        Map<String, dynamic> json) =>
    supportTicketAssignees()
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
      ..AssignTo = json['AssignTo'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..SupportTicket = json['SupportTicket'] == null
          ? null
          : supportTicket
              .fromJson(json['SupportTicket'] as Map<String, dynamic>);

Map<String, dynamic> _$supportTicketAssigneesToJson(
        supportTicketAssignees instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'AssignTo': instance.AssignTo,
      'ReferenceId': instance.ReferenceId,
      'SupportTicket': instance.SupportTicket,
    };

entityWOProductline _$entityWOProductlineFromJson(Map<String, dynamic> json) =>
    entityWOProductline()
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
      ..EntityName = json['EntityName'] as String?
      ..EntityCode = json['EntityCode'] as String?
      ..RegistrationNo = json['RegistrationNo'] as String?
      ..Address1 = json['Address1'] as String?
      ..Address2 = json['Address2'] as String?
      ..Zipcode = json['Zipcode'] as String?
      ..City = json['City'] as String?
      ..CityName = json['CityName'] as String?
      ..State = json['State'] as String?
      ..District = json['District'] as String?
      ..Taluka = json['Taluka'] as String?
      ..Country = json['Country'] as String?
      ..ContactName = json['ContactName'] as String?
      ..ContactNo = json['ContactNo'] as String?
      ..AlternateNo = json['AlternateNo'] as String?
      ..TaxNo = json['TaxNo'] as String?
      ..EntityType = json['EntityType'] as String?
      ..EmailId = json['EmailId'] as String?
      ..EntityNo = json['EntityNo'] as int?
      ..MSME = json['MSME'] as bool?
      ..Rating = json['Rating'] as int?
      ..BranchId = json['BranchId'] as String?
      ..IsManufacture = json['IsManufacture'] as bool?
      ..IsLead = json['IsLead'] as bool?
      ..SourceBy = json['SourceBy'] as String?
      ..Description = json['Description'] as String?
      ..AccountManagerId = json['AccountManagerId'] as String?
      ..CustomerType = json['CustomerType'] as String?
      ..Salutation = json['Salutation'] as int?
      ..BranchList = (json['BranchList'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList()
      ..ProductCategoryList = (json['ProductCategoryList'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList()
      ..SalesCommissionId = json['SalesCommissionId'] as String?
      ..IsAutogenerateCode = json['IsAutogenerateCode'] as bool?
      ..UserId = json['UserId'] as String?
      ..IsRegisteredCustomer = json['IsRegisteredCustomer'] as bool?
      ..TerritoryList = (json['TerritoryList'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList()
      ..InvoiceDue = json['InvoiceDue'] as String?
      ..CreditLimit = (json['CreditLimit'] as num?)?.toDouble()
      ..ShortName = json['ShortName'] as String?
      ..FullAddress = json['FullAddress'] as String?
      ..Address = json['Address'] == null
          ? null
          : address.fromJson(json['Address'] as Map<String, dynamic>)
      ..SalesCommission = json['SalesCommission'] == null
          ? null
          : salesCommission
              .fromJson(json['SalesCommission'] as Map<String, dynamic>)
      ..ParentAccountId = json['ParentAccountId'] as String?
      ..CustomerCategoryId = json['CustomerCategoryId'] as String?
      ..CustomerSubCategoryId = json['CustomerSubCategoryId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..IsActive = json['IsActive'] as bool?
      ..IsTender = json['IsTender'] as bool?
      ..ISKEYCustomer = json['ISKEYCustomer'] as bool?
      ..IsCustomerRegistration = json['IsCustomerRegistration'] as bool?
      ..ApprovalStatus = json['ApprovalStatus'] as bool?
      ..EntityReferenceId = json['EntityReferenceId'] as String?
      ..EntityRegistrationId = json['EntityRegistrationId'] as String?
      ..CustomerTenantId = json['CustomerTenantId'] as String?
      ..ParentId = json['ParentId'] as String?
      ..OrderId = json['OrderId'] as String?
      ..OrderType = json['OrderType'] as String?
      ..VendorType = (json['VendorType'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList()
      ..LocationId = json['LocationId'] as String?
      ..IsCompany = json['IsCompany'] as bool?
      ..DealerCompanyId = json['DealerCompanyId'] as String?
      ..GroupNameId = json['GroupNameId'] as String?
      ..IsJobWork = json['IsJobWork'] as bool?
      ..ProductLineId = json['ProductLineId'] as String?
      ..ProductLineIdList = (json['ProductLineIdList'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList()
      ..AccountingSoftwareNo = json['AccountingSoftwareNo'] as String?
      ..EntityFullCode = json['EntityFullCode'] as String?
      ..DeactivateReason = json['DeactivateReason'] as String?;

Map<String, dynamic> _$entityWOProductlineToJson(
        entityWOProductline instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'EntityName': instance.EntityName,
      'EntityCode': instance.EntityCode,
      'RegistrationNo': instance.RegistrationNo,
      'Address1': instance.Address1,
      'Address2': instance.Address2,
      'Zipcode': instance.Zipcode,
      'City': instance.City,
      'CityName': instance.CityName,
      'State': instance.State,
      'District': instance.District,
      'Taluka': instance.Taluka,
      'Country': instance.Country,
      'ContactName': instance.ContactName,
      'ContactNo': instance.ContactNo,
      'AlternateNo': instance.AlternateNo,
      'TaxNo': instance.TaxNo,
      'EntityType': instance.EntityType,
      'EmailId': instance.EmailId,
      'EntityNo': instance.EntityNo,
      'MSME': instance.MSME,
      'Rating': instance.Rating,
      'BranchId': instance.BranchId,
      'IsManufacture': instance.IsManufacture,
      'IsLead': instance.IsLead,
      'SourceBy': instance.SourceBy,
      'Description': instance.Description,
      'AccountManagerId': instance.AccountManagerId,
      'CustomerType': instance.CustomerType,
      'Salutation': instance.Salutation,
      'BranchList': instance.BranchList,
      'ProductCategoryList': instance.ProductCategoryList,
      'SalesCommissionId': instance.SalesCommissionId,
      'IsAutogenerateCode': instance.IsAutogenerateCode,
      'UserId': instance.UserId,
      'IsRegisteredCustomer': instance.IsRegisteredCustomer,
      'TerritoryList': instance.TerritoryList,
      'InvoiceDue': instance.InvoiceDue,
      'CreditLimit': instance.CreditLimit,
      'ShortName': instance.ShortName,
      'FullAddress': instance.FullAddress,
      'Address': instance.Address?.toJson(),
      'SalesCommission': instance.SalesCommission?.toJson(),
      'ParentAccountId': instance.ParentAccountId,
      'CustomerCategoryId': instance.CustomerCategoryId,
      'CustomerSubCategoryId': instance.CustomerSubCategoryId,
      'ProductVariantId': instance.ProductVariantId,
      'IsActive': instance.IsActive,
      'IsTender': instance.IsTender,
      'ISKEYCustomer': instance.ISKEYCustomer,
      'IsCustomerRegistration': instance.IsCustomerRegistration,
      'ApprovalStatus': instance.ApprovalStatus,
      'EntityReferenceId': instance.EntityReferenceId,
      'EntityRegistrationId': instance.EntityRegistrationId,
      'CustomerTenantId': instance.CustomerTenantId,
      'ParentId': instance.ParentId,
      'OrderId': instance.OrderId,
      'OrderType': instance.OrderType,
      'VendorType': instance.VendorType,
      'LocationId': instance.LocationId,
      'IsCompany': instance.IsCompany,
      'DealerCompanyId': instance.DealerCompanyId,
      'GroupNameId': instance.GroupNameId,
      'IsJobWork': instance.IsJobWork,
      'ProductLineId': instance.ProductLineId,
      'ProductLineIdList': instance.ProductLineIdList,
      'AccountingSoftwareNo': instance.AccountingSoftwareNo,
      'EntityFullCode': instance.EntityFullCode,
      'DeactivateReason': instance.DeactivateReason,
    };

entity _$entityFromJson(Map<String, dynamic> json) => entity()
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
  ..EntityName = json['EntityName'] as String?
  ..EntityCode = json['EntityCode'] as String?
  ..RegistrationNo = json['RegistrationNo'] as String?
  ..Address1 = json['Address1'] as String?
  ..Address2 = json['Address2'] as String?
  ..Zipcode = json['Zipcode'] as String?
  ..City = json['City'] as String?
  ..CityName = json['CityName'] as String?
  ..State = json['State'] as String?
  ..District = json['District'] as String?
  ..Taluka = json['Taluka'] as String?
  ..Country = json['Country'] as String?
  ..ContactName = json['ContactName'] as String?
  ..ContactNo = json['ContactNo'] as String?
  ..AlternateNo = json['AlternateNo'] as String?
  ..TaxNo = json['TaxNo'] as String?
  ..EntityType = json['EntityType'] as String?
  ..EmailId = json['EmailId'] as String?
  ..EntityNo = json['EntityNo'] as int?
  ..MSME = json['MSME'] as bool?
  ..Rating = json['Rating'] as int?
  ..BranchId = json['BranchId'] as String?
  ..IsManufacture = json['IsManufacture'] as bool?
  ..IsLead = json['IsLead'] as bool?
  ..SourceBy = json['SourceBy'] as String?
  ..Description = json['Description'] as String?
  ..AccountManagerId = json['AccountManagerId'] as String?
  ..CustomerType = json['CustomerType'] as String?
  ..Salutation = json['Salutation'] as int?
  ..BranchList =
      (json['BranchList'] as List<dynamic>?)?.map((e) => e as String).toList()
  ..ProductCategoryList = (json['ProductCategoryList'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList()
  ..SalesCommissionId = json['SalesCommissionId'] as String?
  ..IsAutogenerateCode = json['IsAutogenerateCode'] as bool?
  ..UserId = json['UserId'] as String?
  ..IsRegisteredCustomer = json['IsRegisteredCustomer'] as bool?
  ..TerritoryList = (json['TerritoryList'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList()
  ..InvoiceDue = json['InvoiceDue'] as String?
  ..CreditLimit = (json['CreditLimit'] as num?)?.toDouble()
  ..ShortName = json['ShortName'] as String?
  ..FullAddress = json['FullAddress'] as String?
  ..Address = json['Address'] == null
      ? null
      : address.fromJson(json['Address'] as Map<String, dynamic>)
  ..SalesCommission = json['SalesCommission'] == null
      ? null
      : salesCommission
          .fromJson(json['SalesCommission'] as Map<String, dynamic>)
  ..ParentAccountId = json['ParentAccountId'] as String?
  ..CustomerCategoryId = json['CustomerCategoryId'] as String?
  ..CustomerSubCategoryId = json['CustomerSubCategoryId'] as String?
  ..ProductVariantId = json['ProductVariantId'] as String?
  ..IsActive = json['IsActive'] as bool?
  ..IsTender = json['IsTender'] as bool?
  ..ISKEYCustomer = json['ISKEYCustomer'] as bool?
  ..IsCustomerRegistration = json['IsCustomerRegistration'] as bool?
  ..ApprovalStatus = json['ApprovalStatus'] as bool?
  ..EntityReferenceId = json['EntityReferenceId'] as String?
  ..EntityRegistrationId = json['EntityRegistrationId'] as String?
  ..CustomerTenantId = json['CustomerTenantId'] as String?
  ..ParentId = json['ParentId'] as String?
  ..OrderId = json['OrderId'] as String?
  ..OrderType = json['OrderType'] as String?
  ..VendorType =
      (json['VendorType'] as List<dynamic>?)?.map((e) => e as String).toList()
  ..LocationId = json['LocationId'] as String?
  ..IsCompany = json['IsCompany'] as bool?
  ..DealerCompanyId = json['DealerCompanyId'] as String?
  ..GroupNameId = json['GroupNameId'] as String?
  ..IsJobWork = json['IsJobWork'] as bool?
  ..ProductLineId = json['ProductLineId'] as String?
  ..ProductLineIdList = (json['ProductLineIdList'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList()
  ..AccountingSoftwareNo = json['AccountingSoftwareNo'] as String?
  ..EntityFullCode = json['EntityFullCode'] as String?
  ..DeactivateReason = json['DeactivateReason'] as String?
  ..ProductLines = (json['ProductLines'] as List<dynamic>?)
      ?.map((e) => EntityProductLines.fromJson(e as Map<String, dynamic>))
      .toList();

Map<String, dynamic> _$entityToJson(entity instance) => <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'EntityName': instance.EntityName,
      'EntityCode': instance.EntityCode,
      'RegistrationNo': instance.RegistrationNo,
      'Address1': instance.Address1,
      'Address2': instance.Address2,
      'Zipcode': instance.Zipcode,
      'City': instance.City,
      'CityName': instance.CityName,
      'State': instance.State,
      'District': instance.District,
      'Taluka': instance.Taluka,
      'Country': instance.Country,
      'ContactName': instance.ContactName,
      'ContactNo': instance.ContactNo,
      'AlternateNo': instance.AlternateNo,
      'TaxNo': instance.TaxNo,
      'EntityType': instance.EntityType,
      'EmailId': instance.EmailId,
      'EntityNo': instance.EntityNo,
      'MSME': instance.MSME,
      'Rating': instance.Rating,
      'BranchId': instance.BranchId,
      'IsManufacture': instance.IsManufacture,
      'IsLead': instance.IsLead,
      'SourceBy': instance.SourceBy,
      'Description': instance.Description,
      'AccountManagerId': instance.AccountManagerId,
      'CustomerType': instance.CustomerType,
      'Salutation': instance.Salutation,
      'BranchList': instance.BranchList,
      'ProductCategoryList': instance.ProductCategoryList,
      'SalesCommissionId': instance.SalesCommissionId,
      'IsAutogenerateCode': instance.IsAutogenerateCode,
      'UserId': instance.UserId,
      'IsRegisteredCustomer': instance.IsRegisteredCustomer,
      'TerritoryList': instance.TerritoryList,
      'InvoiceDue': instance.InvoiceDue,
      'CreditLimit': instance.CreditLimit,
      'ShortName': instance.ShortName,
      'FullAddress': instance.FullAddress,
      'Address': instance.Address?.toJson(),
      'SalesCommission': instance.SalesCommission?.toJson(),
      'ParentAccountId': instance.ParentAccountId,
      'CustomerCategoryId': instance.CustomerCategoryId,
      'CustomerSubCategoryId': instance.CustomerSubCategoryId,
      'ProductVariantId': instance.ProductVariantId,
      'IsActive': instance.IsActive,
      'IsTender': instance.IsTender,
      'ISKEYCustomer': instance.ISKEYCustomer,
      'IsCustomerRegistration': instance.IsCustomerRegistration,
      'ApprovalStatus': instance.ApprovalStatus,
      'EntityReferenceId': instance.EntityReferenceId,
      'EntityRegistrationId': instance.EntityRegistrationId,
      'CustomerTenantId': instance.CustomerTenantId,
      'ParentId': instance.ParentId,
      'OrderId': instance.OrderId,
      'OrderType': instance.OrderType,
      'VendorType': instance.VendorType,
      'LocationId': instance.LocationId,
      'IsCompany': instance.IsCompany,
      'DealerCompanyId': instance.DealerCompanyId,
      'GroupNameId': instance.GroupNameId,
      'IsJobWork': instance.IsJobWork,
      'ProductLineId': instance.ProductLineId,
      'ProductLineIdList': instance.ProductLineIdList,
      'AccountingSoftwareNo': instance.AccountingSoftwareNo,
      'EntityFullCode': instance.EntityFullCode,
      'DeactivateReason': instance.DeactivateReason,
      'ProductLines': instance.ProductLines?.map((e) => e.toJson()).toList(),
    };

branch _$branchFromJson(Map<String, dynamic> json) => branch()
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
  ..BranchName = json['BranchName'] as String?
  ..BranchAddress = json['BranchAddress'] as String?
  ..Zipcode = json['Zipcode'] as String?
  ..VatNo = json['VatNo'] as String?
  ..GSTINNo = json['GSTINNo'] as String?
  ..City = json['City'] as String?
  ..State = json['State'] as String?
  ..Country = json['Country'] as String?
  ..ContactName = json['ContactName'] as String?
  ..PhoneNumber = json['PhoneNumber'] as String?
  ..BranchCode = json['BranchCode'] as String?
  ..RegistrationNumber = json['RegistrationNumber'] as String?
  ..Type = $enumDecodeNullable(_$OptionTypeEnumMap, json['Type'])
  ..IsHO = json['IsHO'] as bool?
  ..IsBillingCompany = json['IsBillingCompany'] as bool?
  ..IsGSTEnable = json['IsGSTEnable'] as bool?
  ..LocationSchemeId = json['LocationSchemeId'] as String?
  ..IsDefault = json['IsDefault'] as bool?
  ..TimeZoneId = json['TimeZoneId'] as String?
  ..CurrencyID = json['CurrencyID'] as String?
  ..BranchWebSite = json['BranchWebSite'] as String?
  ..BranchEmailId = json['BranchEmailId'] as String?
  ..TenantId = json['TenantId'] as String?
  ..Modules = (json['Modules'] as List<dynamic>?)
      ?.map((e) => ScreenRights.fromJson(e as Map<String, dynamic>))
      .toList()
  ..Number = (json['Number'] as List<dynamic>?)
      ?.map((e) => NumberFormatBM.fromJson(e as Map<String, dynamic>))
      .toList();

Map<String, dynamic> _$branchToJson(branch instance) => <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'BranchName': instance.BranchName,
      'BranchAddress': instance.BranchAddress,
      'Zipcode': instance.Zipcode,
      'VatNo': instance.VatNo,
      'GSTINNo': instance.GSTINNo,
      'City': instance.City,
      'State': instance.State,
      'Country': instance.Country,
      'ContactName': instance.ContactName,
      'PhoneNumber': instance.PhoneNumber,
      'BranchCode': instance.BranchCode,
      'RegistrationNumber': instance.RegistrationNumber,
      'Type': _$OptionTypeEnumMap[instance.Type],
      'IsHO': instance.IsHO,
      'IsBillingCompany': instance.IsBillingCompany,
      'IsGSTEnable': instance.IsGSTEnable,
      'LocationSchemeId': instance.LocationSchemeId,
      'IsDefault': instance.IsDefault,
      'TimeZoneId': instance.TimeZoneId,
      'CurrencyID': instance.CurrencyID,
      'BranchWebSite': instance.BranchWebSite,
      'BranchEmailId': instance.BranchEmailId,
      'TenantId': instance.TenantId,
      'Modules': instance.Modules,
      'Number': instance.Number,
    };

const _$OptionTypeEnumMap = {
  OptionType.Branch: 'Branch',
  OptionType.Franchisee: 'Franchisee',
};

address _$addressFromJson(Map<String, dynamic> json) => address()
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
  ..AddressType = json['AddressType'] as String?
  ..AddressLine1 = json['AddressLine1'] as String?
  ..AddressLine2 = json['AddressLine2'] as String?
  ..City = json['City'] as String?
  ..State = json['State'] as String?
  ..Country = json['Country'] as String?
  ..District = json['District'] as String?
  ..Taluka = json['Taluka'] as String?
  ..ZipCode = json['ZipCode'] as String?
  ..ReferenceId = json['ReferenceId'] as String?
  ..ConsigneeId = json['ConsigneeId'] as String?
  ..ConsigneeName = json['ConsigneeName'] as String?
  ..GSTNumber = json['GSTNumber'] as String?
  ..ContactNo = json['ContactNo'] as String?;

Map<String, dynamic> _$addressToJson(address instance) => <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'AddressType': instance.AddressType,
      'AddressLine1': instance.AddressLine1,
      'AddressLine2': instance.AddressLine2,
      'City': instance.City,
      'State': instance.State,
      'Country': instance.Country,
      'District': instance.District,
      'Taluka': instance.Taluka,
      'ZipCode': instance.ZipCode,
      'ReferenceId': instance.ReferenceId,
      'ConsigneeId': instance.ConsigneeId,
      'ConsigneeName': instance.ConsigneeName,
      'GSTNumber': instance.GSTNumber,
      'ContactNo': instance.ContactNo,
    };

salesCommission _$salesCommissionFromJson(Map<String, dynamic> json) =>
    salesCommission()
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
      ..Name = json['Name'] as String?
      ..TenantId = json['TenantId'] as String?
      ..IsDefaultForCustomer = json['IsDefaultForCustomer'] as bool?
      ..IsDefaultForDealer = json['IsDefaultForDealer'] as bool?
      ..IsDefaultForUser = json['IsDefaultForUser'] as bool?
      ..IsFullPaymentRelease = json['IsFullPaymentRelease'] as bool?
      ..PaymentReleaseDuration = json['PaymentReleaseDuration'] as int?
      ..PaymentReleaseDurationType =
          json['PaymentReleaseDurationType'] as String?
      ..CommissionStructure = (json['CommissionStructure'] as List<dynamic>?)
          ?.map((e) => commissionStructure.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$salesCommissionToJson(salesCommission instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'Name': instance.Name,
      'TenantId': instance.TenantId,
      'IsDefaultForCustomer': instance.IsDefaultForCustomer,
      'IsDefaultForDealer': instance.IsDefaultForDealer,
      'IsDefaultForUser': instance.IsDefaultForUser,
      'IsFullPaymentRelease': instance.IsFullPaymentRelease,
      'PaymentReleaseDuration': instance.PaymentReleaseDuration,
      'PaymentReleaseDurationType': instance.PaymentReleaseDurationType,
      'CommissionStructure': instance.CommissionStructure,
    };

commissionStructure _$commissionStructureFromJson(Map<String, dynamic> json) =>
    commissionStructure()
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
      ..SalesCommissionId = json['SalesCommissionId'] as String?
      ..CommissionBasedOn = $enumDecodeNullable(
          _$CommissionTypeEnumMap, json['CommissionBasedOn'])
      ..CommissionOn = $enumDecodeNullable(
          _$CommissionCriteriaTypeEnumMap, json['CommissionOn'])
      ..SalesCommission = json['SalesCommission'] == null
          ? null
          : salesCommission
              .fromJson(json['SalesCommission'] as Map<String, dynamic>)
      ..CommissionBasedOnName = json['CommissionBasedOnName'] as String?
      ..CommissionOnName = json['CommissionOnName'] as String?
      ..ProductCategoryName = json['ProductCategoryName'] as String?
      ..CommissionStructureProduct = (json['CommissionStructureProduct']
              as List<dynamic>?)
          ?.map((e) =>
              commissionStructureProduct.fromJson(e as Map<String, dynamic>))
          .toList()
      ..CommissionStructureProductCategory =
          (json['CommissionStructureProductCategory'] as List<dynamic>?)
              ?.map((e) => commissionStructureProductCategory
                  .fromJson(e as Map<String, dynamic>))
              .toList()
      ..CommissionStructureDetails = (json['CommissionStructureDetails']
              as List<dynamic>?)
          ?.map((e) =>
              commissionStructureDetails.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$commissionStructureToJson(
        commissionStructure instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'SalesCommissionId': instance.SalesCommissionId,
      'CommissionBasedOn': _$CommissionTypeEnumMap[instance.CommissionBasedOn],
      'CommissionOn': _$CommissionCriteriaTypeEnumMap[instance.CommissionOn],
      'SalesCommission': instance.SalesCommission,
      'CommissionBasedOnName': instance.CommissionBasedOnName,
      'CommissionOnName': instance.CommissionOnName,
      'ProductCategoryName': instance.ProductCategoryName,
      'CommissionStructureProduct': instance.CommissionStructureProduct,
      'CommissionStructureProductCategory':
          instance.CommissionStructureProductCategory,
      'CommissionStructureDetails': instance.CommissionStructureDetails,
    };

const _$CommissionTypeEnumMap = {
  CommissionType.Quantity: 'Quantity',
  CommissionType.Amount: 'Amount',
  CommissionType.Customer: 'Customer',
};

const _$CommissionCriteriaTypeEnumMap = {
  CommissionCriteriaType.Total_With_TAX: 'Total_With_TAX',
  CommissionCriteriaType.Total_Without_TAX: 'Total_Without_TAX',
  CommissionCriteriaType.Total_With_TAX_plus_Extra_Charge:
      'Total_With_TAX_plus_Extra_Charge',
};

commissionStructureProduct _$commissionStructureProductFromJson(
        Map<String, dynamic> json) =>
    commissionStructureProduct()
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
      ..CommissionStructureId = json['CommissionStructureId'] as String?
      ..ProductId = json['ProductId'] as String?
      ..CommissionStructure = json['CommissionStructure'] == null
          ? null
          : commissionStructure
              .fromJson(json['CommissionStructure'] as Map<String, dynamic>);

Map<String, dynamic> _$commissionStructureProductToJson(
        commissionStructureProduct instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'CommissionStructureId': instance.CommissionStructureId,
      'ProductId': instance.ProductId,
      'CommissionStructure': instance.CommissionStructure,
    };

commissionStructureProductCategory _$commissionStructureProductCategoryFromJson(
        Map<String, dynamic> json) =>
    commissionStructureProductCategory()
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
      ..CommissionStructureId = json['CommissionStructureId'] as String?
      ..ProductCategoryId = json['ProductCategoryId'] as String?
      ..CommissionStructure = json['CommissionStructure'] == null
          ? null
          : commissionStructure
              .fromJson(json['CommissionStructure'] as Map<String, dynamic>);

Map<String, dynamic> _$commissionStructureProductCategoryToJson(
        commissionStructureProductCategory instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'CommissionStructureId': instance.CommissionStructureId,
      'ProductCategoryId': instance.ProductCategoryId,
      'CommissionStructure': instance.CommissionStructure,
    };

commissionStructureDetails _$commissionStructureDetailsFromJson(
        Map<String, dynamic> json) =>
    commissionStructureDetails()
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
      ..CommissionStructureId = json['CommissionStructureId'] as String?
      ..FromLimit = (json['FromLimit'] as num?)?.toDouble()
      ..ToLimit = (json['ToLimit'] as num?)?.toDouble()
      ..TypeOfAmount = json['TypeOfAmount'] as String?
      ..Amount = (json['Amount'] as num?)?.toDouble()
      ..AmountAppliedOn = $enumDecodeNullable(
          _$AmountAppliedOnTypeEnumMap, json['AmountAppliedOn'])
      ..CommissionStructure = json['CommissionStructure'] == null
          ? null
          : commissionStructure
              .fromJson(json['CommissionStructure'] as Map<String, dynamic>);

Map<String, dynamic> _$commissionStructureDetailsToJson(
        commissionStructureDetails instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'CommissionStructureId': instance.CommissionStructureId,
      'FromLimit': instance.FromLimit,
      'ToLimit': instance.ToLimit,
      'TypeOfAmount': instance.TypeOfAmount,
      'Amount': instance.Amount,
      'AmountAppliedOn': _$AmountAppliedOnTypeEnumMap[instance.AmountAppliedOn],
      'CommissionStructure': instance.CommissionStructure,
    };

const _$AmountAppliedOnTypeEnumMap = {
  AmountAppliedOnType.Total: 'Total',
  AmountAppliedOnType.Each: 'Each',
};

EntityProductLines _$EntityProductLinesFromJson(Map<String, dynamic> json) =>
    EntityProductLines()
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
      ..EntityId = json['EntityId'] as String?
      ..ProductLineId = json['ProductLineId'] as String?;

Map<String, dynamic> _$EntityProductLinesToJson(EntityProductLines instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'EntityId': instance.EntityId,
      'ProductLineId': instance.ProductLineId,
    };

EntityAssignees _$EntityAssigneesFromJson(Map<String, dynamic> json) =>
    EntityAssignees()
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
      ..EntityId = json['EntityId'] as String?
      ..UserId = json['UserId'] as String?;

Map<String, dynamic> _$EntityAssigneesToJson(EntityAssignees instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'EntityId': instance.EntityId,
      'UserId': instance.UserId,
    };

BankDetails _$BankDetailsFromJson(Map<String, dynamic> json) => BankDetails()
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
  ..BankName = json['BankName'] as String?
  ..BranchName = json['BranchName'] as String?
  ..AccountNo = json['AccountNo'] as String?
  ..AccountType = json['AccountType'] as String?
  ..IFSCCode = json['IFSCCode'] as String?
  ..ReferenceId = json['ReferenceId'] as String?
  ..AccountName = json['AccountName'] as String?;

Map<String, dynamic> _$BankDetailsToJson(BankDetails instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'BankName': instance.BankName,
      'BranchName': instance.BranchName,
      'AccountNo': instance.AccountNo,
      'AccountType': instance.AccountType,
      'IFSCCode': instance.IFSCCode,
      'ReferenceId': instance.ReferenceId,
      'AccountName': instance.AccountName,
    };

ScreenRights _$ScreenRightsFromJson(Map<String, dynamic> json) => ScreenRights()
  ..ScreenRightsId = json['ScreenRightsId'] as String?
  ..Name = json['Name'] as String?
  ..ScreenId = json['ScreenId'] as String?
  ..ModuleId = json['ModuleId'] as String?
  ..RightCode = json['RightCode'] as String?
  ..IsDelete = json['IsDelete'] as bool?
  ..BranchId = json['BranchId'] as String?
  ..TenantId = json['TenantId'] as String?;

Map<String, dynamic> _$ScreenRightsToJson(ScreenRights instance) =>
    <String, dynamic>{
      'ScreenRightsId': instance.ScreenRightsId,
      'Name': instance.Name,
      'ScreenId': instance.ScreenId,
      'ModuleId': instance.ModuleId,
      'RightCode': instance.RightCode,
      'IsDelete': instance.IsDelete,
      'BranchId': instance.BranchId,
      'TenantId': instance.TenantId,
    };

NumberFormatBM _$NumberFormatBMFromJson(Map<String, dynamic> json) =>
    NumberFormatBM()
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
      ..Name = json['Name'] as String?
      ..Prefix = json['Prefix'] as String?
      ..StartingNo = json['StartingNo'] as int?
      ..BranchId = json['BranchId'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..CategoryId = json['CategoryId'] as String?
      ..SubCategoryId = json['SubCategoryId'] as String?
      ..NextNumber = json['NextNumber'] as int?
      ..Padding = json['Padding'] as int?
      ..IsDisable = json['IsDisable'] as bool?
      ..ResetOn = json['ResetOn'] as String?
      ..NextResetDate = json['NextResetDate'] == null
          ? null
          : DateTime.parse(json['NextResetDate'] as String)
      ..LastResetOn = json['LastResetOn'] == null
          ? null
          : DateTime.parse(json['LastResetOn'] as String)
      ..BranchLocationId = json['BranchLocationId'] as String?;

Map<String, dynamic> _$NumberFormatBMToJson(NumberFormatBM instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'Name': instance.Name,
      'Prefix': instance.Prefix,
      'StartingNo': instance.StartingNo,
      'BranchId': instance.BranchId,
      'ProductLineId': instance.ProductLineId,
      'CategoryId': instance.CategoryId,
      'SubCategoryId': instance.SubCategoryId,
      'NextNumber': instance.NextNumber,
      'Padding': instance.Padding,
      'IsDisable': instance.IsDisable,
      'ResetOn': instance.ResetOn,
      'NextResetDate': instance.NextResetDate?.toIso8601String(),
      'LastResetOn': instance.LastResetOn?.toIso8601String(),
      'BranchLocationId': instance.BranchLocationId,
    };

TicketResult _$TicketResultFromJson(Map<String, dynamic> json) => TicketResult()
  ..Id = json['Id'] as String?
  ..TicketPrefix = json['TicketPrefix'] as String?
  ..TicketNo = json['TicketNo'] as int?
  ..TicketPrefixNo = json['TicketPrefixNo'] as String?
  ..ProductLineId = json['ProductLineId'] as String?;

Map<String, dynamic> _$TicketResultToJson(TicketResult instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'TicketPrefix': instance.TicketPrefix,
      'TicketNo': instance.TicketNo,
      'TicketPrefixNo': instance.TicketPrefixNo,
      'ProductLineId': instance.ProductLineId,
    };

OrderComplaintList _$OrderComplaintListFromJson(Map<String, dynamic> json) =>
    OrderComplaintList()
      ..OrderID = json['OrderID'] as String?
      ..EntityID = json['EntityID'] as String?
      ..OrderNo = json['OrderNo'] as String?
      ..CustomerName = json['CustomerName'] as String?
      ..Date = json['Date'] as String?
      ..ProductName = json['ProductName'] as String?
      ..FullAddress = json['FullAddress'] as String?
      ..ContactNo = json['ContactNo'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..Country = json['Country'] as String?
      ..State = json['State'] as String?
      ..City = json['City'] as String?
      ..District = json['District'] as String?
      ..Taluka = json['Taluka'] as String?
      ..Address1 = json['Address1'] as String?
      ..Address2 = json['Address2'] as String?
      ..Zipcode = json['Zipcode'] as String?;

Map<String, dynamic> _$OrderComplaintListToJson(OrderComplaintList instance) =>
    <String, dynamic>{
      'OrderID': instance.OrderID,
      'EntityID': instance.EntityID,
      'OrderNo': instance.OrderNo,
      'CustomerName': instance.CustomerName,
      'Date': instance.Date,
      'ProductName': instance.ProductName,
      'FullAddress': instance.FullAddress,
      'ContactNo': instance.ContactNo,
      'ProductLineId': instance.ProductLineId,
      'Country': instance.Country,
      'State': instance.State,
      'City': instance.City,
      'District': instance.District,
      'Taluka': instance.Taluka,
      'Address1': instance.Address1,
      'Address2': instance.Address2,
      'Zipcode': instance.Zipcode,
    };

DocumentSearch _$DocumentSearchFromJson(Map<String, dynamic> json) =>
    DocumentSearch()
      ..ReferenceId = json['ReferenceId'] as String?
      ..PageType = json['PageType'] as String?
      ..ParentId = json['ParentId'] as String?
      ..SearchValue = json['SearchValue'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..DocumentTypeId = json['DocumentTypeId'] as String?
      ..IsInnerFolder = json['IsInnerFolder'] as bool?
      ..Type = json['Type'] as String?
      ..TenantId = json['TenantId'] as String?;

Map<String, dynamic> _$DocumentSearchToJson(DocumentSearch instance) =>
    <String, dynamic>{
      'ReferenceId': instance.ReferenceId,
      'PageType': instance.PageType,
      'ParentId': instance.ParentId,
      'SearchValue': instance.SearchValue,
      'ProductLineId': instance.ProductLineId,
      'DocumentTypeId': instance.DocumentTypeId,
      'IsInnerFolder': instance.IsInnerFolder,
      'Type': instance.Type,
      'TenantId': instance.TenantId,
    };

DPRList _$DPRListFromJson(Map<String, dynamic> json) => DPRList()
  ..RowCount = json['RowCount'] as int?
  ..Id = json['Id'] as String?
  ..Date = json['Date'] == null ? null : DateTime.parse(json['Date'] as String)
  ..FilledBy = json['FilledBy'] as String?
  ..OrderNo = json['OrderNo'] as String?
  ..orderNoForMobile = json['orderNoForMobile'] as String?
  ..CheckInLocation = json['CheckInLocation'] as String?
  ..CheckOutLocation = json['CheckOutLocation'] as String?
  ..DateString = json['DateString'] as String?
  ..DateTimeString = json['DateTimeString'] as String?
  ..CheckinLongitude = (json['CheckinLongitude'] as num?)?.toDouble()
  ..CheckoutLatitude = (json['CheckoutLatitude'] as num?)?.toDouble()
  ..CheckinLatitude = (json['CheckinLatitude'] as num?)?.toDouble()
  ..CheckoutLongitude = (json['CheckoutLongitude'] as num?)?.toDouble()
  ..CheckInDate = json['CheckInDate'] == null
      ? null
      : DateTime.parse(json['CheckInDate'] as String)
  ..CheckOutDate = json['CheckOutDate'] == null
      ? null
      : DateTime.parse(json['CheckOutDate'] as String)
  ..Comments = json['Comments'] as String?
  ..ProjectTitle = json['ProjectTitle'] as String?;

Map<String, dynamic> _$DPRListToJson(DPRList instance) => <String, dynamic>{
      'RowCount': instance.RowCount,
      'Id': instance.Id,
      'Date': instance.Date?.toIso8601String(),
      'FilledBy': instance.FilledBy,
      'OrderNo': instance.OrderNo,
      'orderNoForMobile': instance.orderNoForMobile,
      'CheckInLocation': instance.CheckInLocation,
      'CheckOutLocation': instance.CheckOutLocation,
      'DateString': instance.DateString,
      'DateTimeString': instance.DateTimeString,
      'CheckinLongitude': instance.CheckinLongitude,
      'CheckoutLatitude': instance.CheckoutLatitude,
      'CheckinLatitude': instance.CheckinLatitude,
      'CheckoutLongitude': instance.CheckoutLongitude,
      'CheckInDate': instance.CheckInDate?.toIso8601String(),
      'CheckOutDate': instance.CheckOutDate?.toIso8601String(),
      'Comments': instance.Comments,
      'ProjectTitle': instance.ProjectTitle,
    };

DPRSearch _$DPRSearchFromJson(Map<String, dynamic> json) => DPRSearch()
  ..draw = json['draw'] as String
  ..length = json['length'] as int
  ..start = json['start'] as int
  ..Search = json['Search'] as String?
  ..PlId = json['PlId'] as String?
  ..FromDate = json['FromDate'] == null
      ? null
      : DateTime.parse(json['FromDate'] as String)
  ..ToDate =
      json['ToDate'] == null ? null : DateTime.parse(json['ToDate'] as String)
  ..FilledBy = json['FilledBy'] as String?
  ..OrderId = json['OrderId'] as String?
  ..BranchId = json['BranchId'] as String?
  ..AdditionalField = (json['AdditionalField'] as List<dynamic>?)
      ?.map(
          (e) => ViewAdditinalFieldDetails.fromJson(e as Map<String, dynamic>))
      .toList()
  ..IsFromMobileAPP = json['IsFromMobileAPP'] as bool?
  ..CommonSearch = json['CommonSearch'] as String?
  ..QuickSearch = json['QuickSearch'] as String;

Map<String, dynamic> _$DPRSearchToJson(DPRSearch instance) => <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'FromDate': instance.FromDate?.toIso8601String(),
      'ToDate': instance.ToDate?.toIso8601String(),
      'FilledBy': instance.FilledBy,
      'OrderId': instance.OrderId,
      'BranchId': instance.BranchId,
      'AdditionalField': instance.AdditionalField,
      'IsFromMobileAPP': instance.IsFromMobileAPP,
      'CommonSearch': instance.CommonSearch,
      'QuickSearch': instance.QuickSearch,
    };

UserList _$UserListFromJson(Map<String, dynamic> json) => UserList()
  ..RowCount = json['RowCount'] as int?
  ..UserId = json['UserId'] as String?
  ..FirstName = json['FirstName'] as String?
  ..LastName = json['LastName'] as String?
  ..PhoneNumber = json['PhoneNumber'] as String?
  ..Email = json['Email'] as String?
  ..Address = json['Address'] as String?
  ..UserName = json['UserName'] as String?
  ..Role = json['Role'] as String?
  ..IsActive = json['IsActive'] as bool?
  ..EmployeeNo = json['EmployeeNo'] as String?
  ..CreatedDate = json['CreatedDate'] == null
      ? null
      : DateTime.parse(json['CreatedDate'] as String)
  ..EmpNo = json['EmpNo'] as String?
  ..RoleID = json['RoleID'] as String?
  ..Name = json['Name'] as String?
  ..Id = json['Id'] as String?
  ..TenantId = json['TenantId'] as String?;

Map<String, dynamic> _$UserListToJson(UserList instance) => <String, dynamic>{
      'RowCount': instance.RowCount,
      'UserId': instance.UserId,
      'FirstName': instance.FirstName,
      'LastName': instance.LastName,
      'PhoneNumber': instance.PhoneNumber,
      'Email': instance.Email,
      'Address': instance.Address,
      'UserName': instance.UserName,
      'Role': instance.Role,
      'IsActive': instance.IsActive,
      'EmployeeNo': instance.EmployeeNo,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'EmpNo': instance.EmpNo,
      'RoleID': instance.RoleID,
      'Name': instance.Name,
      'Id': instance.Id,
      'TenantId': instance.TenantId,
    };

DPR _$DPRFromJson(Map<String, dynamic> json) => DPR()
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
  ..OrderId = json['OrderId'] as String?
  ..FilledBy = json['FilledBy'] as String?
  ..Date = json['Date'] == null ? null : DateTime.parse(json['Date'] as String)
  ..Comments = json['Comments'] as String?
  ..NextDayPlanning = json['NextDayPlanning'] as String?
  ..CheckInDate = json['CheckInDate'] == null
      ? null
      : DateTime.parse(json['CheckInDate'] as String)
  ..CheckOutDate = json['CheckOutDate'] == null
      ? null
      : DateTime.parse(json['CheckOutDate'] as String)
  ..CheckInLocation = json['CheckInLocation'] as String?
  ..CheckOutLocation = json['CheckOutLocation'] as String?
  ..CheckinLatitude = (json['CheckinLatitude'] as num?)?.toDouble()
  ..CheckinLongitude = (json['CheckinLongitude'] as num?)?.toDouble()
  ..CheckoutLatitude = (json['CheckoutLatitude'] as num?)?.toDouble()
  ..CheckoutLongitude = (json['CheckoutLongitude'] as num?)?.toDouble()
  ..BranchId = json['BranchId'] as String?
  ..OrderNo = json['OrderNo'] as String?
  ..checkinfromMobile = json['checkinfromMobile'] as bool?
  ..dPROrderProcessList = (json['dPROrderProcessList'] as List<dynamic>?)
      ?.map((e) => DPROrderProcessList.fromJson(e as Map<String, dynamic>))
      .toList();

Map<String, dynamic> _$DPRToJson(DPR instance) => <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'OrderId': instance.OrderId,
      'FilledBy': instance.FilledBy,
      'Date': instance.Date?.toIso8601String(),
      'Comments': instance.Comments,
      'NextDayPlanning': instance.NextDayPlanning,
      'CheckInDate': instance.CheckInDate?.toIso8601String(),
      'CheckOutDate': instance.CheckOutDate?.toIso8601String(),
      'CheckInLocation': instance.CheckInLocation,
      'CheckOutLocation': instance.CheckOutLocation,
      'CheckinLatitude': instance.CheckinLatitude,
      'CheckinLongitude': instance.CheckinLongitude,
      'CheckoutLatitude': instance.CheckoutLatitude,
      'CheckoutLongitude': instance.CheckoutLongitude,
      'BranchId': instance.BranchId,
      'OrderNo': instance.OrderNo,
      'checkinfromMobile': instance.checkinfromMobile,
      'dPROrderProcessList': instance.dPROrderProcessList,
    };

DPRListForEdit _$DPRListForEditFromJson(Map<String, dynamic> json) =>
    DPRListForEdit()
      ..Id = json['Id'] as String?
      ..OrderId = json['OrderId'] as String?
      ..Date =
          json['Date'] == null ? null : DateTime.parse(json['Date'] as String)
      ..FilledBy = json['FilledBy'] as String?
      ..OrderNo = json['OrderNo'] as String?
      ..CheckInLocation = json['CheckInLocation'] as String?
      ..CheckOutLocation = json['CheckOutLocation'] as String?
      ..Comments = json['Comments'] as String?
      ..NextDayPlanning = json['NextDayPlanning'] as String?
      ..CheckinLongitude = (json['CheckinLongitude'] as num?)?.toDouble()
      ..CheckoutLatitude = (json['CheckoutLatitude'] as num?)?.toDouble()
      ..CheckinLatitude = (json['CheckinLatitude'] as num?)?.toDouble()
      ..CheckoutLongitude = (json['CheckoutLongitude'] as num?)?.toDouble()
      ..CheckInDate = json['CheckInDate'] == null
          ? null
          : DateTime.parse(json['CheckInDate'] as String)
      ..CheckOutDate = json['CheckOutDate'] == null
          ? null
          : DateTime.parse(json['CheckOutDate'] as String);

Map<String, dynamic> _$DPRListForEditToJson(DPRListForEdit instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'OrderId': instance.OrderId,
      'Date': instance.Date?.toIso8601String(),
      'FilledBy': instance.FilledBy,
      'OrderNo': instance.OrderNo,
      'CheckInLocation': instance.CheckInLocation,
      'CheckOutLocation': instance.CheckOutLocation,
      'Comments': instance.Comments,
      'NextDayPlanning': instance.NextDayPlanning,
      'CheckinLongitude': instance.CheckinLongitude,
      'CheckoutLatitude': instance.CheckoutLatitude,
      'CheckinLatitude': instance.CheckinLatitude,
      'CheckoutLongitude': instance.CheckoutLongitude,
      'CheckInDate': instance.CheckInDate?.toIso8601String(),
      'CheckOutDate': instance.CheckOutDate?.toIso8601String(),
    };

ProjectList _$ProjectListFromJson(Map<String, dynamic> json) => ProjectList()
  ..RowCount = json['RowCount'] as int?
  ..Id = json['Id'] as String?
  ..OrderNo = json['OrderNo'] as String?
  ..BusinessName = json['BusinessName'] as String?
  ..OrderPrefixNo = json['OrderPrefixNo'] as String?
  ..ContactNo = json['ContactNo'] as String?
  ..ContactName = json['ContactName'] as String?
  ..City = json['City'] as String?
  ..ProductLineId = json['ProductLineId'] as String?
  ..CategoryId = json['CategoryId'] as String?
  ..SubCategoryId = json['SubCategoryId'] as String?
  ..EntityId = json['EntityId'] as String?
  ..Name = json['Name'] as String?;

Map<String, dynamic> _$ProjectListToJson(ProjectList instance) =>
    <String, dynamic>{
      'RowCount': instance.RowCount,
      'Id': instance.Id,
      'OrderNo': instance.OrderNo,
      'BusinessName': instance.BusinessName,
      'OrderPrefixNo': instance.OrderPrefixNo,
      'ContactNo': instance.ContactNo,
      'ContactName': instance.ContactName,
      'City': instance.City,
      'ProductLineId': instance.ProductLineId,
      'CategoryId': instance.CategoryId,
      'SubCategoryId': instance.SubCategoryId,
      'EntityId': instance.EntityId,
      'Name': instance.Name,
    };

OrderNoSearch _$OrderNoSearchFromJson(Map<String, dynamic> json) =>
    OrderNoSearch()
      ..draw = json['draw'] as String
      ..length = json['length'] as int
      ..start = json['start'] as int
      ..Search = json['Search'] as String?
      ..PlId = json['PlId'] as String?
      ..OrderNo = json['OrderNo'] as String?
      ..OrderType = json['OrderType'] as String?
      ..BranchId = json['BranchId'] as String?
      ..Id = json['Id'] as String?
      ..UserId = json['UserId'] as String?
      ..EntityId = json['EntityId'] as String?
      ..ProductLineId = json['ProductLineId'] as String?;

Map<String, dynamic> _$OrderNoSearchToJson(OrderNoSearch instance) =>
    <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'OrderNo': instance.OrderNo,
      'OrderType': instance.OrderType,
      'BranchId': instance.BranchId,
      'Id': instance.Id,
      'UserId': instance.UserId,
      'EntityId': instance.EntityId,
      'ProductLineId': instance.ProductLineId,
    };

ExpenseDetailsModel _$ExpenseDetailsModelFromJson(Map<String, dynamic> json) =>
    ExpenseDetailsModel()
      ..Id = json['Id'] as String?
      ..BranchId = json['BranchId'] as String?
      ..Quantity = (json['Quantity'] as num?)?.toDouble()
      ..Reference = json['Reference'] as String?
      ..Description = json['Description'] as String?
      ..CategoryName = json['CategoryName'] as String?
      ..PaymentTypeID = json['PaymentTypeID'] as String?
      ..ExpenseName = json['ExpenseName'] as String?
      ..Amount = (json['Amount'] as num?)?.toDouble()
      ..HeadName = json['HeadName'] as String?
      ..ExpenseDate = json['ExpenseDate'] == null
          ? null
          : DateTime.parse(json['ExpenseDate'] as String)
      ..ApprovedDate = json['ApprovedDate'] == null
          ? null
          : DateTime.parse(json['ApprovedDate'] as String)
      ..BillDate = json['BillDate'] == null
          ? null
          : DateTime.parse(json['BillDate'] as String)
      ..RequestedBy = json['RequestedBy'] as String?
      ..ApprovedAmount = (json['ApprovedAmount'] as num?)?.toDouble()
      ..ApprovedBy = json['ApprovedBy'] as String?
      ..ApproveDate = json['ApproveDate'] == null
          ? null
          : DateTime.parse(json['ApproveDate'] as String)
      ..ApprovedComment = json['ApprovedComment'] as String?
      ..Comments = json['Comments'] as String?
      ..Status = json['Status'] as bool?
      ..StatusName = json['StatusName'] as String?
      ..FileName = json['FileName'] as String?
      ..OriginalFileName = json['OriginalFileName'] as String?
      ..OrderId = json['OrderId'] as String?
      ..Project = json['Project'] as String?
      ..ExpenseCategory = json['ExpenseCategory'] as String?
      ..ExpenseCategoryId = json['ExpenseCategoryId'] as String?
      ..ParentCategoryId = json['ParentCategoryId'] as String?
      ..IsSubmitted = json['IsSubmitted'] as bool?
      ..AllowSave = json['AllowSave'] as bool?
      ..ExpenseLookupId = json['ExpenseLookupId'] as String?
      ..AccountHead = json['AccountHead'] as String?
      ..Rejectedby = json['Rejectedby'] as String?
      ..Balance = (json['Balance'] as num?)?.toDouble()
      ..Km = (json['Km'] as num?)?.toDouble()
      ..RatePerKm = (json['RatePerKm'] as num?)?.toDouble()
      ..CreatedBy = json['CreatedBy'] as String?
      ..OrderName = json['OrderName'] as String?
      ..TripName = json['TripName'] as String?
      ..TripId = json['TripId'] as String?
      ..ApprovedByName = json['ApprovedByName'] as String?
      ..BusinessId = json['BusinessId'] as String?
      ..RejectComment = json['RejectComment'] as String?
      ..PaymentTypeName = json['PaymentTypeName'] as String?
      ..ExpenseAccountId = json['ExpenseAccountId'] as String?
      ..ExpenseAccountName = json['ExpenseAccountName'] as String?
      ..ApprovalObjectId = json['ApprovalObjectId'] as String?
      ..PaymentAccountId = json['PaymentAccountId'] as String?
      ..PaymentAccountName = json['PaymentAccountName'] as String?
      ..EmployeeId = json['EmployeeId'] as String?
      ..LastApprovedAmount = (json['LastApprovedAmount'] as num?)?.toDouble()
      ..ExpensePrefix = json['ExpensePrefix'] as String?
      ..ParentCategoryName = json['ParentCategoryName'] as String?
      ..CreatedByName = json['CreatedByName'] as String?
      ..CreatedDate = json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String);

Map<String, dynamic> _$ExpenseDetailsModelToJson(
        ExpenseDetailsModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'BranchId': instance.BranchId,
      'Quantity': instance.Quantity,
      'Reference': instance.Reference,
      'Description': instance.Description,
      'CategoryName': instance.CategoryName,
      'PaymentTypeID': instance.PaymentTypeID,
      'ExpenseName': instance.ExpenseName,
      'Amount': instance.Amount,
      'HeadName': instance.HeadName,
      'ExpenseDate': instance.ExpenseDate?.toIso8601String(),
      'ApprovedDate': instance.ApprovedDate?.toIso8601String(),
      'BillDate': instance.BillDate?.toIso8601String(),
      'RequestedBy': instance.RequestedBy,
      'ApprovedAmount': instance.ApprovedAmount,
      'ApprovedBy': instance.ApprovedBy,
      'ApproveDate': instance.ApproveDate?.toIso8601String(),
      'ApprovedComment': instance.ApprovedComment,
      'Comments': instance.Comments,
      'Status': instance.Status,
      'StatusName': instance.StatusName,
      'FileName': instance.FileName,
      'OriginalFileName': instance.OriginalFileName,
      'OrderId': instance.OrderId,
      'Project': instance.Project,
      'ExpenseCategory': instance.ExpenseCategory,
      'ExpenseCategoryId': instance.ExpenseCategoryId,
      'ParentCategoryId': instance.ParentCategoryId,
      'IsSubmitted': instance.IsSubmitted,
      'AllowSave': instance.AllowSave,
      'ExpenseLookupId': instance.ExpenseLookupId,
      'AccountHead': instance.AccountHead,
      'Rejectedby': instance.Rejectedby,
      'Balance': instance.Balance,
      'Km': instance.Km,
      'RatePerKm': instance.RatePerKm,
      'CreatedBy': instance.CreatedBy,
      'OrderName': instance.OrderName,
      'TripName': instance.TripName,
      'TripId': instance.TripId,
      'ApprovedByName': instance.ApprovedByName,
      'BusinessId': instance.BusinessId,
      'RejectComment': instance.RejectComment,
      'PaymentTypeName': instance.PaymentTypeName,
      'ExpenseAccountId': instance.ExpenseAccountId,
      'ExpenseAccountName': instance.ExpenseAccountName,
      'ApprovalObjectId': instance.ApprovalObjectId,
      'PaymentAccountId': instance.PaymentAccountId,
      'PaymentAccountName': instance.PaymentAccountName,
      'EmployeeId': instance.EmployeeId,
      'LastApprovedAmount': instance.LastApprovedAmount,
      'ExpensePrefix': instance.ExpensePrefix,
      'ParentCategoryName': instance.ParentCategoryName,
      'CreatedByName': instance.CreatedByName,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
    };

DocumentDetailsModal _$DocumentDetailsModalFromJson(
        Map<String, dynamic> json) =>
    DocumentDetailsModal()
      ..Id = json['Id'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..UniqueDocumentName = json['UniqueDocumentName'] as String?
      ..DocumentName = json['DocumentName'] as String?
      ..DocumentTitle = json['DocumentTitle'] as String?
      ..DocumentType = json['DocumentType'] as String?
      ..src = json['src'] as String?;

Map<String, dynamic> _$DocumentDetailsModalToJson(
        DocumentDetailsModal instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'ReferenceId': instance.ReferenceId,
      'UniqueDocumentName': instance.UniqueDocumentName,
      'DocumentName': instance.DocumentName,
      'DocumentTitle': instance.DocumentTitle,
      'DocumentType': instance.DocumentType,
      'src': instance.src,
    };

ExpenseSearch _$ExpenseSearchFromJson(Map<String, dynamic> json) =>
    ExpenseSearch()
      ..draw = json['draw'] as String
      ..length = json['length'] as int
      ..start = json['start'] as int
      ..Search = json['Search'] as String?
      ..PlId = json['PlId'] as String?
      ..ExpenseName = json['ExpenseName'] as String?
      ..ExpenseCategory = json['ExpenseCategory'] as String?
      ..ExpenseBy = json['ExpenseBy'] as String?
      ..StartDate = json['StartDate'] == null
          ? null
          : DateTime.parse(json['StartDate'] as String)
      ..EndDate = json['EndDate'] == null
          ? null
          : DateTime.parse(json['EndDate'] as String)
      ..ReferenceId = json['ReferenceId'] as String?
      ..Type = json['Type'] as String?
      ..Status = json['Status'] as int?
      ..BranchId = json['BranchId'] as String?
      ..AdvancePaymentUserId = json['AdvancePaymentUserId'] as String?
      ..Trip = json['Trip'] as String?
      ..ProjectsCustomerOrderId = json['ProjectsCustomerOrderId'] as String?
      ..AprrovalComment = json['AprrovalComment'] as String?
      ..CommonSearch = json['CommonSearch'] as String?
      ..IsFromMobileAPP = json['IsFromMobileAPP'] as bool?
      ..PaymentStatus = json['PaymentStatus'] as bool?
      ..ApprovalWorkFlowId = json['ApprovalWorkFlowId'] as String?
      ..ApproveFromDate = json['ApproveFromDate'] == null
          ? null
          : DateTime.parse(json['ApproveFromDate'] as String)
      ..ApproveToDate = json['ApproveToDate'] == null
          ? null
          : DateTime.parse(json['ApproveToDate'] as String)
      ..ExpenseFor = json['ExpenseFor'] as String?
      ..ExpenseNo = json['ExpenseNo'] as String?;

Map<String, dynamic> _$ExpenseSearchToJson(ExpenseSearch instance) =>
    <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'ExpenseName': instance.ExpenseName,
      'ExpenseCategory': instance.ExpenseCategory,
      'ExpenseBy': instance.ExpenseBy,
      'StartDate': instance.StartDate?.toIso8601String(),
      'EndDate': instance.EndDate?.toIso8601String(),
      'ReferenceId': instance.ReferenceId,
      'Type': instance.Type,
      'Status': instance.Status,
      'BranchId': instance.BranchId,
      'AdvancePaymentUserId': instance.AdvancePaymentUserId,
      'Trip': instance.Trip,
      'ProjectsCustomerOrderId': instance.ProjectsCustomerOrderId,
      'AprrovalComment': instance.AprrovalComment,
      'CommonSearch': instance.CommonSearch,
      'IsFromMobileAPP': instance.IsFromMobileAPP,
      'PaymentStatus': instance.PaymentStatus,
      'ApprovalWorkFlowId': instance.ApprovalWorkFlowId,
      'ApproveFromDate': instance.ApproveFromDate?.toIso8601String(),
      'ApproveToDate': instance.ApproveToDate?.toIso8601String(),
      'ExpenseFor': instance.ExpenseFor,
      'ExpenseNo': instance.ExpenseNo,
    };

ExpenseViewModel _$ExpenseViewModelFromJson(Map<String, dynamic> json) =>
    ExpenseViewModel()
      ..RowCount = json['RowCount'] as int?
      ..Id = json['Id'] as String?
      ..ExpenseName = json['ExpenseName'] as String?
      ..Amount = (json['Amount'] as num?)?.toDouble()
      ..HeadName = json['HeadName'] as String?
      ..EDate =
          json['EDate'] == null ? null : DateTime.parse(json['EDate'] as String)
      ..RequestedBy = json['RequestedBy'] as String?
      ..ApprovedAmount = (json['ApprovedAmount'] as num?)?.toDouble()
      ..TotalApprovedAmount = (json['TotalApprovedAmount'] as num?)?.toDouble()
      ..TotalRejectedAmount = (json['TotalRejectedAmount'] as num?)?.toDouble()
      ..TotalPaidAmount = (json['TotalPaidAmount'] as num?)?.toDouble()
      ..TotalPendingAmount = (json['TotalPendingAmount'] as num?)?.toDouble()
      ..ApprovedBy = json['ApprovedBy'] as String?
      ..ApproveDate = json['ApproveDate'] == null
          ? null
          : DateTime.parse(json['ApproveDate'] as String)
      ..Status = json['Status'] as bool?
      ..FileName = json['FileName'] as String?
      ..OriginalFileName = json['OriginalFileName'] as String?
      ..OrderId = json['OrderId'] as String?
      ..Project = json['Project'] as String?
      ..ExpenseCategory = json['ExpenseCategory'] as String?
      ..ParentCategory = json['ParentCategory'] as String?
      ..Rejectedby = json['Rejectedby'] as String?
      ..TripName = json['TripName'] as String?
      ..TripId = json['TripId'] as String?
      ..CreatedDate = json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String)
      ..ProjectsCustomerOrderId = json['ProjectsCustomerOrderId'] as String?
      ..ExpenseTotal = (json['ExpenseTotal'] as num?)?.toDouble()
      ..PaymentMode = json['PaymentMode'] as String?
      ..PaymentType = json['PaymentType'] as String?
      ..ImgCount = json['ImgCount'] as int?
      ..ApprovedComment = json['ApprovedComment'] as String?
      ..Comments = json['Comments'] as String?
      ..NewExpenseDate = json['NewExpenseDate'] == null
          ? null
          : DateTime.parse(json['NewExpenseDate'] as String)
      ..ExpenseDate = json['ExpenseDate'] as String?
      ..ApprovedDate = json['ApprovedDate'] as String?
      ..Balance = (json['Balance'] as num?)?.toDouble()
      ..Quantity = (json['Quantity'] as num?)?.toDouble()
      ..CreatedBy = json['CreatedBy'] as String?
      ..OrderName = json['OrderName'] as String?
      ..CustomerOrderName = json['CustomerOrderName'] as String?
      ..Description = json['Description'] as String?
      ..IsAuthorized = json['IsAuthorized'] as bool?
      ..WorkFlowId = json['WorkFlowId'] as String?
      ..TotalApprovalCount = json['TotalApprovalCount'] as int?
      ..isExpenseStatusChange = json['isExpenseStatusChange'] as String?
      ..IsApprovedByParent = json['IsApprovedByParent'] as String?
      ..StatusName = json['StatusName'] as String?
      ..ReportingManagerId = json['ReportingManagerId'] as String?
      ..CurrencySign = json['CurrencySign'] as String?
      ..CurrencyName = json['CurrencyName'] as String?
      ..SettledAmount = (json['SettledAmount'] as num?)?.toDouble()
      ..PaymentStatus = json['PaymentStatus'] as bool?
      ..ApprovalDate = json['ApprovalDate'] == null
          ? null
          : DateTime.parse(json['ApprovalDate'] as String)
      ..ApprovedDates = json['ApprovedDates'] as String?
      ..EmployeeId = json['EmployeeId'] as String?
      ..ApprovalStatusHistory = json['ApprovalStatusHistory'] as String?
      ..ApprovedAmountHistory = json['ApprovedAmountHistory'] as String?
      ..Reference = json['Reference'] as String?
      ..TotalBalanceAmount = (json['TotalBalanceAmount'] as num?)?.toDouble()
      ..RejectedComment = json['RejectedComment'] as String?
      ..SendBackComment = json['SendBackComment'] as String?
      ..Km = (json['Km'] as num?)?.toDouble()
      ..RatePerKm = (json['RatePerKm'] as num?)?.toDouble()
      ..TotaSendBackAmount = (json['TotaSendBackAmount'] as num?)?.toDouble()
      ..ResubmmittedByNames = json['ResubmmittedByNames'] as String?
      ..CreateDate = json['CreateDate'] as String?
      ..ExpenseType = json['ExpenseType'] as String?
      ..ExpensePrefix = json['ExpensePrefix'] as String?
      ..ProjectTitle = json['ProjectTitle'] as String?;

Map<String, dynamic> _$ExpenseViewModelToJson(ExpenseViewModel instance) =>
    <String, dynamic>{
      'RowCount': instance.RowCount,
      'Id': instance.Id,
      'ExpenseName': instance.ExpenseName,
      'Amount': instance.Amount,
      'HeadName': instance.HeadName,
      'EDate': instance.EDate?.toIso8601String(),
      'RequestedBy': instance.RequestedBy,
      'ApprovedAmount': instance.ApprovedAmount,
      'TotalApprovedAmount': instance.TotalApprovedAmount,
      'TotalRejectedAmount': instance.TotalRejectedAmount,
      'TotalPaidAmount': instance.TotalPaidAmount,
      'TotalPendingAmount': instance.TotalPendingAmount,
      'ApprovedBy': instance.ApprovedBy,
      'ApproveDate': instance.ApproveDate?.toIso8601String(),
      'Status': instance.Status,
      'FileName': instance.FileName,
      'OriginalFileName': instance.OriginalFileName,
      'OrderId': instance.OrderId,
      'Project': instance.Project,
      'ExpenseCategory': instance.ExpenseCategory,
      'ParentCategory': instance.ParentCategory,
      'Rejectedby': instance.Rejectedby,
      'TripName': instance.TripName,
      'TripId': instance.TripId,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'ProjectsCustomerOrderId': instance.ProjectsCustomerOrderId,
      'ExpenseTotal': instance.ExpenseTotal,
      'PaymentMode': instance.PaymentMode,
      'PaymentType': instance.PaymentType,
      'ImgCount': instance.ImgCount,
      'ApprovedComment': instance.ApprovedComment,
      'Comments': instance.Comments,
      'NewExpenseDate': instance.NewExpenseDate?.toIso8601String(),
      'ExpenseDate': instance.ExpenseDate,
      'ApprovedDate': instance.ApprovedDate,
      'Balance': instance.Balance,
      'Quantity': instance.Quantity,
      'CreatedBy': instance.CreatedBy,
      'OrderName': instance.OrderName,
      'CustomerOrderName': instance.CustomerOrderName,
      'Description': instance.Description,
      'IsAuthorized': instance.IsAuthorized,
      'WorkFlowId': instance.WorkFlowId,
      'TotalApprovalCount': instance.TotalApprovalCount,
      'isExpenseStatusChange': instance.isExpenseStatusChange,
      'IsApprovedByParent': instance.IsApprovedByParent,
      'StatusName': instance.StatusName,
      'ReportingManagerId': instance.ReportingManagerId,
      'CurrencySign': instance.CurrencySign,
      'CurrencyName': instance.CurrencyName,
      'SettledAmount': instance.SettledAmount,
      'PaymentStatus': instance.PaymentStatus,
      'ApprovalDate': instance.ApprovalDate?.toIso8601String(),
      'ApprovedDates': instance.ApprovedDates,
      'EmployeeId': instance.EmployeeId,
      'ApprovalStatusHistory': instance.ApprovalStatusHistory,
      'ApprovedAmountHistory': instance.ApprovedAmountHistory,
      'Reference': instance.Reference,
      'TotalBalanceAmount': instance.TotalBalanceAmount,
      'RejectedComment': instance.RejectedComment,
      'SendBackComment': instance.SendBackComment,
      'Km': instance.Km,
      'RatePerKm': instance.RatePerKm,
      'TotaSendBackAmount': instance.TotaSendBackAmount,
      'ResubmmittedByNames': instance.ResubmmittedByNames,
      'CreateDate': instance.CreateDate,
      'ExpenseType': instance.ExpenseType,
      'ExpensePrefix': instance.ExpensePrefix,
      'ProjectTitle': instance.ProjectTitle,
    };

AdvancePaymentAmount _$AdvancePaymentAmountFromJson(
        Map<String, dynamic> json) =>
    AdvancePaymentAmount()
      ..ExpenseTotal = (json['ExpenseTotal'] as num?)?.toDouble()
      ..TotalApprovedAmount = (json['TotalApprovedAmount'] as num?)?.toDouble()
      ..TotalRejectedAmount = (json['TotalRejectedAmount'] as num?)?.toDouble()
      ..TotalPaidAmount = (json['TotalPaidAmount'] as num?)?.toDouble()
      ..TotalPendingAmount = (json['TotalPendingAmount'] as num?)?.toDouble()
      ..TotalBalanceAmount = (json['TotalBalanceAmount'] as num?)?.toDouble()
      ..ExpenseCount = json['ExpenseCount'] as int?;

Map<String, dynamic> _$AdvancePaymentAmountToJson(
        AdvancePaymentAmount instance) =>
    <String, dynamic>{
      'ExpenseTotal': instance.ExpenseTotal,
      'TotalApprovedAmount': instance.TotalApprovedAmount,
      'TotalRejectedAmount': instance.TotalRejectedAmount,
      'TotalPaidAmount': instance.TotalPaidAmount,
      'TotalPendingAmount': instance.TotalPendingAmount,
      'TotalBalanceAmount': instance.TotalBalanceAmount,
      'ExpenseCount': instance.ExpenseCount,
    };

StatusTypeModel _$StatusTypeModelFromJson(Map<String, dynamic> json) =>
    StatusTypeModel()
      ..ID = json['ID'] as String?
      ..Name = json['Name'] as String?;

Map<String, dynamic> _$StatusTypeModelToJson(StatusTypeModel instance) =>
    <String, dynamic>{
      'ID': instance.ID,
      'Name': instance.Name,
    };

JobList _$JobListFromJson(Map<String, dynamic> json) => JobList()
  ..RowCount = json['RowCount'] as int?
  ..Id = json['Id'] as String?
  ..AssignTo = json['AssignTo'] as String?
  ..CreatedBy = json['CreatedBy'] as String?
  ..CreatedDate1 = json['CreatedDate1'] == null
      ? null
      : DateTime.parse(json['CreatedDate1'] as String)
  ..AssignToId = json['AssignToId'] as String?
  ..JobDate =
      json['JobDate'] == null ? null : DateTime.parse(json['JobDate'] as String)
  ..Task = json['Task'] as String?
  ..TaskTime = (json['TaskTime'] as num?)?.toDouble()
  ..OrderType = json['OrderType'] as String?
  ..ImageCount = json['ImageCount'] as int?
  ..CheckInLocation = json['CheckInLocation'] as String?
  ..CheckOutLocation = json['CheckOutLocation'] as String?
  ..Comments = json['Comments'] as String?
  ..TaskCategory = json['TaskCategory'] as String?
  ..CheckIn =
      json['CheckIn'] == null ? null : DateTime.parse(json['CheckIn'] as String)
  ..CheckOut = json['CheckOut'] == null
      ? null
      : DateTime.parse(json['CheckOut'] as String)
  ..UserComments = json['UserComments'] as String?
  ..OrderPrefix = json['OrderPrefix'] as String?
  ..CompanyName = json['CompanyName'] as String?
  ..CustomerName = json['CustomerName'] as String?
  ..ContactNo = json['ContactNo'] as String?
  ..CustomerAddress = json['CustomerAddress'] as String?
  ..ReferenceId = json['ReferenceId'] as String?
  ..SurveyId = json['SurveyId'] as String?
  ..Status = json['Status'] as String?
  ..StatusName = json['StatusName'] as String?
  ..JDate = json['JDate'] as String?
  ..CompAddress = json['CompAddress'] as String?
  ..ContactName = json['ContactName'] as String?
  ..FeedBackCount = json['FeedBackCount'] as int?
  ..TemplateId = json['TemplateId'] as String?
  ..CheckinLatitude = (json['CheckinLatitude'] as num?)?.toDouble()
  ..CheckinLongitude = (json['CheckinLongitude'] as num?)?.toDouble()
  ..CheckoutLatitude = (json['CheckoutLatitude'] as num?)?.toDouble()
  ..CheckoutLongitude = (json['CheckoutLongitude'] as num?)?.toDouble()
  ..IsDelete = json['IsDelete'] as bool?
  ..IsTeam = json['IsTeam'] as bool?
  ..EndDate =
      json['EndDate'] == null ? null : DateTime.parse(json['EndDate'] as String)
  ..OrderProcessId = json['OrderProcessId'] as String?
  ..HistoryCount = json['HistoryCount'] as int?
  ..WBS = json['WBS'] as String?
  ..TaskPriority = json['TaskPriority'] as String?;

Map<String, dynamic> _$JobListToJson(JobList instance) => <String, dynamic>{
      'RowCount': instance.RowCount,
      'Id': instance.Id,
      'AssignTo': instance.AssignTo,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate1': instance.CreatedDate1?.toIso8601String(),
      'AssignToId': instance.AssignToId,
      'JobDate': instance.JobDate?.toIso8601String(),
      'Task': instance.Task,
      'TaskTime': instance.TaskTime,
      'OrderType': instance.OrderType,
      'ImageCount': instance.ImageCount,
      'CheckInLocation': instance.CheckInLocation,
      'CheckOutLocation': instance.CheckOutLocation,
      'Comments': instance.Comments,
      'TaskCategory': instance.TaskCategory,
      'CheckIn': instance.CheckIn?.toIso8601String(),
      'CheckOut': instance.CheckOut?.toIso8601String(),
      'UserComments': instance.UserComments,
      'OrderPrefix': instance.OrderPrefix,
      'CompanyName': instance.CompanyName,
      'CustomerName': instance.CustomerName,
      'ContactNo': instance.ContactNo,
      'CustomerAddress': instance.CustomerAddress,
      'ReferenceId': instance.ReferenceId,
      'SurveyId': instance.SurveyId,
      'Status': instance.Status,
      'StatusName': instance.StatusName,
      'JDate': instance.JDate,
      'CompAddress': instance.CompAddress,
      'ContactName': instance.ContactName,
      'FeedBackCount': instance.FeedBackCount,
      'TemplateId': instance.TemplateId,
      'CheckinLatitude': instance.CheckinLatitude,
      'CheckinLongitude': instance.CheckinLongitude,
      'CheckoutLatitude': instance.CheckoutLatitude,
      'CheckoutLongitude': instance.CheckoutLongitude,
      'IsDelete': instance.IsDelete,
      'IsTeam': instance.IsTeam,
      'EndDate': instance.EndDate?.toIso8601String(),
      'OrderProcessId': instance.OrderProcessId,
      'HistoryCount': instance.HistoryCount,
      'WBS': instance.WBS,
      'TaskPriority': instance.TaskPriority,
    };

JobSearch _$JobSearchFromJson(Map<String, dynamic> json) => JobSearch()
  ..draw = json['draw'] as String
  ..length = json['length'] as int
  ..start = json['start'] as int
  ..Search = json['Search'] as String?
  ..PlId = json['PlId'] as String?
  ..UserId = json['UserId'] as String?
  ..AssignBy = json['AssignBy'] as String?
  ..TaskCategoryId = json['TaskCategoryId'] as String?
  ..FromDate = json['FromDate'] == null
      ? null
      : DateTime.parse(json['FromDate'] as String)
  ..ToDate =
      json['ToDate'] == null ? null : DateTime.parse(json['ToDate'] as String)
  ..Status = json['Status'] as String?
  ..IsFromMobileAPP = json['IsFromMobileAPP'] as bool?
  ..CommonSearch = json['CommonSearch'] as String?
  ..CompletedDate = json['CompletedDate'] == null
      ? null
      : DateTime.parse(json['CompletedDate'] as String)
  ..CustomerName = json['CustomerName'] as String?
  ..OrderType = json['OrderType'] as String?
  ..OverDue = json['OverDue'] as bool?
  ..IsTeam = json['IsTeam'] as bool?
  ..Delayed = json['Delayed'] as bool?
  ..KBranchId = json['KBranchId'] as String?;

Map<String, dynamic> _$JobSearchToJson(JobSearch instance) => <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'UserId': instance.UserId,
      'AssignBy': instance.AssignBy,
      'TaskCategoryId': instance.TaskCategoryId,
      'FromDate': instance.FromDate?.toIso8601String(),
      'ToDate': instance.ToDate?.toIso8601String(),
      'Status': instance.Status,
      'IsFromMobileAPP': instance.IsFromMobileAPP,
      'CommonSearch': instance.CommonSearch,
      'CompletedDate': instance.CompletedDate?.toIso8601String(),
      'CustomerName': instance.CustomerName,
      'OrderType': instance.OrderType,
      'OverDue': instance.OverDue,
      'IsTeam': instance.IsTeam,
      'Delayed': instance.Delayed,
      'KBranchId': instance.KBranchId,
    };

TaskStatusViewModel _$TaskStatusViewModelFromJson(Map<String, dynamic> json) =>
    TaskStatusViewModel()
      ..Id = json['Id'] as String?
      ..IsDisable = json['IsDisable'] as bool?
      ..JobStatusId = json['JobStatusId'] as String?
      ..Name = json['Name'] as String?
      ..Order = json['Order'] as int?;

Map<String, dynamic> _$TaskStatusViewModelToJson(
        TaskStatusViewModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDisable': instance.IsDisable,
      'JobStatusId': instance.JobStatusId,
      'Name': instance.Name,
      'Order': instance.Order,
    };

TaskSearch _$TaskSearchFromJson(Map<String, dynamic> json) => TaskSearch()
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
  ..TaskCategoryId = json['TaskCategoryId'] as String?
  ..TenderId = json['TenderId'] as String?
  ..AssignTo = json['AssignTo'] as String?
  ..Status = json['Status'] as String?
  ..PageType = json['PageType'] as String?
  ..ProcessStatusId = json['ProcessStatusId'] as String?;

Map<String, dynamic> _$TaskSearchToJson(TaskSearch instance) =>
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
      'TaskCategoryId': instance.TaskCategoryId,
      'TenderId': instance.TenderId,
      'AssignTo': instance.AssignTo,
      'Status': instance.Status,
      'PageType': instance.PageType,
      'ProcessStatusId': instance.ProcessStatusId,
    };

TaskListModel _$TaskListModelFromJson(Map<String, dynamic> json) =>
    TaskListModel()
      ..RowCount = json['RowCount'] as int?
      ..Id = json['Id'] as String?
      ..AssignTo = json['AssignTo'] as String?
      ..TaskCategoryId = json['TaskCategoryId'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..AssignToName = json['AssignToName'] as String?
      ..Date =
          json['Date'] == null ? null : DateTime.parse(json['Date'] as String)
      ..StartDate = json['StartDate'] == null
          ? null
          : DateTime.parse(json['StartDate'] as String)
      ..EndDate = json['EndDate'] == null
          ? null
          : DateTime.parse(json['EndDate'] as String)
      ..TaskTime = (json['TaskTime'] as num?)?.toDouble()
      ..TaskDescription = json['TaskDescription'] as String?
      ..Status = json['Status'] as String?
      ..StatusName = json['StatusName'] as String?
      ..AMCServiceId = json['AMCServiceId'] as String?
      ..IsTeam = json['IsTeam'] as bool?
      ..TeamId = json['TeamId'] as String?
      ..CheckinLatitude = (json['CheckinLatitude'] as num?)?.toDouble()
      ..CheckinLongitude = (json['CheckinLongitude'] as num?)?.toDouble()
      ..CheckoutLatitude = (json['CheckoutLatitude'] as num?)?.toDouble()
      ..CheckoutLongitude = (json['CheckoutLongitude'] as num?)?.toDouble()
      ..CustomerName = json['CustomerName'] as String?
      ..EntityName = json['EntityName'] as String?
      ..UserComments = json['UserComments'] as String?
      ..Comments = json['Comments'] as String?
      ..OrderType = json['OrderType'] as String?
      ..OrderPrefix = json['OrderPrefix'] as String?
      ..OrderNo = json['OrderNo'] as int?
      ..AssignToList = (json['AssignToList'] as List<dynamic>?)
          ?.map((e) => e as String?)
          .toList()
      ..AssignData = (json['AssignData'] as List<dynamic>?)
          ?.map((e) => AssignList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..DateStr = json['DateStr'] as String?
      ..ProcessStatusId = json['ProcessStatusId'] as String?
      ..TaskCategory = json['TaskCategory'] as String?
      ..CheckIn = json['CheckIn'] == null
          ? null
          : DateTime.parse(json['CheckIn'] as String)
      ..CheckOut = json['CheckOut'] == null
          ? null
          : DateTime.parse(json['CheckOut'] as String)
      ..CheckInLocation = json['CheckInLocation'] as String?
      ..CheckOutLocation = json['CheckOutLocation'] as String?
      ..CompAddress = json['CompAddress'] as String?
      ..ContactName = json['ContactName'] as String?
      ..ContactNo = json['ContactNo'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..PageType = json['PageType'] as String?
      ..EmailId = json['EmailId'] as String?
      ..SurveyId = json['SurveyId'] as String?
      ..CreatedBy = json['CreatedBy'] as String?
      ..CreatedDate1 = json['CreatedDate1'] == null
          ? null
          : DateTime.parse(json['CreatedDate1'] as String)
      ..CreatedDate = json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String)
      ..AssignToId = json['AssignToId'] as String?
      ..JobDate = json['JobDate'] == null
          ? null
          : DateTime.parse(json['JobDate'] as String)
      ..Task = json['Task'] as String?
      ..CompanyName = json['CompanyName'] as String?
      ..CustomerAddress = json['CustomerAddress'] as String?
      ..JDate = json['JDate'] as String?
      ..FeedBackCount = json['FeedBackCount'] as int?
      ..OrderDate = json['OrderDate'] == null
          ? null
          : DateTime.parse(json['OrderDate'] as String)
      ..ComplaintOrderNo = json['ComplaintOrderNo'] as String?
      ..AlternateNo = json['AlternateNo'] as String?
      ..ProductLineName = json['ProductLineName'] as String?
      ..CategoryName = json['CategoryName'] as String?
      ..SubCategoryName = json['SubCategoryName'] as String?
      ..IsGeoLocationAvailable = json['IsGeoLocationAvailable'] as bool?
      ..JobSurveyDetails = (json['JobSurveyDetails'] as List<dynamic>?)
          ?.map((e) => jobSurveyDetails.fromJson(e as Map<String, dynamic>))
          .toList()
      ..AdditionalFieldData = (json['AdditionalFieldData'] as List<dynamic>?)
          ?.map((e) =>
              AdditionalFieldGroupModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ProcessStatusName = json['ProcessStatusName'] as String?
      ..HistoryCount = json['HistoryCount'] as int?
      ..CreatedById = json['CreatedById'] as String?
      ..WBS = json['WBS'] as String?
      ..QcInspectionId = json['QcInspectionId'] as String?
      ..VariantName = json['VariantName'] as String?
      ..InspectionQty = (json['InspectionQty'] as num?)?.toDouble()
      ..PassedQty = (json['PassedQty'] as num?)?.toDouble()
      ..FailedQty = (json['FailedQty'] as num?)?.toDouble()
      ..IsFromMobileAPP = json['IsFromMobileAPP'] as bool?
      ..IsActivity = json['IsActivity'] as bool?
      ..IsABreak = json['IsABreak'] as bool?
      ..IsCheckIn = json['IsCheckIn'] as bool?
      ..DiffCheckInOutInMinutes = json['DiffCheckInOutInMinutes'] as String?
      ..TaskPriority = json['TaskPriority'] as String?
      ..CompareDate = json['CompareDate'] == null
          ? null
          : DateTime.parse(json['CompareDate'] as String)
      ..CategoryId = json['CategoryId'] as String?
      ..SubCategoryId = json['SubCategoryId'] as String?
      ..TimeSheetId = json['TimeSheetId'] as String?
      ..CreatedByName = json['CreatedByName'] as String?
      ..JobSurveyCount = json['JobSurveyCount'] as int?;

Map<String, dynamic> _$TaskListModelToJson(TaskListModel instance) =>
    <String, dynamic>{
      'RowCount': instance.RowCount,
      'Id': instance.Id,
      'AssignTo': instance.AssignTo,
      'TaskCategoryId': instance.TaskCategoryId,
      'ReferenceId': instance.ReferenceId,
      'AssignToName': instance.AssignToName,
      'Date': instance.Date?.toIso8601String(),
      'StartDate': instance.StartDate?.toIso8601String(),
      'EndDate': instance.EndDate?.toIso8601String(),
      'TaskTime': instance.TaskTime,
      'TaskDescription': instance.TaskDescription,
      'Status': instance.Status,
      'StatusName': instance.StatusName,
      'AMCServiceId': instance.AMCServiceId,
      'IsTeam': instance.IsTeam,
      'TeamId': instance.TeamId,
      'CheckinLatitude': instance.CheckinLatitude,
      'CheckinLongitude': instance.CheckinLongitude,
      'CheckoutLatitude': instance.CheckoutLatitude,
      'CheckoutLongitude': instance.CheckoutLongitude,
      'CustomerName': instance.CustomerName,
      'EntityName': instance.EntityName,
      'UserComments': instance.UserComments,
      'Comments': instance.Comments,
      'OrderType': instance.OrderType,
      'OrderPrefix': instance.OrderPrefix,
      'OrderNo': instance.OrderNo,
      'AssignToList': instance.AssignToList,
      'AssignData': instance.AssignData,
      'DateStr': instance.DateStr,
      'ProcessStatusId': instance.ProcessStatusId,
      'TaskCategory': instance.TaskCategory,
      'CheckIn': instance.CheckIn?.toIso8601String(),
      'CheckOut': instance.CheckOut?.toIso8601String(),
      'CheckInLocation': instance.CheckInLocation,
      'CheckOutLocation': instance.CheckOutLocation,
      'CompAddress': instance.CompAddress,
      'ContactName': instance.ContactName,
      'ContactNo': instance.ContactNo,
      'ProductLineId': instance.ProductLineId,
      'PageType': instance.PageType,
      'EmailId': instance.EmailId,
      'SurveyId': instance.SurveyId,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate1': instance.CreatedDate1?.toIso8601String(),
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'AssignToId': instance.AssignToId,
      'JobDate': instance.JobDate?.toIso8601String(),
      'Task': instance.Task,
      'CompanyName': instance.CompanyName,
      'CustomerAddress': instance.CustomerAddress,
      'JDate': instance.JDate,
      'FeedBackCount': instance.FeedBackCount,
      'OrderDate': instance.OrderDate?.toIso8601String(),
      'ComplaintOrderNo': instance.ComplaintOrderNo,
      'AlternateNo': instance.AlternateNo,
      'ProductLineName': instance.ProductLineName,
      'CategoryName': instance.CategoryName,
      'SubCategoryName': instance.SubCategoryName,
      'IsGeoLocationAvailable': instance.IsGeoLocationAvailable,
      'JobSurveyDetails': instance.JobSurveyDetails,
      'AdditionalFieldData': instance.AdditionalFieldData,
      'ProcessStatusName': instance.ProcessStatusName,
      'HistoryCount': instance.HistoryCount,
      'CreatedById': instance.CreatedById,
      'WBS': instance.WBS,
      'QcInspectionId': instance.QcInspectionId,
      'VariantName': instance.VariantName,
      'InspectionQty': instance.InspectionQty,
      'PassedQty': instance.PassedQty,
      'FailedQty': instance.FailedQty,
      'IsFromMobileAPP': instance.IsFromMobileAPP,
      'IsActivity': instance.IsActivity,
      'IsABreak': instance.IsABreak,
      'IsCheckIn': instance.IsCheckIn,
      'DiffCheckInOutInMinutes': instance.DiffCheckInOutInMinutes,
      'TaskPriority': instance.TaskPriority,
      'CompareDate': instance.CompareDate?.toIso8601String(),
      'CategoryId': instance.CategoryId,
      'SubCategoryId': instance.SubCategoryId,
      'TimeSheetId': instance.TimeSheetId,
      'CreatedByName': instance.CreatedByName,
      'JobSurveyCount': instance.JobSurveyCount,
    };

TaskCommentsViewModal _$TaskCommentsViewModalFromJson(
        Map<String, dynamic> json) =>
    TaskCommentsViewModal()
      ..TaskId = json['TaskId'] as String?
      ..StatusId = json['StatusId'] as String?
      ..UpdatedDate = json['UpdatedDate'] == null
          ? null
          : DateTime.parse(json['UpdatedDate'] as String)
      ..Status = json['Status'] as String?
      ..Comments = json['Comments'] as String?
      ..UserName = json['UserName'] as String?
      ..UpdatedDatetring = json['UpdatedDatetring'] as String?;

Map<String, dynamic> _$TaskCommentsViewModalToJson(
        TaskCommentsViewModal instance) =>
    <String, dynamic>{
      'TaskId': instance.TaskId,
      'StatusId': instance.StatusId,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'Status': instance.Status,
      'Comments': instance.Comments,
      'UserName': instance.UserName,
      'UpdatedDatetring': instance.UpdatedDatetring,
    };

TaskScheduleViewModal _$TaskScheduleViewModalFromJson(
        Map<String, dynamic> json) =>
    TaskScheduleViewModal()
      ..ProcessStatusId = json['ProcessStatusId'] as String?
      ..Date =
          json['Date'] == null ? null : DateTime.parse(json['Date'] as String)
      ..Target = (json['Target'] as num?)?.toDouble()
      ..PortionId = json['PortionId'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..ActualTarget = (json['ActualTarget'] as num?)?.toDouble()
      ..Location = json['Location'] as String?
      ..Day = json['Day'] as String?
      ..Remark = json['Remark'] as String?
      ..UOM = json['UOM'] as String?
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
      ..CreatedByUser = json['CreatedByUser'] as String?
      ..UpdatedByUser = json['UpdatedByUser'] as String?;

Map<String, dynamic> _$TaskScheduleViewModalToJson(
        TaskScheduleViewModal instance) =>
    <String, dynamic>{
      'ProcessStatusId': instance.ProcessStatusId,
      'Date': instance.Date?.toIso8601String(),
      'Target': instance.Target,
      'PortionId': instance.PortionId,
      'ReferenceId': instance.ReferenceId,
      'ActualTarget': instance.ActualTarget,
      'Location': instance.Location,
      'Day': instance.Day,
      'Remark': instance.Remark,
      'UOM': instance.UOM,
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'CreatedByUser': instance.CreatedByUser,
      'UpdatedByUser': instance.UpdatedByUser,
    };

ScheduleViewModal _$ScheduleViewModalFromJson(Map<String, dynamic> json) =>
    ScheduleViewModal()
      ..ReferenceId = json['ReferenceId'] as String?
      ..ProcessStatusId = json['ProcessStatusId'] as String?
      ..ActualTarget = (json['ActualTarget'] as num?)?.toDouble()
      ..TaskDate = json['TaskDate'] == null
          ? null
          : DateTime.parse(json['TaskDate'] as String)
      ..Remark = json['Remark'] as String?
      ..UserId = json['UserId'] as String?
      ..UOM = json['UOM'] as String?
      ..Target = (json['Target'] as num?)?.toDouble();

Map<String, dynamic> _$ScheduleViewModalToJson(ScheduleViewModal instance) =>
    <String, dynamic>{
      'ReferenceId': instance.ReferenceId,
      'ProcessStatusId': instance.ProcessStatusId,
      'ActualTarget': instance.ActualTarget,
      'TaskDate': instance.TaskDate?.toIso8601String(),
      'Remark': instance.Remark,
      'UserId': instance.UserId,
      'UOM': instance.UOM,
      'Target': instance.Target,
    };

AssignList _$AssignListFromJson(Map<String, dynamic> json) => AssignList()
  ..Id = json['Id'] as String?
  ..UserName = json['UserName'] as String?
  ..ReferenceId = json['ReferenceId'] as String?
  ..AssignTo = json['AssignTo'] as String?;

Map<String, dynamic> _$AssignListToJson(AssignList instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'UserName': instance.UserName,
      'ReferenceId': instance.ReferenceId,
      'AssignTo': instance.AssignTo,
    };

jobSurveyDetails _$jobSurveyDetailsFromJson(Map<String, dynamic> json) =>
    jobSurveyDetails()
      ..Id = json['Id'] as String?
      ..SurveyName = json['SurveyName'] as String?
      ..Description = json['Description'] as String?;

Map<String, dynamic> _$jobSurveyDetailsToJson(jobSurveyDetails instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'SurveyName': instance.SurveyName,
      'Description': instance.Description,
    };

CreateTaskModel _$CreateTaskModelFromJson(Map<String, dynamic> json) =>
    CreateTaskModel()
      ..Id = json['Id'] as String?
      ..Role = json['Role'] as String?
      ..StatusId = json['StatusId'] as String?
      ..NewStatus = json['NewStatus'] as String?
      ..FeedBackCount = json['FeedBackCount'] as int?
      ..JobSurveyCount = json['JobSurveyCount'] as int?
      ..TaskIds =
          (json['TaskIds'] as List<dynamic>).map((e) => e as String).toList();

Map<String, dynamic> _$CreateTaskModelToJson(CreateTaskModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'Role': instance.Role,
      'StatusId': instance.StatusId,
      'NewStatus': instance.NewStatus,
      'FeedBackCount': instance.FeedBackCount,
      'JobSurveyCount': instance.JobSurveyCount,
      'TaskIds': instance.TaskIds,
    };

Task _$TaskFromJson(Map<String, dynamic> json) => Task()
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
  ..AssignBy = json['AssignBy'] as String?
  ..AssignTo = json['AssignTo'] as String?
  ..StartDate = json['StartDate'] == null
      ? null
      : DateTime.parse(json['StartDate'] as String)
  ..EndDate =
      json['EndDate'] == null ? null : DateTime.parse(json['EndDate'] as String)
  ..TaskTime = (json['TaskTime'] as num?)?.toDouble()
  ..TaskDescription = json['TaskDescription'] as String?
  ..Status = json['Status'] as String?
  ..TaskCategoryId = json['TaskCategoryId'] as String?
  ..ReferenceId = json['ReferenceId'] as String?
  ..BusinessId = json['BusinessId'] as String?
  ..ProcessStatusId = json['ProcessStatusId'] as String?
  ..AMCServiceId = json['AMCServiceId'] as String?
  ..TenantId = json['TenantId'] as String?
  ..CheckIn =
      json['CheckIn'] == null ? null : DateTime.parse(json['CheckIn'] as String)
  ..CheckOut = json['CheckOut'] == null
      ? null
      : DateTime.parse(json['CheckOut'] as String)
  ..CheckInLocation = json['CheckInLocation'] as String?
  ..CheckOutLocation = json['CheckOutLocation'] as String?
  ..CheckinLatitude = (json['CheckinLatitude'] as num?)?.toDouble()
  ..CheckinLongitude = (json['CheckinLongitude'] as num?)?.toDouble()
  ..CheckoutLatitude = (json['CheckoutLatitude'] as num?)?.toDouble()
  ..CheckoutLongitude = (json['CheckoutLongitude'] as num?)?.toDouble()
  ..UserComments = json['UserComments'] as String?
  ..IsTeam = json['IsTeam'] as bool?
  ..TeamId = json['TeamId'] as String?
  ..PortionId = json['PortionId'] as String?
  ..Location = json['Location'] as String?
  ..ParentTaskId = json['ParentTaskId'] as String?
  ..Comments = json['Comments'] as String?
  ..AssignToList =
      (json['AssignToList'] as List<dynamic>?)?.map((e) => e as String).toList()
  ..Duration = json['Duration'] as String?
  ..StatusName = json['StatusName'] as String?
  ..IsAMC = json['IsAMC'] as bool?
  ..IsLead = json['IsLead'] as bool?
  ..IsFromMobileAPP = json['IsFromMobileAPP'] as bool?
  ..ObjectType = json['ObjectType'] as String?
  ..ModuleStatusId = json['ModuleStatusId'] as String?
  ..QcInspectionId = json['QcInspectionId'] as String?
  ..OrderNo = json['OrderNo'] as String?
  ..TimeSheetId = json['TimeSheetId'] as String?
  ..TaskPriorityId = json['TaskPriorityId'] as String?;

Map<String, dynamic> _$TaskToJson(Task instance) => <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'AssignBy': instance.AssignBy,
      'AssignTo': instance.AssignTo,
      'StartDate': instance.StartDate?.toIso8601String(),
      'EndDate': instance.EndDate?.toIso8601String(),
      'TaskTime': instance.TaskTime,
      'TaskDescription': instance.TaskDescription,
      'Status': instance.Status,
      'TaskCategoryId': instance.TaskCategoryId,
      'ReferenceId': instance.ReferenceId,
      'BusinessId': instance.BusinessId,
      'ProcessStatusId': instance.ProcessStatusId,
      'AMCServiceId': instance.AMCServiceId,
      'TenantId': instance.TenantId,
      'CheckIn': instance.CheckIn?.toIso8601String(),
      'CheckOut': instance.CheckOut?.toIso8601String(),
      'CheckInLocation': instance.CheckInLocation,
      'CheckOutLocation': instance.CheckOutLocation,
      'CheckinLatitude': instance.CheckinLatitude,
      'CheckinLongitude': instance.CheckinLongitude,
      'CheckoutLatitude': instance.CheckoutLatitude,
      'CheckoutLongitude': instance.CheckoutLongitude,
      'UserComments': instance.UserComments,
      'IsTeam': instance.IsTeam,
      'TeamId': instance.TeamId,
      'PortionId': instance.PortionId,
      'Location': instance.Location,
      'ParentTaskId': instance.ParentTaskId,
      'Comments': instance.Comments,
      'AssignToList': instance.AssignToList,
      'Duration': instance.Duration,
      'StatusName': instance.StatusName,
      'IsAMC': instance.IsAMC,
      'IsLead': instance.IsLead,
      'IsFromMobileAPP': instance.IsFromMobileAPP,
      'ObjectType': instance.ObjectType,
      'ModuleStatusId': instance.ModuleStatusId,
      'QcInspectionId': instance.QcInspectionId,
      'OrderNo': instance.OrderNo,
      'TimeSheetId': instance.TimeSheetId,
      'TaskPriorityId': instance.TaskPriorityId,
    };

SurveyInformation _$SurveyInformationFromJson(Map<String, dynamic> json) =>
    SurveyInformation()
      ..SurveyId = json['SurveyId'] as String?
      ..SurveyName = json['SurveyName'] as String?
      ..QuestionList = (json['QuestionList'] as List<dynamic>?)
          ?.map((e) => QuestionDetails.fromJson(e as Map<String, dynamic>))
          .toList()
      ..GroupList = (json['GroupList'] as List<dynamic>?)
          ?.map((e) => GroupDetails.fromJson(e as Map<String, dynamic>))
          .toList()
      ..QcInspectionRequired = json['QcInspectionRequired'] as bool?
      ..QcInspectionProduct = json['QcInspectionProduct'] as String?
      ..QcInspectionId = json['QcInspectionId'] as String?
      ..InspectionQty = (json['InspectionQty'] as num?)?.toDouble()
      ..PassedQty = (json['PassedQty'] as num?)?.toDouble()
      ..FailedQty = (json['FailedQty'] as num?)?.toDouble();

Map<String, dynamic> _$SurveyInformationToJson(SurveyInformation instance) =>
    <String, dynamic>{
      'SurveyId': instance.SurveyId,
      'SurveyName': instance.SurveyName,
      'QuestionList': instance.QuestionList?.map((e) => e.toJson()).toList(),
      'GroupList': instance.GroupList?.map((e) => e.toJson()).toList(),
      'QcInspectionRequired': instance.QcInspectionRequired,
      'QcInspectionProduct': instance.QcInspectionProduct,
      'QcInspectionId': instance.QcInspectionId,
      'InspectionQty': instance.InspectionQty,
      'PassedQty': instance.PassedQty,
      'FailedQty': instance.FailedQty,
    };

QuestionDetails _$QuestionDetailsFromJson(Map<String, dynamic> json) =>
    QuestionDetails()
      ..Id = json['Id'] as String?
      ..SurveyId = json['SurveyId'] as String?
      ..SurveyName = json['SurveyName'] as String?
      ..SurveyDesc = json['SurveyDesc'] as String?
      ..SurveyToDesc = json['SurveyToDesc'] as String?
      ..SurveyToId = json['SurveyToId'] as String?
      ..QuestionId = json['QuestionId'] as String?
      ..QuestionText = json['QuestionText'] as String?
      ..QuestionType = json['QuestionType'] as int?
      ..GroupName = json['GroupName'] as String?
      ..QuestionTypeName = json['QuestionTypeName'] as String?
      ..Answer = json['Answer'] as String?
      ..IsSubmited = json['IsSubmited'] as bool?
      ..IsRequired = json['IsRequired'] as bool?
      ..IsTable = json['IsTable'] as bool?
      ..Options = json['Options'] as String?
      ..QuestionDesc = json['QuestionDesc'] as String?
      ..GroupParentId = json['GroupParentId'] as String?
      ..OrderNo = json['OrderNo'] as int?
      ..DefaultValues = json['DefaultValues'] as String?
      ..TotalTableRows = json['TotalTableRows'] as int?
      ..GroupOrder = json['GroupOrder'] as int?
      ..QuestionNo = json['QuestionNo'] as int?
      ..SubmittedId = json['SubmittedId'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..DocumentList = (json['DocumentList'] as List<dynamic>?)
          ?.map((e) => documentList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..Documents = (json['Documents'] as List<dynamic>?)
          ?.map((e) => Document.fromJson(e as Map<String, dynamic>))
          .toList()
      ..IsMandatory = json['IsMandatory'] as bool?
      ..IsShowOn = json['IsShowOn'] as bool?
      ..DependentQuestionId = json['DependentQuestionId'] as String?
      ..DependentQuestionAnswers = json['DependentQuestionAnswers'] as String?
      ..Description = json['Description'] as String?
      ..Template = json['Template'] as String?
      ..FormType = json['FormType'] as int?
      ..AdditionalField = json['AdditionalField'] as String?
      ..DependentQuestionList = (json['DependentQuestionList']
              as List<dynamic>?)
          ?.map((e) => QuestionViewModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..IsDisableAnswer = json['IsDisableAnswer'] as bool?
      ..JobTypeId = json['JobTypeId'] as String?
      ..JobSurveyId = json['JobSurveyId'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..CategoryId = json['CategoryId'] as String?
      ..SubCategoryId = json['SubCategoryId'] as String?
      ..IsAutoPassFailed = json['IsAutoPassFailed'] as bool?
      ..UOM = json['UOM'] as String?
      ..PassFrom = json['PassFrom'] as String?
      ..PassTo = json['PassTo'] as String?;

Map<String, dynamic> _$QuestionDetailsToJson(QuestionDetails instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'SurveyId': instance.SurveyId,
      'SurveyName': instance.SurveyName,
      'SurveyDesc': instance.SurveyDesc,
      'SurveyToDesc': instance.SurveyToDesc,
      'SurveyToId': instance.SurveyToId,
      'QuestionId': instance.QuestionId,
      'QuestionText': instance.QuestionText,
      'QuestionType': instance.QuestionType,
      'GroupName': instance.GroupName,
      'QuestionTypeName': instance.QuestionTypeName,
      'Answer': instance.Answer,
      'IsSubmited': instance.IsSubmited,
      'IsRequired': instance.IsRequired,
      'IsTable': instance.IsTable,
      'Options': instance.Options,
      'QuestionDesc': instance.QuestionDesc,
      'GroupParentId': instance.GroupParentId,
      'OrderNo': instance.OrderNo,
      'DefaultValues': instance.DefaultValues,
      'TotalTableRows': instance.TotalTableRows,
      'GroupOrder': instance.GroupOrder,
      'QuestionNo': instance.QuestionNo,
      'SubmittedId': instance.SubmittedId,
      'ReferenceId': instance.ReferenceId,
      'DocumentList': instance.DocumentList,
      'Documents': instance.Documents,
      'IsMandatory': instance.IsMandatory,
      'IsShowOn': instance.IsShowOn,
      'DependentQuestionId': instance.DependentQuestionId,
      'DependentQuestionAnswers': instance.DependentQuestionAnswers,
      'Description': instance.Description,
      'Template': instance.Template,
      'FormType': instance.FormType,
      'AdditionalField': instance.AdditionalField,
      'DependentQuestionList': instance.DependentQuestionList,
      'IsDisableAnswer': instance.IsDisableAnswer,
      'JobTypeId': instance.JobTypeId,
      'JobSurveyId': instance.JobSurveyId,
      'ProductLineId': instance.ProductLineId,
      'CategoryId': instance.CategoryId,
      'SubCategoryId': instance.SubCategoryId,
      'IsAutoPassFailed': instance.IsAutoPassFailed,
      'UOM': instance.UOM,
      'PassFrom': instance.PassFrom,
      'PassTo': instance.PassTo,
    };

GroupDetails _$GroupDetailsFromJson(Map<String, dynamic> json) => GroupDetails()
  ..GroupName = json['GroupName'] as String?
  ..GroupOrder = json['GroupOrder'] as int?
  ..QuestionList = (json['QuestionList'] as List<dynamic>?)
      ?.map((e) => QuestionDetails.fromJson(e as Map<String, dynamic>))
      .toList();

Map<String, dynamic> _$GroupDetailsToJson(GroupDetails instance) =>
    <String, dynamic>{
      'GroupName': instance.GroupName,
      'GroupOrder': instance.GroupOrder,
      'QuestionList': instance.QuestionList,
    };

documentList _$documentListFromJson(Map<String, dynamic> json) => documentList()
  ..Id = json['Id'] as String?
  ..UniqueImageName = json['UniqueImageName'] as String?
  ..DocumentName = json['DocumentName'] as String?
  ..DocumentTitle = json['DocumentTitle'] as String?
  ..DocumentType = json['DocumentType'] as String?
  ..DocumentTypeName = json['DocumentTypeName'] as String?
  ..ReferenceId = json['ReferenceId'] as String?
  ..UniqueDocumentName = json['UniqueDocumentName'] as String?
  ..DocumentTypeId = json['DocumentTypeId'] as String?
  ..UploadBy = json['UploadBy'] as String?
  ..ApprovedStatus = json['ApprovedStatus'] as String?
  ..Comment = json['Comment'] as String?
  ..ApprovedBy = json['ApprovedBy'] as String?
  ..ApprovedDate = json['ApprovedDate'] == null
      ? null
      : DateTime.parse(json['ApprovedDate'] as String)
  ..ApprovedDateString = json['ApprovedDateString'] as String?
  ..ClientComment = json['ClientComment'] as String?
  ..TypeofExtraDocument = json['TypeofExtraDocument'] as String?
  ..ImageType = json['ImageType'] as String?
  ..ImageDescription = json['ImageDescription'] as String?
  ..IsVideo = json['IsVideo'] as bool?
  ..ImageName = json['ImageName'] as String?
  ..OfflineId = json['OfflineId'] as String?
  ..QuestionId = json['QuestionId'] as String?
  ..FileSize = (json['FileSize'] as num?)?.toDouble()
  ..DocumentDescription = json['DocumentDescription'] as String?
  ..IsForCustomer = json['IsForCustomer'] as bool?
  ..IsForCustomerApprove = json['IsForCustomerApprove'] as bool?
  ..CustomerStatus = json['CustomerStatus'] as bool?
  ..CustomerComment = json['CustomerComment'] as String?
  ..ParentId = json['ParentId'] as String?
  ..ProcessStatusId = json['ProcessStatusId'] as String?
  ..CreatedBy = json['CreatedBy'] as String?
  ..CreatedDate = json['CreatedDate'] == null
      ? null
      : DateTime.parse(json['CreatedDate'] as String)
  ..AssignToUser = json['AssignToUser'] as String?
  ..DueDateString = json['DueDateString'] as String?
  ..CDate = json['CDate'] as String?
  ..CTime = json['CTime'] as String?
  ..FileInsideFolder = json['FileInsideFolder'] as int?
  ..OwnData = json['OwnData'] as bool?;

Map<String, dynamic> _$documentListToJson(documentList instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'UniqueImageName': instance.UniqueImageName,
      'DocumentName': instance.DocumentName,
      'DocumentTitle': instance.DocumentTitle,
      'DocumentType': instance.DocumentType,
      'DocumentTypeName': instance.DocumentTypeName,
      'ReferenceId': instance.ReferenceId,
      'UniqueDocumentName': instance.UniqueDocumentName,
      'DocumentTypeId': instance.DocumentTypeId,
      'UploadBy': instance.UploadBy,
      'ApprovedStatus': instance.ApprovedStatus,
      'Comment': instance.Comment,
      'ApprovedBy': instance.ApprovedBy,
      'ApprovedDate': instance.ApprovedDate?.toIso8601String(),
      'ApprovedDateString': instance.ApprovedDateString,
      'ClientComment': instance.ClientComment,
      'TypeofExtraDocument': instance.TypeofExtraDocument,
      'ImageType': instance.ImageType,
      'ImageDescription': instance.ImageDescription,
      'IsVideo': instance.IsVideo,
      'ImageName': instance.ImageName,
      'OfflineId': instance.OfflineId,
      'QuestionId': instance.QuestionId,
      'FileSize': instance.FileSize,
      'DocumentDescription': instance.DocumentDescription,
      'IsForCustomer': instance.IsForCustomer,
      'IsForCustomerApprove': instance.IsForCustomerApprove,
      'CustomerStatus': instance.CustomerStatus,
      'CustomerComment': instance.CustomerComment,
      'ParentId': instance.ParentId,
      'ProcessStatusId': instance.ProcessStatusId,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'AssignToUser': instance.AssignToUser,
      'DueDateString': instance.DueDateString,
      'CDate': instance.CDate,
      'CTime': instance.CTime,
      'FileInsideFolder': instance.FileInsideFolder,
      'OwnData': instance.OwnData,
    };

Document _$DocumentFromJson(Map<String, dynamic> json) => Document()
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
  ..DocumentName = json['DocumentName'] as String?
  ..DocumentTitle = json['DocumentTitle'] as String?
  ..DocumentType = json['DocumentType'] as String?
  ..ReferenceId = json['ReferenceId'] as String?
  ..BusinessId = json['BusinessId'] as String?
  ..UniqueDocumentName = json['UniqueDocumentName'] as String?
  ..DocumentTypeId = json['DocumentTypeId'] as String?
  ..Status = json['Status'] as bool?
  ..Comment = json['Comment'] as String?
  ..ApprovedBy = json['ApprovedBy'] as String?
  ..ApprovedDate = json['ApprovedDate'] == null
      ? null
      : DateTime.parse(json['ApprovedDate'] as String)
  ..ProcessStatusId = json['ProcessStatusId'] as String?
  ..VendorId = json['VendorId'] as String?
  ..TypeofExtraDocument = json['TypeofExtraDocument'] as String?
  ..DocumentDescription = json['DocumentDescription'] as String?
  ..IsForCustomer = json['IsForCustomer'] as bool?
  ..ParentId = json['ParentId'] as String?
  ..IsForCustomerApprove = json['IsForCustomerApprove'] as bool?
  ..CustomerStatus = json['CustomerStatus'] as bool?
  ..CustomerComment = json['CustomerComment'] as String?
  ..AssignTo = json['AssignTo'] as String?
  ..DueDate =
      json['DueDate'] == null ? null : DateTime.parse(json['DueDate'] as String)
  ..JobId = json['JobId'] as String?
  ..SurveyQuestionId = json['SurveyQuestionId'] as String?
  ..Extension = json['Extension'] as String?
  ..src = json['src'] as String?
  ..FilePath = json['FilePath'] as String?
  ..ToId = json['ToId'] as String?
  ..FromId = json['FromId'] as String?
  ..Subject = json['Subject'] as String?
  ..ClientName = json['ClientName'] as String?
  ..TemplateName = json['TemplateName'] as String?
  ..UploadedBy = json['UploadedBy'] as String?
  ..FileSize = (json['FileSize'] as num?)?.toDouble()
  ..ForApproval = json['ForApproval'] as bool?;

Map<String, dynamic> _$DocumentToJson(Document instance) => <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'DocumentName': instance.DocumentName,
      'DocumentTitle': instance.DocumentTitle,
      'DocumentType': instance.DocumentType,
      'ReferenceId': instance.ReferenceId,
      'BusinessId': instance.BusinessId,
      'UniqueDocumentName': instance.UniqueDocumentName,
      'DocumentTypeId': instance.DocumentTypeId,
      'Status': instance.Status,
      'Comment': instance.Comment,
      'ApprovedBy': instance.ApprovedBy,
      'ApprovedDate': instance.ApprovedDate?.toIso8601String(),
      'ProcessStatusId': instance.ProcessStatusId,
      'VendorId': instance.VendorId,
      'TypeofExtraDocument': instance.TypeofExtraDocument,
      'DocumentDescription': instance.DocumentDescription,
      'IsForCustomer': instance.IsForCustomer,
      'ParentId': instance.ParentId,
      'IsForCustomerApprove': instance.IsForCustomerApprove,
      'CustomerStatus': instance.CustomerStatus,
      'CustomerComment': instance.CustomerComment,
      'AssignTo': instance.AssignTo,
      'DueDate': instance.DueDate?.toIso8601String(),
      'JobId': instance.JobId,
      'SurveyQuestionId': instance.SurveyQuestionId,
      'Extension': instance.Extension,
      'src': instance.src,
      'FilePath': instance.FilePath,
      'ToId': instance.ToId,
      'FromId': instance.FromId,
      'Subject': instance.Subject,
      'ClientName': instance.ClientName,
      'TemplateName': instance.TemplateName,
      'UploadedBy': instance.UploadedBy,
      'FileSize': instance.FileSize,
      'ForApproval': instance.ForApproval,
    };

QuestionViewModel _$QuestionViewModelFromJson(Map<String, dynamic> json) =>
    QuestionViewModel()
      ..Id = json['Id'] as String?
      ..QuestionText = json['QuestionText'] as String?;

Map<String, dynamic> _$QuestionViewModelToJson(QuestionViewModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'QuestionText': instance.QuestionText,
    };

SurveyDetails _$SurveyDetailsFromJson(Map<String, dynamic> json) =>
    SurveyDetails()
      ..SurveyId = json['SurveyId'] as String?
      ..SurveyName = json['SurveyName'] as String?
      ..SurveyDesc = json['SurveyDesc'] as String?
      ..SurveyToDesc = json['SurveyToDesc'] as String?
      ..QuestList = (json['QuestList'] as List<dynamic>?)
          ?.map((e) => QuestionDetails.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$SurveyDetailsToJson(SurveyDetails instance) =>
    <String, dynamic>{
      'SurveyId': instance.SurveyId,
      'SurveyName': instance.SurveyName,
      'SurveyDesc': instance.SurveyDesc,
      'SurveyToDesc': instance.SurveyToDesc,
      'QuestList': instance.QuestList,
    };

SurveyAnswer _$SurveyAnswerFromJson(Map<String, dynamic> json) => SurveyAnswer()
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
  ..SurveyToId = json['SurveyToId'] as String?
  ..QuestionId = json['QuestionId'] as String?
  ..Answer = json['Answer'] as String?
  ..GuestId = json['GuestId'] as String?
  ..ReferenceId = json['ReferenceId'] as String?
  ..UserId = json['UserId'] as String?
  ..IsSubmited = json['IsSubmited'] as bool?
  ..FormId = json['FormId'] as String?
  ..SubmittedId = json['SubmittedId'] as String?
  ..MappedDate = json['MappedDate'] == null
      ? null
      : DateTime.parse(json['MappedDate'] as String)
  ..MappedBy = json['MappedBy'] as String?
  ..IsAutoPassFailed = json['IsAutoPassFailed'] as bool?
  ..QcInspectionType = json['QcInspectionType'] as String?;

Map<String, dynamic> _$SurveyAnswerToJson(SurveyAnswer instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'SurveyToId': instance.SurveyToId,
      'QuestionId': instance.QuestionId,
      'Answer': instance.Answer,
      'GuestId': instance.GuestId,
      'ReferenceId': instance.ReferenceId,
      'UserId': instance.UserId,
      'IsSubmited': instance.IsSubmited,
      'FormId': instance.FormId,
      'SubmittedId': instance.SubmittedId,
      'MappedDate': instance.MappedDate?.toIso8601String(),
      'MappedBy': instance.MappedBy,
      'IsAutoPassFailed': instance.IsAutoPassFailed,
      'QcInspectionType': instance.QcInspectionType,
    };

Images _$ImagesFromJson(Map<String, dynamic> json) => Images()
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
  ..ImageName = json['ImageName'] as String?
  ..ImageDescription = json['ImageDescription'] as String?
  ..ImageType = json['ImageType'] as String?
  ..ReferenceId = json['ReferenceId'] as String?
  ..BusinessId = json['BusinessId'] as String?
  ..UniqueImageName = json['UniqueImageName'] as String?
  ..DocumentTypeId = json['DocumentTypeId'] as String?
  ..IsVideo = json['IsVideo'] as bool?
  ..JobId = json['JobId'] as String?
  ..QuestionId = json['QuestionId'] as String?
  ..OfflineId = json['OfflineId'] as String?
  ..IsForCustomer = json['IsForCustomer'] as bool?;

Map<String, dynamic> _$ImagesToJson(Images instance) => <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'ImageName': instance.ImageName,
      'ImageDescription': instance.ImageDescription,
      'ImageType': instance.ImageType,
      'ReferenceId': instance.ReferenceId,
      'BusinessId': instance.BusinessId,
      'UniqueImageName': instance.UniqueImageName,
      'DocumentTypeId': instance.DocumentTypeId,
      'IsVideo': instance.IsVideo,
      'JobId': instance.JobId,
      'QuestionId': instance.QuestionId,
      'OfflineId': instance.OfflineId,
      'IsForCustomer': instance.IsForCustomer,
    };

ImageSearch _$ImageSearchFromJson(Map<String, dynamic> json) => ImageSearch()
  ..LeadId = json['LeadId'] as String?
  ..QuoteId = json['QuoteId'] as String?
  ..CustomerId = json['CustomerId'] as String?
  ..ReferenceId = json['ReferenceId'] as String?
  ..ConvertLeadId = json['ConvertLeadId'] as String?
  ..ConvertQuoteId = json['ConvertQuoteId'] as String?
  ..ConvertCOId = json['ConvertCOId'] as String?
  ..PageType = json['PageType'] as String?
  ..JobId = json['JobId'] as String?
  ..QuestionId = json['QuestionId'] as String?;

Map<String, dynamic> _$ImageSearchToJson(ImageSearch instance) =>
    <String, dynamic>{
      'LeadId': instance.LeadId,
      'QuoteId': instance.QuoteId,
      'CustomerId': instance.CustomerId,
      'ReferenceId': instance.ReferenceId,
      'ConvertLeadId': instance.ConvertLeadId,
      'ConvertQuoteId': instance.ConvertQuoteId,
      'ConvertCOId': instance.ConvertCOId,
      'PageType': instance.PageType,
      'JobId': instance.JobId,
      'QuestionId': instance.QuestionId,
    };

SurveyAnswerModel _$SurveyAnswerModelFromJson(Map<String, dynamic> json) =>
    SurveyAnswerModel()
      ..RowCount = json['RowCount'] as int?
      ..SurveyName = json['SurveyName'] as String?
      ..GuestId = json['GuestId'] as String?
      ..QuestionText = json['QuestionText'] as String?
      ..Answer = json['Answer'] as String?
      ..IsRequired = json['IsRequired'] as bool?
      ..OrderNo = json['OrderNo'] as int?
      ..QuestionNo = json['QuestionNo'] as int?
      ..TemplateId = json['TemplateId'] as String?
      ..QuestionId = json['QuestionId'] as String?
      ..JobId = json['JobId'] as String?
      ..QuestionType =
          $enumDecodeNullable(_$questionTypeEnumMap, json['QuestionType'])
      ..QuestionTypeName = json['QuestionTypeName'] as String?
      ..PassFrom = json['PassFrom'] as String?
      ..PassTo = json['PassTo'] as String?
      ..UOM = json['UOM'] as String?
      ..IsAutoPassFailed = json['IsAutoPassFailed'] as bool?
      ..DocumentList = (json['DocumentList'] as List<dynamic>?)
          ?.map((e) => documentList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..Documents = (json['Documents'] as List<dynamic>?)
          ?.map((e) => Document.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$SurveyAnswerModelToJson(SurveyAnswerModel instance) =>
    <String, dynamic>{
      'RowCount': instance.RowCount,
      'SurveyName': instance.SurveyName,
      'GuestId': instance.GuestId,
      'QuestionText': instance.QuestionText,
      'Answer': instance.Answer,
      'IsRequired': instance.IsRequired,
      'OrderNo': instance.OrderNo,
      'QuestionNo': instance.QuestionNo,
      'TemplateId': instance.TemplateId,
      'QuestionId': instance.QuestionId,
      'JobId': instance.JobId,
      'QuestionType': _$questionTypeEnumMap[instance.QuestionType],
      'QuestionTypeName': instance.QuestionTypeName,
      'PassFrom': instance.PassFrom,
      'PassTo': instance.PassTo,
      'UOM': instance.UOM,
      'IsAutoPassFailed': instance.IsAutoPassFailed,
      'DocumentList': instance.DocumentList?.map((e) => e.toJson()).toList(),
      'Documents': instance.Documents?.map((e) => e.toJson()).toList(),
    };

const _$questionTypeEnumMap = {
  questionType.ShortText: 'ShortText',
  questionType.Rating: 'Rating',
  questionType.LongText: 'LongText',
  questionType.Dropdown: 'Dropdown',
  questionType.Signature: 'Signature',
  questionType.label: 'label',
  questionType.Image: 'Image',
  questionType.SerialNo: 'SerialNo',
  questionType.SerialNoWithwarranty: 'SerialNoWithwarranty',
  questionType.DropdownwithMultiSelect: 'DropdownwithMultiSelect',
  questionType.FileUpload: 'FileUpload',
};

LeadFormsViewModel _$LeadFormsViewModelFromJson(Map<String, dynamic> json) =>
    LeadFormsViewModel()
      ..SurveyName = json['SurveyName'] as String?
      ..GuestId = json['GuestId'] as String?
      ..QuestionText = json['QuestionText'] as String?
      ..Answer = json['Answer'] as String?
      ..IsRequired = json['IsRequired'] as bool?
      ..QuestionType = json['QuestionType'] as int?
      ..TemplateId = json['TemplateId'] as String?
      ..OrderNo = json['OrderNo'] as int?
      ..QuestionNo = json['QuestionNo'] as int?
      ..QuestionId = json['QuestionId'] as String?
      ..JobId = json['JobId'] as String?
      ..OrderType = json['OrderType'] as String?;

Map<String, dynamic> _$LeadFormsViewModelToJson(LeadFormsViewModel instance) =>
    <String, dynamic>{
      'SurveyName': instance.SurveyName,
      'GuestId': instance.GuestId,
      'QuestionText': instance.QuestionText,
      'Answer': instance.Answer,
      'IsRequired': instance.IsRequired,
      'QuestionType': instance.QuestionType,
      'TemplateId': instance.TemplateId,
      'OrderNo': instance.OrderNo,
      'QuestionNo': instance.QuestionNo,
      'QuestionId': instance.QuestionId,
      'JobId': instance.JobId,
      'OrderType': instance.OrderType,
    };

ImageList _$ImageListFromJson(Map<String, dynamic> json) => ImageList()
  ..Id = json['Id'] as String?
  ..UniqueImageName = json['UniqueImageName'] as String?
  ..ImageName = json['ImageName'] as String
  ..ImageDescription = json['ImageDescription'] as String
  ..ImageType = json['ImageType'] as String
  ..ReferenceId = json['ReferenceId'] as String?
  ..IsVideo = json['IsVideo'] as bool?
  ..IsDelete = json['IsDelete'] as bool;

Map<String, dynamic> _$ImageListToJson(ImageList instance) => <String, dynamic>{
      'Id': instance.Id,
      'UniqueImageName': instance.UniqueImageName,
      'ImageName': instance.ImageName,
      'ImageDescription': instance.ImageDescription,
      'ImageType': instance.ImageType,
      'ReferenceId': instance.ReferenceId,
      'IsVideo': instance.IsVideo,
      'IsDelete': instance.IsDelete,
    };

DocumentViewModelList _$DocumentViewModelListFromJson(
        Map<String, dynamic> json) =>
    DocumentViewModelList()
      ..Ids = json['Ids'] as String?
      ..ID = json['ID'] as String?
      ..Modules = json['Modules'] as String?
      ..DocumentFor = json['DocumentFor'] as String?
      ..Name = json['Name'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..DocumentList = (json['DocumentList'] as List<dynamic>?)
          ?.map((e) => DocumentListVM.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ExtraDocumentList = (json['ExtraDocumentList'] as List<dynamic>?)
          ?.map((e) => DocumentListVM.fromJson(e as Map<String, dynamic>))
          .toList()
      ..IsVideo = json['IsVideo'] as bool?
      ..IsForCustomer = json['IsForCustomer'] as bool?;

Map<String, dynamic> _$DocumentViewModelListToJson(
        DocumentViewModelList instance) =>
    <String, dynamic>{
      'Ids': instance.Ids,
      'ID': instance.ID,
      'Modules': instance.Modules,
      'DocumentFor': instance.DocumentFor,
      'Name': instance.Name,
      'ProductLineId': instance.ProductLineId,
      'DocumentList': instance.DocumentList?.map((e) => e.toJson()).toList(),
      'ExtraDocumentList':
          instance.ExtraDocumentList?.map((e) => e.toJson()).toList(),
      'IsVideo': instance.IsVideo,
      'IsForCustomer': instance.IsForCustomer,
    };

DocumentViewList _$DocumentViewListFromJson(Map<String, dynamic> json) =>
    DocumentViewList()
      ..Id = json['Id'] as String?
      ..Modules = json['Modules'] as String
      ..ProductLineId = json['ProductLineId'] as String
      ..DocumentTypeId = json['DocumentTypeId'] as String;

Map<String, dynamic> _$DocumentViewListToJson(DocumentViewList instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'Modules': instance.Modules,
      'ProductLineId': instance.ProductLineId,
      'DocumentTypeId': instance.DocumentTypeId,
    };

DocumentListVM _$DocumentListVMFromJson(Map<String, dynamic> json) =>
    DocumentListVM()
      ..Id = json['Id'] as String?
      ..Name = json['Name'] as String?
      ..Type = json['Type'] as String?
      ..UniqueImageName = json['UniqueImageName'] as String?
      ..DocumentName = json['DocumentName'] as String?
      ..DocumentTitle = json['DocumentTitle'] as String?
      ..DocumentType = json['DocumentType'] as String?
      ..DocumentTypeName = json['DocumentTypeName'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..UniqueDocumentName = json['UniqueDocumentName'] as String?
      ..DocumentTypeId = json['DocumentTypeId'] as String?
      ..UploadBy = json['UploadBy'] as String?
      ..ApprovedStatus = json['ApprovedStatus'] as String?
      ..Comment = json['Comment'] as String?
      ..ApprovedBy = json['ApprovedBy'] as String?
      ..ApprovedDate = json['ApprovedDate'] == null
          ? null
          : DateTime.parse(json['ApprovedDate'] as String)
      ..ApprovedDateString = json['ApprovedDateString'] as String?
      ..ClientComment = json['ClientComment'] as String?
      ..TypeofExtraDocument = json['TypeofExtraDocument'] as String?
      ..ImageType = json['ImageType'] as String?
      ..ImageDescription = json['ImageDescription'] as String?
      ..IsVideo = json['IsVideo'] as bool?
      ..ImageName = json['ImageName'] as String?
      ..OfflineId = json['OfflineId'] as String?
      ..QuestionId = json['QuestionId'] as String?
      ..DocumentDescription = json['DocumentDescription'] as String?
      ..IsForCustomer = json['IsForCustomer'] as bool?
      ..IsForCustomerApprove = json['IsForCustomerApprove'] as bool?
      ..CustomerStatus = json['CustomerStatus'] as bool?
      ..CustomerComment = json['CustomerComment'] as String?
      ..ParentId = json['ParentId'] as String?
      ..ProcessStatusId = json['ProcessStatusId'] as String?
      ..CreatedBy = json['CreatedBy'] as String?
      ..CreatedDate = json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String)
      ..AssignToUser = json['AssignToUser'] as String?
      ..DueDateString = json['DueDateString'] as String?
      ..CDate = json['CDate'] as String?
      ..CTime = json['CTime'] as String?
      ..FileInsideFolder = json['FileInsideFolder'] as int?
      ..OwnData = json['OwnData'] as bool?
      ..Order = json['Order'] as int?
      ..LookupParentId = json['LookupParentId'] as String?
      ..LookupParentId = json['lookupParentId'] as String?;

Map<String, dynamic> _$DocumentListVMToJson(DocumentListVM instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'Name': instance.Name,
      'Type': instance.Type,
      'UniqueImageName': instance.UniqueImageName,
      'DocumentName': instance.DocumentName,
      'DocumentTitle': instance.DocumentTitle,
      'DocumentType': instance.DocumentType,
      'DocumentTypeName': instance.DocumentTypeName,
      'ReferenceId': instance.ReferenceId,
      'UniqueDocumentName': instance.UniqueDocumentName,
      'DocumentTypeId': instance.DocumentTypeId,
      'UploadBy': instance.UploadBy,
      'ApprovedStatus': instance.ApprovedStatus,
      'Comment': instance.Comment,
      'ApprovedBy': instance.ApprovedBy,
      'ApprovedDate': instance.ApprovedDate?.toIso8601String(),
      'ApprovedDateString': instance.ApprovedDateString,
      'ClientComment': instance.ClientComment,
      'TypeofExtraDocument': instance.TypeofExtraDocument,
      'ImageType': instance.ImageType,
      'ImageDescription': instance.ImageDescription,
      'IsVideo': instance.IsVideo,
      'ImageName': instance.ImageName,
      'OfflineId': instance.OfflineId,
      'QuestionId': instance.QuestionId,
      'DocumentDescription': instance.DocumentDescription,
      'IsForCustomer': instance.IsForCustomer,
      'IsForCustomerApprove': instance.IsForCustomerApprove,
      'CustomerStatus': instance.CustomerStatus,
      'CustomerComment': instance.CustomerComment,
      'ParentId': instance.ParentId,
      'ProcessStatusId': instance.ProcessStatusId,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'AssignToUser': instance.AssignToUser,
      'DueDateString': instance.DueDateString,
      'CDate': instance.CDate,
      'CTime': instance.CTime,
      'FileInsideFolder': instance.FileInsideFolder,
      'OwnData': instance.OwnData,
      'Order': instance.Order,
      'LookupParentId': instance.LookupParentId,
      'lookupParentId': instance.LookupParentId,
    };

OrderListModel _$OrderListModelFromJson(Map<String, dynamic> json) =>
    OrderListModel()
      ..RowCount = json['RowCount'] as int?
      ..CreatedBy = json['CreatedBy'] as String?
      ..CreditDays = json['CreditDays'] as String?
      ..PaymentTermId = json['PaymentTermId'] as String?
      ..TransportationTermId = json['TransportationTermId'] as String?
      ..CostingStatusName = json['CostingStatusName'] as String?
      ..BillNumber = json['BillNumber'] as String?
      ..Id = json['Id'] as String?
      ..LeadId = json['LeadId'] as String?
      ..OrderPrefix = json['OrderPrefix'] as String?
      ..OrderNo = json['OrderNo'] as int?
      ..EntityId = json['EntityId'] as String?
      ..OrderType = json['OrderType'] as String?
      ..ProductCategoryId = json['ProductCategoryId'] as String?
      ..BranchId = json['BranchId'] as String?
      ..ProcessStatusId = json['ProcessStatusId'] as String?
      ..CategoryId = json['CategoryId'] as String?
      ..SubCategoryId = json['SubCategoryId'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..EntityName = json['EntityName'] as String?
      ..CategoryName = json['CategoryName'] as String?
      ..StatusName = json['StatusName'] as String?
      ..ContactNo = json['ContactNo'] as String?
      ..EmailId = json['EmailId'] as String?
      ..ContactName = json['ContactName'] as String?
      ..CompanyName = json['CompanyName'] as String?
      ..CustomerName = json['CustomerName'] as String?
      ..Amount = (json['Amount'] as num?)?.toDouble()
      ..TotalAmount = (json['TotalAmount'] as num?)?.toDouble()
      ..POTotalAmount = (json['POTotalAmount'] as num?)?.toDouble()
      ..OrderSourceId = json['OrderSourceId'] as String?
      ..OrderOtherSource = json['OrderOtherSource'] as String?
      ..Salutation = json['Salutation'] as int?
      ..ConvertedOrderNo = json['ConvertedOrderNo'] as String?
      ..POTotalPaidAmount = (json['POTotalPaidAmount'] as num?)?.toDouble()
      ..POTotalDueAmount = (json['POTotalDueAmount'] as num?)?.toDouble()
      ..InvoiceExistId = json['InvoiceExistId'] as String?
      ..ReceivedMapAmount = (json['ReceivedMapAmount'] as num?)?.toDouble()
      ..TotalReceivedAmount = (json['TotalReceivedAmount'] as num?)?.toDouble()
      ..ReceivedCOAmount = (json['ReceivedCOAmount'] as num?)?.toDouble()
      ..ProjectInvoiceDueAmount =
          (json['ProjectInvoiceDueAmount'] as num?)?.toDouble()
      ..CostingId = json['CostingId'] as String?
      ..CostingPriceType = json['CostingPriceType'] as bool?
      ..IsPosted = json['IsPosted'] as bool?
      ..WorkOrderId = json['WorkOrderId'] as String?
      ..BeneficiaryCategoryId = json['BeneficiaryCategoryId'] as String?
      ..BeneficiaryCategory = json['BeneficiaryCategory'] as String?
      ..RegistrationId = json['RegistrationId'] as String?
      ..ProjectTitle = json['ProjectTitle'] as String?
      ..ShowHideFields = json['ShowHideFields'] as String?
      ..CurrencySign = json['CurrencySign'] as String?
      ..Remark = json['Remark'] as String?
      ..ProductName = json['ProductName'] as String?
      ..TDSAccountId = json['TDSAccountId'] as String?
      ..TDSAmount = (json['TDSAmount'] as num?)?.toDouble()
      ..IsApprovalPending = json['IsApprovalPending'] as int?
      ..TerritoryId = json['TerritoryId'] as String?
      ..IsCommission = json['IsCommission'] as bool?
      ..CommissionType = json['CommissionType'] as String?
      ..CommissionTo = json['CommissionTo'] as String?
      ..CommissionAmount = (json['CommissionAmount'] as num?)?.toDouble()
      ..CommissionToId = json['CommissionToId'] as String?
      ..ProjectQty = (json['ProjectQty'] as num?)?.toDouble()
      ..ProjectUOMId = json['ProjectUOMId'] as String?
      ..ConvertedFromContractor = json['ConvertedFromContractor'] as bool?
      ..TotalConvertedPOBill =
          (json['TotalConvertedPOBill'] as num?)?.toDouble()
      ..TotalPOAmount = (json['TotalPOAmount'] as num?)?.toDouble()
      ..OrderIds =
          (json['OrderIds'] as List<dynamic>?)?.map((e) => e as String).toList()
      ..ReceivedAmount = (json['ReceivedAmount'] as num?)?.toDouble()
      ..CustomerWithNoForRFQ = json['CustomerWithNoForRFQ'] as String?
      ..OrderDateString = json['OrderDateString'] as String?
      ..SearchCompanyName = json['SearchCompanyName'] as String?
      ..Memo = json['Memo'] as String?
      ..BillingCompanyId = json['BillingCompanyId'] as String?
      ..DealerId = json['DealerId'] as String?
      ..ExpiryDate = json['ExpiryDate'] == null
          ? null
          : DateTime.parse(json['ExpiryDate'] as String)
      ..OrderDate = json['OrderDate'] == null
          ? null
          : DateTime.parse(json['OrderDate'] as String)
      ..CreatedDate = json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String)
      ..PODate = json['PODate'] == null
          ? null
          : DateTime.parse(json['PODate'] as String)
      ..InvoiceDueDate = json['InvoiceDueDate'] == null
          ? null
          : DateTime.parse(json['InvoiceDueDate'] as String)
      ..ProjectStartDate = json['ProjectStartDate'] == null
          ? null
          : DateTime.parse(json['ProjectStartDate'] as String)
      ..Projectcompletiondate = json['Projectcompletiondate'] == null
          ? null
          : DateTime.parse(json['Projectcompletiondate'] as String)
      ..DeliveryDate = json['DeliveryDate'] == null
          ? null
          : DateTime.parse(json['DeliveryDate'] as String)
      ..DispatchDate = json['DispatchDate'] == null
          ? null
          : DateTime.parse(json['DispatchDate'] as String)
      ..InvoiceExist = json['InvoiceExist'] as bool?
      ..IsProforma = json['IsProforma'] as bool?
      ..IsSubOrder = json['IsSubOrder'] as bool?
      ..CompAddress = json['CompAddress'] as String?
      ..ProductLineName = json['ProductLineName'] as String?
      ..ColorCode = json['ColorCode'] as String?
      ..ContractorId = json['ContractorId'] as String?
      ..ContractorName = json['ContractorName'] as String?
      ..Address1Name = json['Address1Name'] as String?
      ..Address2Name = json['Address2Name'] as String?
      ..DistrictName = json['DistrictName'] as String?
      ..CityName = json['CityName'] as String?
      ..StateName = json['StateName'] as String?
      ..CountryName = json['CountryName'] as String?
      ..Zipcode = json['Zipcode'] as String?
      ..PONumber = json['PONumber'] as String?
      ..NewPONumber = json['NewPONumber'] as String?
      ..ProductCategory = json['ProductCategory'] as String?
      ..TaskCategory = json['TaskCategory'] as String?
      ..PaidAmount = (json['PaidAmount'] as num?)?.toDouble()
      ..FullCustomerName = json['FullCustomerName'] as String?
      ..ProjectName = json['ProjectName'] as String?
      ..TenderNumber = json['TenderNumber'] as String?
      ..ImplAgencyName = json['ImplAgencyName'] as String?
      ..LOI = json['LOI'] as String?
      ..LOIDate = json['LOIDate'] == null
          ? null
          : DateTime.parse(json['LOIDate'] as String)
      ..WorkOrderNo = json['WorkOrderNo'] as String?
      ..WorkOrderDate = json['WorkOrderDate'] == null
          ? null
          : DateTime.parse(json['WorkOrderDate'] as String)
      ..WorkOrderLastDate = json['WorkOrderLastDate'] == null
          ? null
          : DateTime.parse(json['WorkOrderLastDate'] as String)
      ..EWayBillNumber = json['EWayBillNumber'] as String?
      ..IsPOExist = json['IsPOExist'] as int?
      ..OrderPrefixNo = json['OrderPrefixNo'] as String?
      ..FullAddress = json['FullAddress'] as String?
      ..Quality = json['Quality'] as String?
      ..DealerName = json['DealerName'] as String?
      ..OrderAssignees = json['OrderAssignees'] as String?
      ..AdditionalFieldAns = json['AdditionalFieldAns'] as String?
      ..Process = json['Process'] as String?
      ..ConvertedCustomerWithNo = json['ConvertedCustomerWithNo'] as String?
      ..CustomerExpense = (json['CustomerExpense'] as num?)?.toDouble()
      ..CustomerProfitLoss = (json['CustomerProfitLoss'] as num?)?.toDouble()
      ..CustomerPOCost = (json['CustomerPOCost'] as num?)?.toDouble()
      ..Currency = json['Currency'] as String?
      ..CurrencyName = json['CurrencyName'] as String?
      ..QuotationNo = json['QuotationNo'] as String?
      ..DueAmount = (json['DueAmount'] as num?)?.toDouble()
      ..DueAmountValue = (json['DueAmountValue'] as num?)?.toDouble()
      ..CoPrefixNo = json['CoPrefixNo'] as String?
      ..OrderDueAmount = (json['OrderDueAmount'] as num?)?.toDouble()
      ..ConvertReferenceId = json['ConvertReferenceId'] as String?
      ..TaxableAmount = (json['TaxableAmount'] as num?)?.toDouble()
      ..CGSTAmount = (json['CGSTAmount'] as num?)?.toDouble()
      ..SGSTAmount = (json['SGSTAmount'] as num?)?.toDouble()
      ..IGSTAmount = (json['IGSTAmount'] as num?)?.toDouble()
      ..IsPurchaseExpense = json['IsPurchaseExpense'] as bool?
      ..MappedCount = json['MappedCount'] as int?
      ..LostReason = json['LostReason'] as String?
      ..StateId = json['StateId'] as String?
      ..DistrictId = json['DistrictId'] as String?
      ..TalukaId = json['TalukaId'] as String?
      ..CityId = json['CityId'] as String?
      ..Country = json['Country'] as String?
      ..ExpenseAccountId = json['ExpenseAccountId'] as String?
      ..ExpenseAccountName = json['ExpenseAccountName'] as String?
      ..PaymentAccountId = json['PaymentAccountId'] as String?
      ..PaymentAccountName = json['PaymentAccountName'] as String?
      ..GSTNumber = json['GSTNumber'] as String?
      ..GSTTreatment = json['GSTTreatment'] as int?
      ..IsSubmitted = json['IsSubmitted'] as bool?
      ..IsCancelled = json['IsCancelled'] as bool?
      ..PaymentStatus = json['PaymentStatus'] as int?
      ..IsApprovalWorkFlow = json['IsApprovalWorkFlow'] as int?
      ..CreditOrderID = json['CreditOrderID'] as String?
      ..CreditNoteNO = json['CreditNoteNO'] as String?
      ..IsAmountRoundOf = json['IsAmountRoundOf'] as bool?
      ..BillDate = json['BillDate'] == null
          ? null
          : DateTime.parse(json['BillDate'] as String)
      ..CreatedByName = json['CreatedByName'] as String?
      ..POBill =
          (json['POBill'] as List<dynamic>?)?.map((e) => e as String).toList()
      ..RefProjectNo = json['RefProjectNo'] as String?
      ..RefProjectCustomerName = json['RefProjectCustomerName'] as String?
      ..EstClosingDate = json['EstClosingDate'] == null
          ? null
          : DateTime.parse(json['EstClosingDate'] as String)
      ..ClosingProbability = (json['ClosingProbability'] as num?)?.toDouble()
      ..LocationName = json['LocationName'] as String?
      ..TotalOrders = json['TotalOrders'] as int?
      ..AssignedInstallation = json['AssignedInstallation'] as int?
      ..AssignedSiteSurvey = json['AssignedSiteSurvey'] as int?
      ..UnAssignedInstallation = json['UnAssignedInstallation'] as int?
      ..UnAssignedSiteSurvey = json['UnAssignedSiteSurvey'] as int?
      ..IsNextStepDataavailable = json['IsNextStepDataavailable'] as int?
      ..IsServiceReturn = json['IsServiceReturn'] as bool?
      ..TCSAccountId = json['TCSAccountId'] as String?
      ..TCSAmount = (json['TCSAmount'] as num?)?.toDouble()
      ..TaxNo = json['TaxNo'] as String?
      ..IsAnyWorkFlowAvailable = json['IsAnyWorkFlowAvailable'] as int?
      ..CGST2 = (json['CGST2'] as num?)?.toDouble()
      ..SGST2 = (json['SGST2'] as num?)?.toDouble()
      ..CGST3 = (json['CGST3'] as num?)?.toDouble()
      ..SGST3 = (json['SGST3'] as num?)?.toDouble()
      ..CGST2_5 = (json['CGST2_5'] as num?)?.toDouble()
      ..SGST2_5 = (json['SGST2_5'] as num?)?.toDouble()
      ..CGST9 = (json['CGST9'] as num?)?.toDouble()
      ..SGST9 = (json['SGST9'] as num?)?.toDouble()
      ..CGST6 = (json['CGST6'] as num?)?.toDouble()
      ..SGST6 = (json['SGST6'] as num?)?.toDouble()
      ..CGST14 = (json['CGST14'] as num?)?.toDouble()
      ..SGST14 = (json['SGST14'] as num?)?.toDouble()
      ..IsAllowPOCancellation = json['IsAllowPOCancellation'] as bool?
      ..IsClosed = json['IsClosed'] as bool?
      ..IsDisableFields = json['IsDisableFields'] as bool?
      ..County = json['County'] as String?
      ..State = json['State'] as String?
      ..City = json['City'] as String?
      ..Address1 = json['Address1'] as String?
      ..Address2 = json['Address2'] as String?
      ..RegistrationNo = json['RegistrationNo'] as String?
      ..RatePerFlag = json['RatePerFlag'] as String?
      ..UserType = json['UserType'] as int?
      ..NextActivityDate = json['NextActivityDate'] == null
          ? null
          : DateTime.parse(json['NextActivityDate'] as String)
      ..SubsidyExtensionValue = json['SubsidyExtensionValue'] as String?
      ..ImplAgencyAdd1 = json['ImplAgencyAdd1'] as String?
      ..ImplAgencyAdd2 = json['ImplAgencyAdd2'] as String?
      ..ImplAgencyCountryId = json['ImplAgencyCountryId'] as String?
      ..ImplAgencyStateId = json['ImplAgencyStateId'] as String?
      ..ImplAgencyDistrictId = json['ImplAgencyDistrictId'] as String?
      ..ImplAgencyTalukaId = json['ImplAgencyTalukaId'] as String?
      ..ImplAgencyCityId = json['ImplAgencyCityId'] as String?
      ..ImplAgencyZipCode = json['ImplAgencyZipCode'] as String?
      ..ImplAgencyContactName = json['ImplAgencyContactName'] as String?
      ..ImplAgencyContactNo = json['ImplAgencyContactNo'] as String?
      ..ImplAgencyGSTNumber = json['ImplAgencyGSTNumber'] as String?
      ..ConvertOrderType = json['ConvertOrderType'] as String?
      ..District = json['District'] as String?
      ..Taluka = json['Taluka'] as String?
      ..ActualCurrencyName = json['ActualCurrencyName'] as String?
      ..TransportationTerm = json['TransportationTerm'] as String?
      ..PaymentTerm = json['PaymentTerm'] as String?
      ..ProjectActualStartDate = json['ProjectActualStartDate'] == null
          ? null
          : DateTime.parse(json['ProjectActualStartDate'] as String)
      ..ProjectActualEndDate = json['ProjectActualEndDate'] == null
          ? null
          : DateTime.parse(json['ProjectActualEndDate'] as String)
      ..ProjectEstStartDate = json['ProjectEstStartDate'] == null
          ? null
          : DateTime.parse(json['ProjectEstStartDate'] as String)
      ..ProjectEstEndDate = json['ProjectEstEndDate'] == null
          ? null
          : DateTime.parse(json['ProjectEstEndDate'] as String)
      ..IsCategoryBudget = json['IsCategoryBudget'] as bool?
      ..AllocatedAmount = (json['AllocatedAmount'] as num?)?.toDouble()
      ..Margin = (json['Margin'] as num?)?.toDouble()
      ..MarginType = json['MarginType'] as int?
      ..EntityLocationId = json['EntityLocationId'] as String?
      ..IsQuery = json['IsQuery'] as bool?
      ..WorkOrderCheckId = json['WorkOrderCheckId'] as String?
      ..SubCategoryName = json['SubCategoryName'] as String?
      ..ProductLine = json['ProductLine'] as String?
      ..TotalCancelledAmount =
          (json['TotalCancelledAmount'] as num?)?.toDouble()
      ..IsLetterMailSend = json['IsLetterMailSend'] as bool?
      ..GroupName = json['GroupName'] as String?
      ..CurrencyConvertRate = (json['CurrencyConvertRate'] as num?)?.toDouble()
      ..PreviousConvertRate = (json['PreviousConvertRate'] as num?)?.toDouble()
      ..TaxAmount = (json['TaxAmount'] as num?)?.toDouble()
      ..ShowTaxableAmountinList = json['ShowTaxableAmountinList'] as String?
      ..NotesCount = json['NotesCount'] as int?
      ..ConvertPrefixNo = json['ConvertPrefixNo'] as String?
      ..ConvertedEntityName = json['ConvertedEntityName'] as String?
      ..RefCostingId = json['RefCostingId'] as String?
      ..IsInvTransactionCreated = json['IsInvTransactionCreated'] as bool?
      ..CostingNo = json['CostingNo'] as String?
      ..CompanyExpenseType = json['CompanyExpenseType'] as bool?
      ..IsSplitProduct = json['IsSplitProduct'] as bool?
      ..TotalCompanyExpense = (json['TotalCompanyExpense'] as num?)?.toDouble()
      ..IsQCInspection = json['IsQCInspection'] as bool?
      ..IsDisableQcInspection = json['IsDisableQcInspection'] as bool?
      ..IsExistCostingQuo = json['IsExistCostingQuo'] as bool?
      ..IsExistCoInv = json['IsExistCoInv'] as bool?
      ..OrderVersionCount = json['OrderVersionCount'] as int?
      ..CostMarginType = json['CostMarginType'] as int?
      ..CostMargin = (json['CostMargin'] as num?)?.toDouble()
      ..CostBaseAmount = (json['CostBaseAmount'] as num?)?.toDouble()
      ..CostwithoutTax = (json['CostwithoutTax'] as num?)?.toDouble()
      ..CostMarginAmount = (json['CostMarginAmount'] as num?)?.toDouble()
      ..ApprovalLevel = json['ApprovalLevel'] as int?
      ..ApprovalRole = json['ApprovalRole'] as String?
      ..ApprovalUser = json['ApprovalUser'] as String?
      ..LastApprovalDetails = json['LastApprovalDetails'] == null
          ? null
          : LastApprovalDetailsModel.fromJson(
              json['LastApprovalDetails'] as Map<String, dynamic>)
      ..ProductId = json['ProductId'] as String?
      ..CostingsGroupsId = json['CostingsGroupsId'] as String?
      ..SearchInventoryStatus = json['SearchInventoryStatus'] as String?;

Map<String, dynamic> _$OrderListModelToJson(OrderListModel instance) =>
    <String, dynamic>{
      'RowCount': instance.RowCount,
      'CreatedBy': instance.CreatedBy,
      'CreditDays': instance.CreditDays,
      'PaymentTermId': instance.PaymentTermId,
      'TransportationTermId': instance.TransportationTermId,
      'CostingStatusName': instance.CostingStatusName,
      'BillNumber': instance.BillNumber,
      'Id': instance.Id,
      'LeadId': instance.LeadId,
      'OrderPrefix': instance.OrderPrefix,
      'OrderNo': instance.OrderNo,
      'EntityId': instance.EntityId,
      'OrderType': instance.OrderType,
      'ProductCategoryId': instance.ProductCategoryId,
      'BranchId': instance.BranchId,
      'ProcessStatusId': instance.ProcessStatusId,
      'CategoryId': instance.CategoryId,
      'SubCategoryId': instance.SubCategoryId,
      'ProductLineId': instance.ProductLineId,
      'EntityName': instance.EntityName,
      'CategoryName': instance.CategoryName,
      'StatusName': instance.StatusName,
      'ContactNo': instance.ContactNo,
      'EmailId': instance.EmailId,
      'ContactName': instance.ContactName,
      'CompanyName': instance.CompanyName,
      'CustomerName': instance.CustomerName,
      'Amount': instance.Amount,
      'TotalAmount': instance.TotalAmount,
      'POTotalAmount': instance.POTotalAmount,
      'OrderSourceId': instance.OrderSourceId,
      'OrderOtherSource': instance.OrderOtherSource,
      'Salutation': instance.Salutation,
      'ConvertedOrderNo': instance.ConvertedOrderNo,
      'POTotalPaidAmount': instance.POTotalPaidAmount,
      'POTotalDueAmount': instance.POTotalDueAmount,
      'InvoiceExistId': instance.InvoiceExistId,
      'ReceivedMapAmount': instance.ReceivedMapAmount,
      'TotalReceivedAmount': instance.TotalReceivedAmount,
      'ReceivedCOAmount': instance.ReceivedCOAmount,
      'ProjectInvoiceDueAmount': instance.ProjectInvoiceDueAmount,
      'CostingId': instance.CostingId,
      'CostingPriceType': instance.CostingPriceType,
      'IsPosted': instance.IsPosted,
      'WorkOrderId': instance.WorkOrderId,
      'BeneficiaryCategoryId': instance.BeneficiaryCategoryId,
      'BeneficiaryCategory': instance.BeneficiaryCategory,
      'RegistrationId': instance.RegistrationId,
      'ProjectTitle': instance.ProjectTitle,
      'ShowHideFields': instance.ShowHideFields,
      'CurrencySign': instance.CurrencySign,
      'Remark': instance.Remark,
      'ProductName': instance.ProductName,
      'TDSAccountId': instance.TDSAccountId,
      'TDSAmount': instance.TDSAmount,
      'IsApprovalPending': instance.IsApprovalPending,
      'TerritoryId': instance.TerritoryId,
      'IsCommission': instance.IsCommission,
      'CommissionType': instance.CommissionType,
      'CommissionTo': instance.CommissionTo,
      'CommissionAmount': instance.CommissionAmount,
      'CommissionToId': instance.CommissionToId,
      'ProjectQty': instance.ProjectQty,
      'ProjectUOMId': instance.ProjectUOMId,
      'ConvertedFromContractor': instance.ConvertedFromContractor,
      'TotalConvertedPOBill': instance.TotalConvertedPOBill,
      'TotalPOAmount': instance.TotalPOAmount,
      'OrderIds': instance.OrderIds,
      'ReceivedAmount': instance.ReceivedAmount,
      'CustomerWithNoForRFQ': instance.CustomerWithNoForRFQ,
      'OrderDateString': instance.OrderDateString,
      'SearchCompanyName': instance.SearchCompanyName,
      'Memo': instance.Memo,
      'BillingCompanyId': instance.BillingCompanyId,
      'DealerId': instance.DealerId,
      'ExpiryDate': instance.ExpiryDate?.toIso8601String(),
      'OrderDate': instance.OrderDate?.toIso8601String(),
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'PODate': instance.PODate?.toIso8601String(),
      'InvoiceDueDate': instance.InvoiceDueDate?.toIso8601String(),
      'ProjectStartDate': instance.ProjectStartDate?.toIso8601String(),
      'Projectcompletiondate':
          instance.Projectcompletiondate?.toIso8601String(),
      'DeliveryDate': instance.DeliveryDate?.toIso8601String(),
      'DispatchDate': instance.DispatchDate?.toIso8601String(),
      'InvoiceExist': instance.InvoiceExist,
      'IsProforma': instance.IsProforma,
      'IsSubOrder': instance.IsSubOrder,
      'CompAddress': instance.CompAddress,
      'ProductLineName': instance.ProductLineName,
      'ColorCode': instance.ColorCode,
      'ContractorId': instance.ContractorId,
      'ContractorName': instance.ContractorName,
      'Address1Name': instance.Address1Name,
      'Address2Name': instance.Address2Name,
      'DistrictName': instance.DistrictName,
      'CityName': instance.CityName,
      'StateName': instance.StateName,
      'CountryName': instance.CountryName,
      'Zipcode': instance.Zipcode,
      'PONumber': instance.PONumber,
      'NewPONumber': instance.NewPONumber,
      'ProductCategory': instance.ProductCategory,
      'TaskCategory': instance.TaskCategory,
      'PaidAmount': instance.PaidAmount,
      'FullCustomerName': instance.FullCustomerName,
      'ProjectName': instance.ProjectName,
      'TenderNumber': instance.TenderNumber,
      'ImplAgencyName': instance.ImplAgencyName,
      'LOI': instance.LOI,
      'LOIDate': instance.LOIDate?.toIso8601String(),
      'WorkOrderNo': instance.WorkOrderNo,
      'WorkOrderDate': instance.WorkOrderDate?.toIso8601String(),
      'WorkOrderLastDate': instance.WorkOrderLastDate?.toIso8601String(),
      'EWayBillNumber': instance.EWayBillNumber,
      'IsPOExist': instance.IsPOExist,
      'OrderPrefixNo': instance.OrderPrefixNo,
      'FullAddress': instance.FullAddress,
      'Quality': instance.Quality,
      'DealerName': instance.DealerName,
      'OrderAssignees': instance.OrderAssignees,
      'AdditionalFieldAns': instance.AdditionalFieldAns,
      'Process': instance.Process,
      'ConvertedCustomerWithNo': instance.ConvertedCustomerWithNo,
      'CustomerExpense': instance.CustomerExpense,
      'CustomerProfitLoss': instance.CustomerProfitLoss,
      'CustomerPOCost': instance.CustomerPOCost,
      'Currency': instance.Currency,
      'CurrencyName': instance.CurrencyName,
      'QuotationNo': instance.QuotationNo,
      'DueAmount': instance.DueAmount,
      'DueAmountValue': instance.DueAmountValue,
      'CoPrefixNo': instance.CoPrefixNo,
      'OrderDueAmount': instance.OrderDueAmount,
      'ConvertReferenceId': instance.ConvertReferenceId,
      'TaxableAmount': instance.TaxableAmount,
      'CGSTAmount': instance.CGSTAmount,
      'SGSTAmount': instance.SGSTAmount,
      'IGSTAmount': instance.IGSTAmount,
      'IsPurchaseExpense': instance.IsPurchaseExpense,
      'MappedCount': instance.MappedCount,
      'LostReason': instance.LostReason,
      'StateId': instance.StateId,
      'DistrictId': instance.DistrictId,
      'TalukaId': instance.TalukaId,
      'CityId': instance.CityId,
      'Country': instance.Country,
      'ExpenseAccountId': instance.ExpenseAccountId,
      'ExpenseAccountName': instance.ExpenseAccountName,
      'PaymentAccountId': instance.PaymentAccountId,
      'PaymentAccountName': instance.PaymentAccountName,
      'GSTNumber': instance.GSTNumber,
      'GSTTreatment': instance.GSTTreatment,
      'IsSubmitted': instance.IsSubmitted,
      'IsCancelled': instance.IsCancelled,
      'PaymentStatus': instance.PaymentStatus,
      'IsApprovalWorkFlow': instance.IsApprovalWorkFlow,
      'CreditOrderID': instance.CreditOrderID,
      'CreditNoteNO': instance.CreditNoteNO,
      'IsAmountRoundOf': instance.IsAmountRoundOf,
      'BillDate': instance.BillDate?.toIso8601String(),
      'CreatedByName': instance.CreatedByName,
      'POBill': instance.POBill,
      'RefProjectNo': instance.RefProjectNo,
      'RefProjectCustomerName': instance.RefProjectCustomerName,
      'EstClosingDate': instance.EstClosingDate?.toIso8601String(),
      'ClosingProbability': instance.ClosingProbability,
      'LocationName': instance.LocationName,
      'TotalOrders': instance.TotalOrders,
      'AssignedInstallation': instance.AssignedInstallation,
      'AssignedSiteSurvey': instance.AssignedSiteSurvey,
      'UnAssignedInstallation': instance.UnAssignedInstallation,
      'UnAssignedSiteSurvey': instance.UnAssignedSiteSurvey,
      'IsNextStepDataavailable': instance.IsNextStepDataavailable,
      'IsServiceReturn': instance.IsServiceReturn,
      'TCSAccountId': instance.TCSAccountId,
      'TCSAmount': instance.TCSAmount,
      'TaxNo': instance.TaxNo,
      'IsAnyWorkFlowAvailable': instance.IsAnyWorkFlowAvailable,
      'CGST2': instance.CGST2,
      'SGST2': instance.SGST2,
      'CGST3': instance.CGST3,
      'SGST3': instance.SGST3,
      'CGST2_5': instance.CGST2_5,
      'SGST2_5': instance.SGST2_5,
      'CGST9': instance.CGST9,
      'SGST9': instance.SGST9,
      'CGST6': instance.CGST6,
      'SGST6': instance.SGST6,
      'CGST14': instance.CGST14,
      'SGST14': instance.SGST14,
      'IsAllowPOCancellation': instance.IsAllowPOCancellation,
      'IsClosed': instance.IsClosed,
      'IsDisableFields': instance.IsDisableFields,
      'County': instance.County,
      'State': instance.State,
      'City': instance.City,
      'Address1': instance.Address1,
      'Address2': instance.Address2,
      'RegistrationNo': instance.RegistrationNo,
      'RatePerFlag': instance.RatePerFlag,
      'UserType': instance.UserType,
      'NextActivityDate': instance.NextActivityDate?.toIso8601String(),
      'SubsidyExtensionValue': instance.SubsidyExtensionValue,
      'ImplAgencyAdd1': instance.ImplAgencyAdd1,
      'ImplAgencyAdd2': instance.ImplAgencyAdd2,
      'ImplAgencyCountryId': instance.ImplAgencyCountryId,
      'ImplAgencyStateId': instance.ImplAgencyStateId,
      'ImplAgencyDistrictId': instance.ImplAgencyDistrictId,
      'ImplAgencyTalukaId': instance.ImplAgencyTalukaId,
      'ImplAgencyCityId': instance.ImplAgencyCityId,
      'ImplAgencyZipCode': instance.ImplAgencyZipCode,
      'ImplAgencyContactName': instance.ImplAgencyContactName,
      'ImplAgencyContactNo': instance.ImplAgencyContactNo,
      'ImplAgencyGSTNumber': instance.ImplAgencyGSTNumber,
      'ConvertOrderType': instance.ConvertOrderType,
      'District': instance.District,
      'Taluka': instance.Taluka,
      'ActualCurrencyName': instance.ActualCurrencyName,
      'TransportationTerm': instance.TransportationTerm,
      'PaymentTerm': instance.PaymentTerm,
      'ProjectActualStartDate':
          instance.ProjectActualStartDate?.toIso8601String(),
      'ProjectActualEndDate': instance.ProjectActualEndDate?.toIso8601String(),
      'ProjectEstStartDate': instance.ProjectEstStartDate?.toIso8601String(),
      'ProjectEstEndDate': instance.ProjectEstEndDate?.toIso8601String(),
      'IsCategoryBudget': instance.IsCategoryBudget,
      'AllocatedAmount': instance.AllocatedAmount,
      'Margin': instance.Margin,
      'MarginType': instance.MarginType,
      'EntityLocationId': instance.EntityLocationId,
      'IsQuery': instance.IsQuery,
      'WorkOrderCheckId': instance.WorkOrderCheckId,
      'SubCategoryName': instance.SubCategoryName,
      'ProductLine': instance.ProductLine,
      'TotalCancelledAmount': instance.TotalCancelledAmount,
      'IsLetterMailSend': instance.IsLetterMailSend,
      'GroupName': instance.GroupName,
      'CurrencyConvertRate': instance.CurrencyConvertRate,
      'PreviousConvertRate': instance.PreviousConvertRate,
      'TaxAmount': instance.TaxAmount,
      'ShowTaxableAmountinList': instance.ShowTaxableAmountinList,
      'NotesCount': instance.NotesCount,
      'ConvertPrefixNo': instance.ConvertPrefixNo,
      'ConvertedEntityName': instance.ConvertedEntityName,
      'RefCostingId': instance.RefCostingId,
      'IsInvTransactionCreated': instance.IsInvTransactionCreated,
      'CostingNo': instance.CostingNo,
      'CompanyExpenseType': instance.CompanyExpenseType,
      'IsSplitProduct': instance.IsSplitProduct,
      'TotalCompanyExpense': instance.TotalCompanyExpense,
      'IsQCInspection': instance.IsQCInspection,
      'IsDisableQcInspection': instance.IsDisableQcInspection,
      'IsExistCostingQuo': instance.IsExistCostingQuo,
      'IsExistCoInv': instance.IsExistCoInv,
      'OrderVersionCount': instance.OrderVersionCount,
      'CostMarginType': instance.CostMarginType,
      'CostMargin': instance.CostMargin,
      'CostBaseAmount': instance.CostBaseAmount,
      'CostwithoutTax': instance.CostwithoutTax,
      'CostMarginAmount': instance.CostMarginAmount,
      'ApprovalLevel': instance.ApprovalLevel,
      'ApprovalRole': instance.ApprovalRole,
      'ApprovalUser': instance.ApprovalUser,
      'LastApprovalDetails': instance.LastApprovalDetails?.toJson(),
      'ProductId': instance.ProductId,
      'CostingsGroupsId': instance.CostingsGroupsId,
      'SearchInventoryStatus': instance.SearchInventoryStatus,
    };

OrderSearch _$OrderSearchFromJson(Map<String, dynamic> json) => OrderSearch()
  ..draw = json['draw'] as String
  ..length = json['length'] as int
  ..start = json['start'] as int
  ..Search = json['Search'] as String?
  ..PlId = json['PlId'] as String?
  ..OrderNo = json['OrderNo'] as String?
  ..Name = json['Name'] as String?
  ..OrderDate = json['OrderDate'] == null
      ? null
      : DateTime.parse(json['OrderDate'] as String)
  ..StrOrderDate = json['StrOrderDate'] as String?
  ..FromDate = json['FromDate'] == null
      ? null
      : DateTime.parse(json['FromDate'] as String)
  ..ToDate =
      json['ToDate'] == null ? null : DateTime.parse(json['ToDate'] as String)
  ..BranchId = json['BranchId'] as String?
  ..OrderId = json['OrderId'] as String?
  ..OrderType = json['OrderType'] as String?
  ..ProcessStatus = json['ProcessStatus'] as String?
  ..ProductCategory = json['ProductCategory'] as String?
  ..CategoryId = json['CategoryId'] as String?
  ..IsProforma = json['IsProforma'] as bool?
  ..AssignTo = json['AssignTo'] as String?
  ..Dealer = json['Dealer'] as String?
  ..Contractor = json['Contractor'] as String?
  ..CostingBy = json['CostingBy'] as String?
  ..AdditionalField = (json['AdditionalField'] as List<dynamic>?)
      ?.map(
          (e) => ViewAdditinalFieldDetails.fromJson(e as Map<String, dynamic>))
      .toList()
  ..ContactNo = json['ContactNo'] as String?
  ..SortBy = json['SortBy'] as String?
  ..SortOrder = json['SortOrder'] as String?
  ..EntityCode = json['EntityCode'] as String?
  ..LeadId = json['LeadId'] as String?
  ..CommonSearch = json['CommonSearch'] as String?
  ..IsFromMobileAPP = json['IsFromMobileAPP'] as bool?
  ..ReferenceId = json['ReferenceId'] as String?
  ..IsPurchaseReference = json['IsPurchaseReference'] as bool?
  ..SubOrderNo = json['SubOrderNo'] as String?
  ..WorkOrderId = json['WorkOrderId'] as String?
  ..WorkOrderName = json['WorkOrderName'] as String?
  ..ProjectName = json['ProjectName'] as String?
  ..CustomerCategory = json['CustomerCategory'] as String?
  ..ProcessIds =
      (json['ProcessIds'] as List<dynamic>?)?.map((e) => e as String).toList()
  ..ProcessType = json['ProcessType'] as int?
  ..IsWorkOrder = json['IsWorkOrder'] as bool?
  ..IsContractorAssigned = json['IsContractorAssigned'] as bool?
  ..Location = json['Location'] as String?
  ..StateId = json['StateId'] as String?
  ..DistrictId = json['DistrictId'] as String?
  ..TalukaId = json['TalukaId'] as String?
  ..CityId = json['CityId'] as String?
  ..ProductVariantId = json['ProductVariantId'] as String?
  ..SubCategoryId = json['SubCategoryId'] as String?
  ..PaymentStatus = json['PaymentStatus'] as int?
  ..Role = (json['Role'] as List<dynamic>?)?.map((e) => e as String).toList()
  ..IsContractor = json['IsContractor'] as bool?
  ..ProjectTitle = json['ProjectTitle'] as String?
  ..Assignee = json['Assignee'] as String?
  ..OrderIds =
      (json['OrderIds'] as List<dynamic>?)?.map((e) => e as String).toList()
  ..AssigneeList =
      (json['AssigneeList'] as List<dynamic>?)?.map((e) => e as String).toList()
  ..EntityId = json['EntityId'] as String?
  ..UserRole = json['UserRole'] as String?
  ..LocationType = json['LocationType'] as String?
  ..LocationName = json['LocationName'] as String?
  ..QuickSearch = json['QuickSearch'] as String?
  ..ConvertedReferenceId = json['ConvertedReferenceId'] as String?
  ..IsSurveyerAssign = json['IsSurveyerAssign'] as bool?
  ..IsInstallerAssign = json['IsInstallerAssign'] as bool?
  ..ProcessStatusId = json['ProcessStatusId'] as String?
  ..TerritoryId = json['TerritoryId'] as String?
  ..AssignedProcessList = (json['AssignedProcessList'] as List<dynamic>?)
      ?.map((e) => IDValuePair.fromJson(e as Map<String, dynamic>))
      .toList()
  ..IsSingleTaskAssigned = json['IsSingleTaskAssigned'] as bool?
  ..BeneficiaryIds = (json['BeneficiaryIds'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList()
  ..ProductVariantIds = (json['ProductVariantIds'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList()
  ..ModuleName = json['ModuleName'] as String?
  ..IsInvoiceType = json['IsInvoiceType'] as bool?
  ..TotalRowCount = json['TotalRowCount'] as int?
  ..CustomerName = json['CustomerName'] as String?
  ..TotalCredit = (json['TotalCredit'] as num?)?.toDouble()
  ..TotalDebit = (json['TotalDebit'] as num?)?.toDouble()
  ..ClosingBalance = (json['ClosingBalance'] as num?)?.toDouble()
  ..Type = json['Type'] as String?
  ..IsSearch = json['IsSearch'] as bool?
  ..BillingCompanyId = json['BillingCompanyId'] as String?
  ..ProgressStatusId = json['ProgressStatusId'] as String?
  ..PurchaseExpenseStatus = json['PurchaseExpenseStatus'] as int?
  ..KanbanBoardDisplay = json['KanbanBoardDisplay'] as bool?
  ..ZoneId = json['ZoneId'] as String?
  ..StartDate = json['StartDate'] == null
      ? null
      : DateTime.parse(json['StartDate'] as String)
  ..CompletionDate = json['CompletionDate'] == null
      ? null
      : DateTime.parse(json['CompletionDate'] as String)
  ..CreatedById = json['CreatedById'] as String?
  ..CreatedFromDate = json['CreatedFromDate'] == null
      ? null
      : DateTime.parse(json['CreatedFromDate'] as String)
  ..CreatedToDate = json['CreatedToDate'] == null
      ? null
      : DateTime.parse(json['CreatedToDate'] as String)
  ..BeneficiaryCode = json['BeneficiaryCode'] as String?;

Map<String, dynamic> _$OrderSearchToJson(OrderSearch instance) =>
    <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'OrderNo': instance.OrderNo,
      'Name': instance.Name,
      'OrderDate': instance.OrderDate?.toIso8601String(),
      'StrOrderDate': instance.StrOrderDate,
      'FromDate': instance.FromDate?.toIso8601String(),
      'ToDate': instance.ToDate?.toIso8601String(),
      'BranchId': instance.BranchId,
      'OrderId': instance.OrderId,
      'OrderType': instance.OrderType,
      'ProcessStatus': instance.ProcessStatus,
      'ProductCategory': instance.ProductCategory,
      'CategoryId': instance.CategoryId,
      'IsProforma': instance.IsProforma,
      'AssignTo': instance.AssignTo,
      'Dealer': instance.Dealer,
      'Contractor': instance.Contractor,
      'CostingBy': instance.CostingBy,
      'AdditionalField':
          instance.AdditionalField?.map((e) => e.toJson()).toList(),
      'ContactNo': instance.ContactNo,
      'SortBy': instance.SortBy,
      'SortOrder': instance.SortOrder,
      'EntityCode': instance.EntityCode,
      'LeadId': instance.LeadId,
      'CommonSearch': instance.CommonSearch,
      'IsFromMobileAPP': instance.IsFromMobileAPP,
      'ReferenceId': instance.ReferenceId,
      'IsPurchaseReference': instance.IsPurchaseReference,
      'SubOrderNo': instance.SubOrderNo,
      'WorkOrderId': instance.WorkOrderId,
      'WorkOrderName': instance.WorkOrderName,
      'ProjectName': instance.ProjectName,
      'CustomerCategory': instance.CustomerCategory,
      'ProcessIds': instance.ProcessIds,
      'ProcessType': instance.ProcessType,
      'IsWorkOrder': instance.IsWorkOrder,
      'IsContractorAssigned': instance.IsContractorAssigned,
      'Location': instance.Location,
      'StateId': instance.StateId,
      'DistrictId': instance.DistrictId,
      'TalukaId': instance.TalukaId,
      'CityId': instance.CityId,
      'ProductVariantId': instance.ProductVariantId,
      'SubCategoryId': instance.SubCategoryId,
      'PaymentStatus': instance.PaymentStatus,
      'Role': instance.Role,
      'IsContractor': instance.IsContractor,
      'ProjectTitle': instance.ProjectTitle,
      'Assignee': instance.Assignee,
      'OrderIds': instance.OrderIds,
      'AssigneeList': instance.AssigneeList,
      'EntityId': instance.EntityId,
      'UserRole': instance.UserRole,
      'LocationType': instance.LocationType,
      'LocationName': instance.LocationName,
      'QuickSearch': instance.QuickSearch,
      'ConvertedReferenceId': instance.ConvertedReferenceId,
      'IsSurveyerAssign': instance.IsSurveyerAssign,
      'IsInstallerAssign': instance.IsInstallerAssign,
      'ProcessStatusId': instance.ProcessStatusId,
      'TerritoryId': instance.TerritoryId,
      'AssignedProcessList':
          instance.AssignedProcessList?.map((e) => e.toJson()).toList(),
      'IsSingleTaskAssigned': instance.IsSingleTaskAssigned,
      'BeneficiaryIds': instance.BeneficiaryIds,
      'ProductVariantIds': instance.ProductVariantIds,
      'ModuleName': instance.ModuleName,
      'IsInvoiceType': instance.IsInvoiceType,
      'TotalRowCount': instance.TotalRowCount,
      'CustomerName': instance.CustomerName,
      'TotalCredit': instance.TotalCredit,
      'TotalDebit': instance.TotalDebit,
      'ClosingBalance': instance.ClosingBalance,
      'Type': instance.Type,
      'IsSearch': instance.IsSearch,
      'BillingCompanyId': instance.BillingCompanyId,
      'ProgressStatusId': instance.ProgressStatusId,
      'PurchaseExpenseStatus': instance.PurchaseExpenseStatus,
      'KanbanBoardDisplay': instance.KanbanBoardDisplay,
      'ZoneId': instance.ZoneId,
      'StartDate': instance.StartDate?.toIso8601String(),
      'CompletionDate': instance.CompletionDate?.toIso8601String(),
      'CreatedById': instance.CreatedById,
      'CreatedFromDate': instance.CreatedFromDate?.toIso8601String(),
      'CreatedToDate': instance.CreatedToDate?.toIso8601String(),
      'BeneficiaryCode': instance.BeneficiaryCode,
    };

ViewOrderDetailsModel _$ViewOrderDetailsModelFromJson(
        Map<String, dynamic> json) =>
    ViewOrderDetailsModel()
      ..draw = json['draw'] as String
      ..length = json['length'] as int
      ..start = json['start'] as int
      ..Search = json['Search'] as String?
      ..PlId = json['PlId'] as String?
      ..OrderListing = json['OrderListing'] == null
          ? null
          : OrderListModel.fromJson(
              json['OrderListing'] as Map<String, dynamic>)
      ..BillingProductListing =
          (json['BillingProductListing'] as List<dynamic>?)
              ?.map((e) =>
                  BillingProductListModel.fromJson(e as Map<String, dynamic>))
              .toList()
      ..ExtraChargeListing = (json['ExtraChargeListing'] as List<dynamic>?)
          ?.map((e) => ExtraChargeDetails.fromJson(e as Map<String, dynamic>))
          .toList()
      ..BillingInventoryList = (json['BillingInventoryList'] as List<dynamic>?)
          ?.map((e) =>
              BillingInventoryViewModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..AdditionalFieldList = (json['AdditionalFieldList'] as List<dynamic>?)
          ?.map((e) =>
              ViewAdditinalFieldDetails.fromJson(e as Map<String, dynamic>))
          .toList()
      ..OrderType = json['OrderType'] as String?
      ..LastApprovalDetails = json['LastApprovalDetails'] == null
          ? null
          : LastApprovalDetailsModel.fromJson(
              json['LastApprovalDetails'] as Map<String, dynamic>)
      ..IsTaxEnable = json['IsTaxEnable'] as bool?
      ..AdditionalFieldGroup = (json['AdditionalFieldGroup'] as List<dynamic>?)
          ?.map((e) =>
              AdditionalFieldGroupModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..OrderTaxComponents = (json['OrderTaxComponents'] as List<dynamic>?)
          ?.map((e) => TaxComponentView.fromJson(e as Map<String, dynamic>))
          .toList()
      ..TaskList = (json['TaskList'] as List<dynamic>?)
          ?.map((e) => TaskListModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$ViewOrderDetailsModelToJson(
        ViewOrderDetailsModel instance) =>
    <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'OrderListing': instance.OrderListing?.toJson(),
      'BillingProductListing':
          instance.BillingProductListing?.map((e) => e.toJson()).toList(),
      'ExtraChargeListing':
          instance.ExtraChargeListing?.map((e) => e.toJson()).toList(),
      'BillingInventoryList':
          instance.BillingInventoryList?.map((e) => e.toJson()).toList(),
      'AdditionalFieldList':
          instance.AdditionalFieldList?.map((e) => e.toJson()).toList(),
      'OrderType': instance.OrderType,
      'LastApprovalDetails': instance.LastApprovalDetails?.toJson(),
      'IsTaxEnable': instance.IsTaxEnable,
      'AdditionalFieldGroup':
          instance.AdditionalFieldGroup?.map((e) => e.toJson()).toList(),
      'OrderTaxComponents':
          instance.OrderTaxComponents?.map((e) => e.toJson()).toList(),
      'TaskList': instance.TaskList?.map((e) => e.toJson()).toList(),
    };

BillingProductListModel _$BillingProductListModelFromJson(
        Map<String, dynamic> json) =>
    BillingProductListModel()
      ..Id = json['Id'] as String?
      ..BillingProductId = json['BillingProductId'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..ProductBatchNoList = (json['ProductBatchNoList'] as List<dynamic>?)
          ?.map((e) => ProductBatchNoBM.fromJson(e as Map<String, dynamic>))
          .toList()
      ..PurchaseOrderId = json['PurchaseOrderId'] as String?
      ..BillingInventoryId = json['BillingInventoryId'] as String?
      ..InventoryAdjustementId = json['InventoryAdjustementId'] as String?
      ..InventoryId = json['InventoryId'] as String?
      ..ProductId = json['ProductId'] as String?
      ..ProductCategoryId = json['ProductCategoryId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..WarehouseId = json['WarehouseId'] as String?
      ..UnitConversionId = json['UnitConversionId'] as String?
      ..UnitConversionIdCopy = json['UnitConversionIdCopy'] as String?
      ..BillNumber = json['BillNumber'] as String?
      ..Name = json['Name'] as String?
      ..NameWithoutCode = json['NameWithoutCode'] as String?
      ..StatusName = json['StatusName'] as String?
      ..DiscountPrice = (json['DiscountPrice'] as num?)?.toDouble()
      ..NoOfUnit = (json['NoOfUnit'] as num?)?.toDouble()
      ..Adjustment = (json['Adjustment'] as num?)?.toDouble()
      ..ProductOrder = json['ProductOrder'] as int?
      ..IsCostingProduct = json['IsCostingProduct'] as int?
      ..ProductCode = json['ProductCode'] as String?
      ..OrderUpdatedReason = json['OrderUpdatedReason'] as String?
      ..OrderUpdatedRemark = json['OrderUpdatedRemark'] as String?
      ..NoOfUnit1 = (json['NoOfUnit1'] as num?)?.toDouble()
      ..PurchRate = (json['PurchRate'] as num?)?.toDouble()
      ..PoNoOfUnit = (json['PoNoOfUnit'] as num?)?.toDouble()
      ..TotalPOReceivedQty = (json['TotalPOReceivedQty'] as num?)?.toDouble()
      ..ReceiveQuantity = (json['ReceiveQuantity'] as num?)?.toDouble()
      ..ClientRate = (json['ClientRate'] as num?)?.toDouble()
      ..TotalAmt = (json['TotalAmt'] as num?)?.toDouble()
      ..ActualPrice = (json['ActualPrice'] as num?)?.toDouble()
      ..Rate = (json['Rate'] as num?)?.toDouble()
      ..RateCopy = (json['RateCopy'] as num?)?.toDouble()
      ..ProductRate = (json['ProductRate'] as num?)?.toDouble()
      ..UOMDecimalPoint = json['UOMDecimalPoint'] as int?
      ..Vatable = json['Vatable'] as bool?
      ..GSTAmount = (json['GSTAmount'] as num?)?.toDouble()
      ..TaxableAmount = (json['TaxableAmount'] as num?)?.toDouble()
      ..DiscountType = json['DiscountType'] as int?
      ..DiscountTypeCopy = json['DiscountTypeCopy'] as int?
      ..DiscountAmount = (json['DiscountAmount'] as num?)?.toDouble()
      ..Discount = (json['Discount'] as num?)?.toDouble()
      ..Qty = (json['Qty'] as num?)?.toDouble()
      ..RateWithTax = (json['RateWithTax'] as num?)?.toDouble()
      ..PriceInWords = json['PriceInWords'] as String?
      ..TaxInWords = json['TaxInWords'] as String?
      ..TotalInWords = json['TotalInWords'] as String?
      ..TotalAmount = (json['TotalAmount'] as num?)?.toDouble()
      ..SubTotalDiscounted = (json['SubTotalDiscounted'] as num?)?.toDouble()
      ..GST = (json['GST'] as num?)?.toDouble()
      ..GSTString = json['GSTString'] as String?
      ..Tax = json['Tax'] as String?
      ..CGSTPercent = (json['CGSTPercent'] as num?)?.toDouble()
      ..CGSTAmount = (json['CGSTAmount'] as num?)?.toDouble()
      ..SGSTPercent = (json['SGSTPercent'] as num?)?.toDouble()
      ..SGSTAmount = (json['SGSTAmount'] as num?)?.toDouble()
      ..ItemTotal = (json['ItemTotal'] as num?)?.toDouble()
      ..ItemHSNCode = json['ItemHSNCode'] as String?
      ..RowTotal = (json['RowTotal'] as num?)?.toDouble()
      ..TaxId = json['TaxId'] as String?
      ..ExtraData = json['ExtraData'] as String?
      ..ItemDescription = json['ItemDescription'] as String?
      ..BusinessID = json['BusinessID'] as String?
      ..HSNCode = json['HSNCode'] as String?
      ..SerialNo = json['SerialNo'] as String?
      ..ReceivedQty = (json['ReceivedQty'] as num?)?.toDouble()
      ..ReturnedQty = (json['ReturnedQty'] as num?)?.toDouble()
      ..PendingQty = (json['PendingQty'] as num?)?.toDouble()
      ..PoReturnQty = (json['PoReturnQty'] as num?)?.toDouble()
      ..PoReturnAmount = (json['PoReturnAmount'] as num?)?.toDouble()
      ..TotalReceivedQty = (json['TotalReceivedQty'] as num?)?.toDouble()
      ..DispatchedQty = (json['DispatchedQty'] as num?)?.toDouble()
      ..ConsumedQty = (json['ConsumedQty'] as num?)?.toDouble()
      ..BookQty = (json['BookQty'] as num?)?.toDouble()
      ..Approved = json['Approved'] as bool?
      ..ApprovedQty = (json['ApprovedQty'] as num?)?.toDouble()
      ..RequestedQty = (json['RequestedQty'] as num?)?.toDouble()
      ..AdjustmentQty = (json['AdjustmentQty'] as num?)?.toDouble()
      ..UnitConversionQty = (json['UnitConversionQty'] as num?)?.toDouble()
      ..TotalUsed = (json['TotalUsed'] as num?)?.toDouble()
      ..UnitOfMeasurementString = json['UnitOfMeasurementString'] as String?
      ..UnitConversionUOM = json['UnitConversionUOM'] as String?
      ..ProductUOMId = json['ProductUOMId'] as String?
      ..UnitConversionName = json['UnitConversionName'] as String?
      ..ProductUnitConversionDetails =
          json['ProductUnitConversionDetails'] as String?
      ..IsForProduction = json['IsForProduction'] as bool?
      ..ProductCategory = json['ProductCategory'] as String?
      ..ProductDescSize = json['ProductDescSize'] as String?
      ..CustomerWarranty = json['CustomerWarranty'] as String?
      ..CustomerWarrantyType = json['CustomerWarrantyType'] as String?
      ..CompanyWarranty = json['CompanyWarranty'] as String?
      ..CompanyWarrantyType = json['CompanyWarrantyType'] as String?
      ..IsForTrackInventory = json['IsForTrackInventory'] as bool?
      ..IsExcludeTax = json['IsExcludeTax'] as bool?
      ..NewRequestedQty = (json['NewRequestedQty'] as num?)?.toDouble()
      ..objOrderTaxComponent = (json['objOrderTaxComponent'] as List<dynamic>?)
          ?.map((e) => TaxComponentView.fromJson(e as Map<String, dynamic>))
          .toList()
      ..TotalBillRecivedQty = (json['TotalBillRecivedQty'] as num?)?.toDouble()
      ..ProducedQty = (json['ProducedQty'] as num?)?.toDouble()
      ..InProgressQty = (json['InProgressQty'] as num?)?.toDouble()
      ..MOQty = (json['MOQty'] as num?)?.toDouble()
      ..EstimatedCompletionDate = json['EstimatedCompletionDate'] as String?
      ..Amount70Per = (json['Amount70Per'] as num?)?.toDouble()
      ..TaxAmount70Per = (json['TaxAmount70Per'] as num?)?.toDouble()
      ..Amount30Per = (json['Amount30Per'] as num?)?.toDouble()
      ..TaxAmount30Per = (json['TaxAmount30Per'] as num?)?.toDouble()
      ..Total7030Amount = (json['Total7030Amount'] as num?)?.toDouble()
      ..AccountId = json['AccountId'] as String?
      ..IsForBatchNo = json['IsForBatchNo'] as bool?
      ..TotalAvailableQuantity =
          (json['TotalAvailableQuantity'] as num?)?.toDouble()
      ..TotalPurchaseQuantity =
          (json['TotalPurchaseQuantity'] as num?)?.toDouble()
      ..QcRequired = json['QcRequired'] as bool?
      ..PendingInwardQty = (json['PendingInwardQty'] as num?)?.toDouble()
      ..VehicalNumber = json['VehicalNumber'] as String?
      ..ConvertedUOMId = json['ConvertedUOMId'] as String?
      ..ConvertedQty = (json['ConvertedQty'] as num?)?.toDouble()
      ..ConvertedUOM = json['ConvertedUOM'] as String?
      ..ConvertedUOMDecimalPoint = json['ConvertedUOMDecimalPoint'] as int?
      ..IsProductService = json['IsProductService'] as bool?
      ..TotalConvertedPOBill =
          (json['TotalConvertedPOBill'] as num?)?.toDouble()
      ..TotalPOAmount = (json['TotalPOAmount'] as num?)?.toDouble()
      ..CreatedDate = json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String)
      ..StringCreatedDate = json['StringCreatedDate'] as String?
      ..UnitOfMeasurementstring = json['UnitOfMeasurementstring'] as String?
      ..Quantity = (json['Quantity'] as num?)?.toDouble()
      ..Quantity1 = (json['Quantity1'] as num?)?.toDouble()
      ..MNRERate = (json['MNRERate'] as num?)?.toDouble()
      ..Tolerance = (json['Tolerance'] as num?)?.toDouble()
      ..NegativeTolerance = (json['NegativeTolerance'] as num?)?.toDouble()
      ..PositiveToleranceRate =
          (json['PositiveToleranceRate'] as num?)?.toDouble()
      ..PositiveToleranceQty =
          (json['PositiveToleranceQty'] as num?)?.toDouble()
      ..CurrentStock = (json['CurrentStock'] as num?)?.toDouble()
      ..BookedQty = (json['BookedQty'] as num?)?.toDouble()
      ..BookedStock = (json['BookedStock'] as num?)?.toDouble()
      ..AvailableQty = (json['AvailableQty'] as num?)?.toDouble()
      ..OrderQty = (json['OrderQty'] as num?)?.toDouble()
      ..POTotalReceivedQty = (json['POTotalReceivedQty'] as num?)?.toDouble()
      ..TotalOrderBookStock = (json['TotalOrderBookStock'] as num?)?.toDouble()
      ..TaxPercentages = json['TaxPercentages'] as String?
      ..BatchType = json['BatchType'] as String?
      ..VariantImage = json['VariantImage'] as String?
      ..SELECTED = json['SELECTED'] as bool?
      ..ProjectQty = (json['ProjectQty'] as num?)?.toDouble()
      ..PendingConsumeQty = (json['PendingConsumeQty'] as num?)?.toDouble()
      ..ReceivedPrice = (json['ReceivedPrice'] as num?)?.toDouble()
      ..TotalUse = (json['TotalUse'] as num?)?.toDouble()
      ..TotalApprovedQty = (json['TotalApprovedQty'] as num?)?.toDouble()
      ..LocationName = json['LocationName'] as String?;

Map<String, dynamic> _$BillingProductListModelToJson(
        BillingProductListModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'BillingProductId': instance.BillingProductId,
      'ReferenceId': instance.ReferenceId,
      'ProductBatchNoList':
          instance.ProductBatchNoList?.map((e) => e.toJson()).toList(),
      'PurchaseOrderId': instance.PurchaseOrderId,
      'BillingInventoryId': instance.BillingInventoryId,
      'InventoryAdjustementId': instance.InventoryAdjustementId,
      'InventoryId': instance.InventoryId,
      'ProductId': instance.ProductId,
      'ProductCategoryId': instance.ProductCategoryId,
      'ProductVariantId': instance.ProductVariantId,
      'WarehouseId': instance.WarehouseId,
      'UnitConversionId': instance.UnitConversionId,
      'UnitConversionIdCopy': instance.UnitConversionIdCopy,
      'BillNumber': instance.BillNumber,
      'Name': instance.Name,
      'NameWithoutCode': instance.NameWithoutCode,
      'StatusName': instance.StatusName,
      'DiscountPrice': instance.DiscountPrice,
      'NoOfUnit': instance.NoOfUnit,
      'Adjustment': instance.Adjustment,
      'ProductOrder': instance.ProductOrder,
      'IsCostingProduct': instance.IsCostingProduct,
      'ProductCode': instance.ProductCode,
      'OrderUpdatedReason': instance.OrderUpdatedReason,
      'OrderUpdatedRemark': instance.OrderUpdatedRemark,
      'NoOfUnit1': instance.NoOfUnit1,
      'PurchRate': instance.PurchRate,
      'PoNoOfUnit': instance.PoNoOfUnit,
      'TotalPOReceivedQty': instance.TotalPOReceivedQty,
      'ReceiveQuantity': instance.ReceiveQuantity,
      'ClientRate': instance.ClientRate,
      'TotalAmt': instance.TotalAmt,
      'ActualPrice': instance.ActualPrice,
      'Rate': instance.Rate,
      'RateCopy': instance.RateCopy,
      'ProductRate': instance.ProductRate,
      'UOMDecimalPoint': instance.UOMDecimalPoint,
      'Vatable': instance.Vatable,
      'GSTAmount': instance.GSTAmount,
      'TaxableAmount': instance.TaxableAmount,
      'DiscountType': instance.DiscountType,
      'DiscountTypeCopy': instance.DiscountTypeCopy,
      'DiscountAmount': instance.DiscountAmount,
      'Discount': instance.Discount,
      'Qty': instance.Qty,
      'RateWithTax': instance.RateWithTax,
      'PriceInWords': instance.PriceInWords,
      'TaxInWords': instance.TaxInWords,
      'TotalInWords': instance.TotalInWords,
      'TotalAmount': instance.TotalAmount,
      'SubTotalDiscounted': instance.SubTotalDiscounted,
      'GST': instance.GST,
      'GSTString': instance.GSTString,
      'Tax': instance.Tax,
      'CGSTPercent': instance.CGSTPercent,
      'CGSTAmount': instance.CGSTAmount,
      'SGSTPercent': instance.SGSTPercent,
      'SGSTAmount': instance.SGSTAmount,
      'ItemTotal': instance.ItemTotal,
      'ItemHSNCode': instance.ItemHSNCode,
      'RowTotal': instance.RowTotal,
      'TaxId': instance.TaxId,
      'ExtraData': instance.ExtraData,
      'ItemDescription': instance.ItemDescription,
      'BusinessID': instance.BusinessID,
      'HSNCode': instance.HSNCode,
      'SerialNo': instance.SerialNo,
      'ReceivedQty': instance.ReceivedQty,
      'ReturnedQty': instance.ReturnedQty,
      'PendingQty': instance.PendingQty,
      'PoReturnQty': instance.PoReturnQty,
      'PoReturnAmount': instance.PoReturnAmount,
      'TotalReceivedQty': instance.TotalReceivedQty,
      'DispatchedQty': instance.DispatchedQty,
      'ConsumedQty': instance.ConsumedQty,
      'BookQty': instance.BookQty,
      'Approved': instance.Approved,
      'ApprovedQty': instance.ApprovedQty,
      'RequestedQty': instance.RequestedQty,
      'AdjustmentQty': instance.AdjustmentQty,
      'UnitConversionQty': instance.UnitConversionQty,
      'TotalUsed': instance.TotalUsed,
      'UnitOfMeasurementString': instance.UnitOfMeasurementString,
      'UnitConversionUOM': instance.UnitConversionUOM,
      'ProductUOMId': instance.ProductUOMId,
      'UnitConversionName': instance.UnitConversionName,
      'ProductUnitConversionDetails': instance.ProductUnitConversionDetails,
      'IsForProduction': instance.IsForProduction,
      'ProductCategory': instance.ProductCategory,
      'ProductDescSize': instance.ProductDescSize,
      'CustomerWarranty': instance.CustomerWarranty,
      'CustomerWarrantyType': instance.CustomerWarrantyType,
      'CompanyWarranty': instance.CompanyWarranty,
      'CompanyWarrantyType': instance.CompanyWarrantyType,
      'IsForTrackInventory': instance.IsForTrackInventory,
      'IsExcludeTax': instance.IsExcludeTax,
      'NewRequestedQty': instance.NewRequestedQty,
      'objOrderTaxComponent':
          instance.objOrderTaxComponent?.map((e) => e.toJson()).toList(),
      'TotalBillRecivedQty': instance.TotalBillRecivedQty,
      'ProducedQty': instance.ProducedQty,
      'InProgressQty': instance.InProgressQty,
      'MOQty': instance.MOQty,
      'EstimatedCompletionDate': instance.EstimatedCompletionDate,
      'Amount70Per': instance.Amount70Per,
      'TaxAmount70Per': instance.TaxAmount70Per,
      'Amount30Per': instance.Amount30Per,
      'TaxAmount30Per': instance.TaxAmount30Per,
      'Total7030Amount': instance.Total7030Amount,
      'AccountId': instance.AccountId,
      'IsForBatchNo': instance.IsForBatchNo,
      'TotalAvailableQuantity': instance.TotalAvailableQuantity,
      'TotalPurchaseQuantity': instance.TotalPurchaseQuantity,
      'QcRequired': instance.QcRequired,
      'PendingInwardQty': instance.PendingInwardQty,
      'VehicalNumber': instance.VehicalNumber,
      'ConvertedUOMId': instance.ConvertedUOMId,
      'ConvertedQty': instance.ConvertedQty,
      'ConvertedUOM': instance.ConvertedUOM,
      'ConvertedUOMDecimalPoint': instance.ConvertedUOMDecimalPoint,
      'IsProductService': instance.IsProductService,
      'TotalConvertedPOBill': instance.TotalConvertedPOBill,
      'TotalPOAmount': instance.TotalPOAmount,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'StringCreatedDate': instance.StringCreatedDate,
      'UnitOfMeasurementstring': instance.UnitOfMeasurementstring,
      'Quantity': instance.Quantity,
      'Quantity1': instance.Quantity1,
      'MNRERate': instance.MNRERate,
      'Tolerance': instance.Tolerance,
      'NegativeTolerance': instance.NegativeTolerance,
      'PositiveToleranceRate': instance.PositiveToleranceRate,
      'PositiveToleranceQty': instance.PositiveToleranceQty,
      'CurrentStock': instance.CurrentStock,
      'BookedQty': instance.BookedQty,
      'BookedStock': instance.BookedStock,
      'AvailableQty': instance.AvailableQty,
      'OrderQty': instance.OrderQty,
      'POTotalReceivedQty': instance.POTotalReceivedQty,
      'TotalOrderBookStock': instance.TotalOrderBookStock,
      'TaxPercentages': instance.TaxPercentages,
      'BatchType': instance.BatchType,
      'VariantImage': instance.VariantImage,
      'SELECTED': instance.SELECTED,
      'ProjectQty': instance.ProjectQty,
      'PendingConsumeQty': instance.PendingConsumeQty,
      'ReceivedPrice': instance.ReceivedPrice,
      'TotalUse': instance.TotalUse,
      'TotalApprovedQty': instance.TotalApprovedQty,
      'LocationName': instance.LocationName,
    };

ExtraChargeDetails _$ExtraChargeDetailsFromJson(Map<String, dynamic> json) =>
    ExtraChargeDetails()
      ..ChargeId = json['ChargeId'] as String?
      ..Id = json['Id'] as String?
      ..Name = json['Name'] as String?
      ..ChargeAmount = json['ChargeAmount'] as String?
      ..ChargePrice = json['ChargePrice'] as String?
      ..Effect = json['Effect'] as int?
      ..ProductId = json['ProductId'] as String?
      ..ToQty = (json['ToQty'] as num?)?.toDouble()
      ..FromQty = (json['FromQty'] as num?)?.toDouble()
      ..Tax = json['Tax'] as String?
      ..IsCOCharge = json['IsCOCharge'] as bool?;

Map<String, dynamic> _$ExtraChargeDetailsToJson(ExtraChargeDetails instance) =>
    <String, dynamic>{
      'ChargeId': instance.ChargeId,
      'Id': instance.Id,
      'Name': instance.Name,
      'ChargeAmount': instance.ChargeAmount,
      'ChargePrice': instance.ChargePrice,
      'Effect': instance.Effect,
      'ProductId': instance.ProductId,
      'ToQty': instance.ToQty,
      'FromQty': instance.FromQty,
      'Tax': instance.Tax,
      'IsCOCharge': instance.IsCOCharge,
    };

BillingInventoryViewModel _$BillingInventoryViewModelFromJson(
        Map<String, dynamic> json) =>
    BillingInventoryViewModel()
      ..Id = json['Id'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..BillingInventoryId = json['BillingInventoryId'] as String?
      ..BiReferenceId = json['BiReferenceId'] as String?
      ..WarehouseId = json['WarehouseId'] as String?
      ..ProductName = json['ProductName'] as String?
      ..ProductName1 = json['ProductName1'] as String?
      ..ProductCategory = json['ProductCategory'] as String?
      ..ProductCategoryId = json['ProductCategoryId'] as String?
      ..Quantity = (json['Quantity'] as num?)?.toDouble()
      ..CostingBOMQty = (json['CostingBOMQty'] as num?)?.toDouble()
      ..Rate = (json['Rate'] as num?)?.toDouble()
      ..LastPurchaseRate = (json['LastPurchaseRate'] as num?)?.toDouble()
      ..MasterQtyPriceRate = (json['MasterQtyPriceRate'] as num?)?.toDouble()
      ..MasterPriceListByQty = (json['MasterPriceListByQty'] as List<dynamic>?)
          ?.map((e) => PriceApply.fromJson(e as Map<String, dynamic>))
          .toList()
      ..MasterPoPrice = (json['MasterPoPrice'] as List<dynamic>?)
          ?.map((e) => PriceApply.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ProductRate = (json['ProductRate'] as num?)?.toDouble()
      ..UnitConversionId = json['UnitConversionId'] as String?
      ..TotalAmount = (json['TotalAmount'] as num?)?.toDouble()
      ..BusinessID = json['BusinessID'] as String?
      ..BookQty = (json['BookQty'] as num?)?.toDouble()
      ..DispatchedQty = (json['DispatchedQty'] as num?)?.toDouble()
      ..ReturnedQty = (json['ReturnedQty'] as num?)?.toDouble()
      ..UnitOfMeasurementString = json['UnitOfMeasurementString'] as String?
      ..UnitOfMeasurement = json['UnitOfMeasurement'] as String?
      ..IsForAvgWP = json['IsForAvgWP'] as bool?
      ..IsForTrackInventory = json['IsForTrackInventory'] as bool?
      ..VendorName = json['VendorName'] as String?
      ..VendorId = json['VendorId'] as String?
      ..ProductId = json['ProductId'] as String?
      ..ProductsName = json['ProductsName'] as String?
      ..DiscountAmount = (json['DiscountAmount'] as num?)?.toDouble()
      ..GSTAmount = (json['GSTAmount'] as num?)?.toDouble()
      ..GST = (json['GST'] as num?)?.toDouble()
      ..CGSTPercent = (json['CGSTPercent'] as num?)?.toDouble()
      ..CGSTAmount = (json['CGSTAmount'] as num?)?.toDouble()
      ..SGSTPercent = (json['SGSTPercent'] as num?)?.toDouble()
      ..SGSTAmount = (json['SGSTAmount'] as num?)?.toDouble()
      ..ItemTotal = (json['ItemTotal'] as num?)?.toDouble()
      ..ExtraData = json['ExtraData'] as String?
      ..ItemDescription = json['ItemDescription'] as String?
      ..HSNCode = json['HSNCode'] as String?
      ..SerialNo = json['SerialNo'] as String?
      ..ReceivedQty = (json['ReceivedQty'] as num?)?.toDouble()
      ..PoReturnQty = (json['PoReturnQty'] as num?)?.toDouble()
      ..IsForProduction = json['IsForProduction'] as bool?
      ..ProductDescSize = json['ProductDescSize'] as String?
      ..TaxPercentage = json['TaxPercentage'] as String?
      ..UnitConversionQty = (json['UnitConversionQty'] as num?)?.toDouble()
      ..UnitConversionUOM = json['UnitConversionUOM'] as String?
      ..UnitConversionName = json['UnitConversionName'] as String?
      ..InvBookQty = (json['InvBookQty'] as num?)?.toDouble()
      ..RequestedQty = (json['RequestedQty'] as num?)?.toDouble()
      ..ApprovedQty = (json['ApprovedQty'] as num?)?.toDouble()
      ..ProducedQty = (json['ProducedQty'] as num?)?.toDouble()
      ..InProgressQty = (json['InProgressQty'] as num?)?.toDouble()
      ..TotalApprovedQty = (json['TotalApprovedQty'] as num?)?.toDouble()
      ..MOQty = (json['MOQty'] as num?)?.toDouble()
      ..EstimatedCompletionDate = json['EstimatedCompletionDate'] as String?
      ..Approved = json['Approved'] as bool?
      ..TotalDistribution = (json['TotalDistribution'] as num?)?.toDouble()
      ..IsProductSelected = json['IsProductSelected'] as bool?
      ..TaxId = json['TaxId'] as String?
      ..TotalInventory = (json['TotalInventory'] as num?)?.toDouble()
      ..Tax = json['Tax'] as String?
      ..CustomerWarranty = json['CustomerWarranty'] as String?
      ..CompanyWarranty = json['CompanyWarranty'] as String?
      ..OrderTaxComponent = (json['OrderTaxComponent'] as List<dynamic>?)
          ?.map(
              (e) => OrderTaxComponentModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ManufacturerId = json['ManufacturerId'] as String?
      ..Manufacturer = json['Manufacturer'] as String?
      ..Specification = json['Specification'] as String?
      ..IsSubmitted = json['IsSubmitted'] as bool?
      ..IsForPurchase = json['IsForPurchase'] as bool?
      ..IsApproved = json['IsApproved'] as bool?
      ..CostingProductCategoryId = json['CostingProductCategoryId'] as String?
      ..CostingProductName = json['CostingProductName'] as String?
      ..CostingProductCategory = json['CostingProductCategory'] as String?
      ..ConsumedQty = (json['ConsumedQty'] as num?)?.toDouble()
      ..WeightedAverage = (json['WeightedAverage'] as num?)?.toDouble()
      ..TotalPurchaseQuantity =
          (json['TotalPurchaseQuantity'] as num?)?.toDouble()
      ..TotalPoReceivedQty = (json['TotalPoReceivedQty'] as num?)?.toDouble()
      ..OrderQty = (json['OrderQty'] as num?)?.toDouble()
      ..PIQty = (json['PIQty'] as num?)?.toDouble()
      ..TotalPOQty = (json['TotalPOQty'] as num?)?.toDouble()
      ..RFQQty = (json['RFQQty'] as num?)?.toDouble()
      ..TotalRFQQty = (json['TotalRFQQty'] as num?)?.toDouble()
      ..ApplicableUomList = (json['ApplicableUomList'] as List<dynamic>?)
          ?.map((e) => ApplicableUom.fromJson(e as Map<String, dynamic>))
          .toList()
      ..IsForBatchNo = json['IsForBatchNo'] as bool?
      ..IsaGroup = json['IsaGroup'] as bool?
      ..ProductLineId = json['ProductLineId'] as String?
      ..ProductNameWithoutCode = json['ProductNameWithoutCode'] as String?
      ..TotalAvailableQuantity =
          (json['TotalAvailableQuantity'] as num?)?.toDouble()
      ..TotalSalesReceivedQty =
          (json['TotalSalesReceivedQty'] as num?)?.toDouble()
      ..CostingsGroupsId = json['CostingsGroupsId'] as String?
      ..GroupName = json['GroupName'] as String?
      ..GroupSrNo = json['GroupSrNo'] as int?
      ..UOMDecimalPoint = json['UOMDecimalPoint'] as int?
      ..CostingQuantity = json['CostingQuantity'] as String?
      ..StatusName = json['StatusName'] as String?
      ..MNRERate = (json['MNRERate'] as num?)?.toDouble()
      ..ProductNamewithSpecification =
          json['ProductNamewithSpecification'] as String?
      ..IsProductService = json['IsProductService'] as bool?
      ..ProductUOMId = json['ProductUOMId'] as String?
      ..ReplacementStockIn = (json['ReplacementStockIn'] as num?)?.toDouble()
      ..ReplacementStockOut = (json['ReplacementStockOut'] as num?)?.toDouble()
      ..MarginAmount = (json['MarginAmount'] as num?)?.toDouble()
      ..Margin = (json['Margin'] as num?)?.toDouble()
      ..MarginType = json['MarginType'] as int?
      ..PRQty = (json['PRQty'] as num?)?.toDouble()
      ..CostingProductNamewithoutcode =
          json['CostingProductNamewithoutcode'] as String?
      ..PRRejectedQty = (json['PRRejectedQty'] as num?)?.toDouble()
      ..Make = json['Make'] as String?
      ..VariantName = json['VariantName'] as String?
      ..IsCosting = json['IsCosting'] as bool?
      ..UnitOfMeasurementstring = json['UnitOfMeasurementstring'] as String?
      ..ProductAttributeVariantId = json['ProductAttributeVariantId'] as String?
      ..Index = json['Index'] as int?
      ..GroupWiseProductdatas =
          (json['GroupWiseProductdatas'] as List<dynamic>?)
              ?.map((e) =>
                  BillingInventoryViewModel.fromJson(e as Map<String, dynamic>))
              .toList()
      ..BookedQty = (json['BookedQty'] as num?)?.toDouble()
      ..PendingPurchasedQty = (json['PendingPurchasedQty'] as num?)?.toDouble()
      ..PendingConsumeQty = (json['PendingConsumeQty'] as num?)?.toDouble()
      ..TotalUse = (json['TotalUse'] as num?)?.toDouble();

Map<String, dynamic> _$BillingInventoryViewModelToJson(
        BillingInventoryViewModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'ReferenceId': instance.ReferenceId,
      'ProductVariantId': instance.ProductVariantId,
      'BillingInventoryId': instance.BillingInventoryId,
      'BiReferenceId': instance.BiReferenceId,
      'WarehouseId': instance.WarehouseId,
      'ProductName': instance.ProductName,
      'ProductName1': instance.ProductName1,
      'ProductCategory': instance.ProductCategory,
      'ProductCategoryId': instance.ProductCategoryId,
      'Quantity': instance.Quantity,
      'CostingBOMQty': instance.CostingBOMQty,
      'Rate': instance.Rate,
      'LastPurchaseRate': instance.LastPurchaseRate,
      'MasterQtyPriceRate': instance.MasterQtyPriceRate,
      'MasterPriceListByQty':
          instance.MasterPriceListByQty?.map((e) => e.toJson()).toList(),
      'MasterPoPrice': instance.MasterPoPrice?.map((e) => e.toJson()).toList(),
      'ProductRate': instance.ProductRate,
      'UnitConversionId': instance.UnitConversionId,
      'TotalAmount': instance.TotalAmount,
      'BusinessID': instance.BusinessID,
      'BookQty': instance.BookQty,
      'DispatchedQty': instance.DispatchedQty,
      'ReturnedQty': instance.ReturnedQty,
      'UnitOfMeasurementString': instance.UnitOfMeasurementString,
      'UnitOfMeasurement': instance.UnitOfMeasurement,
      'IsForAvgWP': instance.IsForAvgWP,
      'IsForTrackInventory': instance.IsForTrackInventory,
      'VendorName': instance.VendorName,
      'VendorId': instance.VendorId,
      'ProductId': instance.ProductId,
      'ProductsName': instance.ProductsName,
      'DiscountAmount': instance.DiscountAmount,
      'GSTAmount': instance.GSTAmount,
      'GST': instance.GST,
      'CGSTPercent': instance.CGSTPercent,
      'CGSTAmount': instance.CGSTAmount,
      'SGSTPercent': instance.SGSTPercent,
      'SGSTAmount': instance.SGSTAmount,
      'ItemTotal': instance.ItemTotal,
      'ExtraData': instance.ExtraData,
      'ItemDescription': instance.ItemDescription,
      'HSNCode': instance.HSNCode,
      'SerialNo': instance.SerialNo,
      'ReceivedQty': instance.ReceivedQty,
      'PoReturnQty': instance.PoReturnQty,
      'IsForProduction': instance.IsForProduction,
      'ProductDescSize': instance.ProductDescSize,
      'TaxPercentage': instance.TaxPercentage,
      'UnitConversionQty': instance.UnitConversionQty,
      'UnitConversionUOM': instance.UnitConversionUOM,
      'UnitConversionName': instance.UnitConversionName,
      'InvBookQty': instance.InvBookQty,
      'RequestedQty': instance.RequestedQty,
      'ApprovedQty': instance.ApprovedQty,
      'ProducedQty': instance.ProducedQty,
      'InProgressQty': instance.InProgressQty,
      'TotalApprovedQty': instance.TotalApprovedQty,
      'MOQty': instance.MOQty,
      'EstimatedCompletionDate': instance.EstimatedCompletionDate,
      'Approved': instance.Approved,
      'TotalDistribution': instance.TotalDistribution,
      'IsProductSelected': instance.IsProductSelected,
      'TaxId': instance.TaxId,
      'TotalInventory': instance.TotalInventory,
      'Tax': instance.Tax,
      'CustomerWarranty': instance.CustomerWarranty,
      'CompanyWarranty': instance.CompanyWarranty,
      'OrderTaxComponent':
          instance.OrderTaxComponent?.map((e) => e.toJson()).toList(),
      'ManufacturerId': instance.ManufacturerId,
      'Manufacturer': instance.Manufacturer,
      'Specification': instance.Specification,
      'IsSubmitted': instance.IsSubmitted,
      'IsForPurchase': instance.IsForPurchase,
      'IsApproved': instance.IsApproved,
      'CostingProductCategoryId': instance.CostingProductCategoryId,
      'CostingProductName': instance.CostingProductName,
      'CostingProductCategory': instance.CostingProductCategory,
      'ConsumedQty': instance.ConsumedQty,
      'WeightedAverage': instance.WeightedAverage,
      'TotalPurchaseQuantity': instance.TotalPurchaseQuantity,
      'TotalPoReceivedQty': instance.TotalPoReceivedQty,
      'OrderQty': instance.OrderQty,
      'PIQty': instance.PIQty,
      'TotalPOQty': instance.TotalPOQty,
      'RFQQty': instance.RFQQty,
      'TotalRFQQty': instance.TotalRFQQty,
      'ApplicableUomList':
          instance.ApplicableUomList?.map((e) => e.toJson()).toList(),
      'IsForBatchNo': instance.IsForBatchNo,
      'IsaGroup': instance.IsaGroup,
      'ProductLineId': instance.ProductLineId,
      'ProductNameWithoutCode': instance.ProductNameWithoutCode,
      'TotalAvailableQuantity': instance.TotalAvailableQuantity,
      'TotalSalesReceivedQty': instance.TotalSalesReceivedQty,
      'CostingsGroupsId': instance.CostingsGroupsId,
      'GroupName': instance.GroupName,
      'GroupSrNo': instance.GroupSrNo,
      'UOMDecimalPoint': instance.UOMDecimalPoint,
      'CostingQuantity': instance.CostingQuantity,
      'StatusName': instance.StatusName,
      'MNRERate': instance.MNRERate,
      'ProductNamewithSpecification': instance.ProductNamewithSpecification,
      'IsProductService': instance.IsProductService,
      'ProductUOMId': instance.ProductUOMId,
      'ReplacementStockIn': instance.ReplacementStockIn,
      'ReplacementStockOut': instance.ReplacementStockOut,
      'MarginAmount': instance.MarginAmount,
      'Margin': instance.Margin,
      'MarginType': instance.MarginType,
      'PRQty': instance.PRQty,
      'CostingProductNamewithoutcode': instance.CostingProductNamewithoutcode,
      'PRRejectedQty': instance.PRRejectedQty,
      'Make': instance.Make,
      'VariantName': instance.VariantName,
      'IsCosting': instance.IsCosting,
      'UnitOfMeasurementstring': instance.UnitOfMeasurementstring,
      'ProductAttributeVariantId': instance.ProductAttributeVariantId,
      'Index': instance.Index,
      'GroupWiseProductdatas':
          instance.GroupWiseProductdatas?.map((e) => e.toJson()).toList(),
      'BookedQty': instance.BookedQty,
      'PendingPurchasedQty': instance.PendingPurchasedQty,
      'PendingConsumeQty': instance.PendingConsumeQty,
      'TotalUse': instance.TotalUse,
    };

PriceApply _$PriceApplyFromJson(Map<String, dynamic> json) => PriceApply()
  ..TypeName = json['TypeName'] as String?
  ..SellingPrice = (json['SellingPrice'] as num?)?.toDouble()
  ..PurchasePrice = (json['PurchasePrice'] as num?)?.toDouble()
  ..FromQty = (json['FromQty'] as num?)?.toDouble()
  ..ToQty = (json['ToQty'] as num?)?.toDouble()
  ..ProductVariantId = json['ProductVariantId'] as String?
  ..ProductId = json['ProductId'] as String?
  ..ProductCategoryId = json['ProductCategoryId'] as String?
  ..MNRERate = (json['MNRERate'] as num?)?.toDouble();

Map<String, dynamic> _$PriceApplyToJson(PriceApply instance) =>
    <String, dynamic>{
      'TypeName': instance.TypeName,
      'SellingPrice': instance.SellingPrice,
      'PurchasePrice': instance.PurchasePrice,
      'FromQty': instance.FromQty,
      'ToQty': instance.ToQty,
      'ProductVariantId': instance.ProductVariantId,
      'ProductId': instance.ProductId,
      'ProductCategoryId': instance.ProductCategoryId,
      'MNRERate': instance.MNRERate,
    };

ViewAdditinalFieldDetails _$ViewAdditinalFieldDetailsFromJson(
        Map<String, dynamic> json) =>
    ViewAdditinalFieldDetails()
      ..FieldName = json['FieldName'] as String?
      ..Answer = json['Answer'] as String?
      ..AdditionalFieldId = json['AdditionalFieldId'] as String?
      ..AdditionalFieldType = json['AdditionalFieldType'] as int?
      ..GroupId = json['GroupId'] as String?
      ..GroupName = json['GroupName'] as String?;

Map<String, dynamic> _$ViewAdditinalFieldDetailsToJson(
        ViewAdditinalFieldDetails instance) =>
    <String, dynamic>{
      'FieldName': instance.FieldName,
      'Answer': instance.Answer,
      'AdditionalFieldId': instance.AdditionalFieldId,
      'AdditionalFieldType': instance.AdditionalFieldType,
      'GroupId': instance.GroupId,
      'GroupName': instance.GroupName,
    };

TaxComponentView _$TaxComponentViewFromJson(Map<String, dynamic> json) =>
    TaxComponentView()
      ..Id = json['Id'] as String?
      ..TaxMasterId = json['TaxMasterId'] as String?
      ..BillingOrderId = json['BillingOrderId'] as String?
      ..AmountPercentage = (json['AmountPercentage'] as num?)?.toDouble()
      ..TaxPercentage = (json['TaxPercentage'] as num?)?.toDouble()
      ..TaxType = json['TaxType'] as String?
      ..TypePercentage = json['TypePercentage'] as String?
      ..IsDelete = json['IsDelete'] as bool?
      ..TaxName = json['TaxName'] as String?
      ..Name = json['Name'] as String?
      ..RowTotal = (json['RowTotal'] as num?)?.toDouble()
      ..TaxScheme = json['TaxScheme'] as String?
      ..IsActive = json['IsActive'] as bool?
      ..GroupName = json['GroupName'] as String?
      ..AdditionalFieldList = (json['AdditionalFieldList'] as List<dynamic>?)
          ?.map((e) =>
              ViewAdditinalFieldDetails.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$TaxComponentViewToJson(TaxComponentView instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'TaxMasterId': instance.TaxMasterId,
      'BillingOrderId': instance.BillingOrderId,
      'AmountPercentage': instance.AmountPercentage,
      'TaxPercentage': instance.TaxPercentage,
      'TaxType': instance.TaxType,
      'TypePercentage': instance.TypePercentage,
      'IsDelete': instance.IsDelete,
      'TaxName': instance.TaxName,
      'Name': instance.Name,
      'RowTotal': instance.RowTotal,
      'TaxScheme': instance.TaxScheme,
      'IsActive': instance.IsActive,
      'GroupName': instance.GroupName,
      'AdditionalFieldList':
          instance.AdditionalFieldList?.map((e) => e.toJson()).toList(),
    };

OrderTaxComponentModel _$OrderTaxComponentModelFromJson(
        Map<String, dynamic> json) =>
    OrderTaxComponentModel()
      ..Id = json['Id'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..BillingOrderId = json['BillingOrderId'] as String?
      ..AmountPercentage = (json['AmountPercentage'] as num?)?.toDouble()
      ..TaxPercentage = (json['TaxPercentage'] as num?)?.toDouble()
      ..TypePercentage = json['TypePercentage'] as String?
      ..TaxType = json['TaxType'] as String?
      ..TaxName = json['TaxName'] as String?
      ..Name = json['Name'] as String?
      ..IsDelete = json['IsDelete'] as bool?
      ..RevisedReferenceId = json['RevisedReferenceId'] as String?;

Map<String, dynamic> _$OrderTaxComponentModelToJson(
        OrderTaxComponentModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'ReferenceId': instance.ReferenceId,
      'BillingOrderId': instance.BillingOrderId,
      'AmountPercentage': instance.AmountPercentage,
      'TaxPercentage': instance.TaxPercentage,
      'TypePercentage': instance.TypePercentage,
      'TaxType': instance.TaxType,
      'TaxName': instance.TaxName,
      'Name': instance.Name,
      'IsDelete': instance.IsDelete,
      'RevisedReferenceId': instance.RevisedReferenceId,
    };

Product_Category_Data _$Product_Category_DataFromJson(
        Map<String, dynamic> json) =>
    Product_Category_Data()
      ..ProductId = json['ProductId'] as String?
      ..ProductCategoryId = json['ProductCategoryId'] as String?
      ..ProductAttributeVariantId = json['ProductAttributeVariantId'] as String?
      ..ProductName = json['ProductName'] as String?
      ..Name = json['Name'] as String?
      ..ProductCategoryName = json['ProductCategoryName'] as String?
      ..Specification = json['Specification'] as String?
      ..SpecificationWithoutMake = json['SpecificationWithoutMake'] as String?
      ..MakeId = json['MakeId'] as String?
      ..Price = (json['Price'] as num?)?.toDouble()
      ..TaxPercentage = json['TaxPercentage'] as String?
      ..ProductCode = json['ProductCode'] as String?
      ..VariantCode = json['VariantCode'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..UnitOfMeasurement = json['UnitOfMeasurement'] as String?
      ..UnitOfMeasurementString = json['UnitOfMeasurementString'] as String?
      ..Description = json['Description'] as String?
      ..ProductRate = (json['ProductRate'] as num?)?.toDouble()
      ..HSNCode = json['HSNCode'] as String?
      ..ProductNamewithSpecification =
          json['ProductNamewithSpecification'] as String?;

Map<String, dynamic> _$Product_Category_DataToJson(
        Product_Category_Data instance) =>
    <String, dynamic>{
      'ProductId': instance.ProductId,
      'ProductCategoryId': instance.ProductCategoryId,
      'ProductAttributeVariantId': instance.ProductAttributeVariantId,
      'ProductName': instance.ProductName,
      'Name': instance.Name,
      'ProductCategoryName': instance.ProductCategoryName,
      'Specification': instance.Specification,
      'SpecificationWithoutMake': instance.SpecificationWithoutMake,
      'MakeId': instance.MakeId,
      'Price': instance.Price,
      'TaxPercentage': instance.TaxPercentage,
      'ProductCode': instance.ProductCode,
      'VariantCode': instance.VariantCode,
      'ProductVariantId': instance.ProductVariantId,
      'UnitOfMeasurement': instance.UnitOfMeasurement,
      'UnitOfMeasurementString': instance.UnitOfMeasurementString,
      'Description': instance.Description,
      'ProductRate': instance.ProductRate,
      'HSNCode': instance.HSNCode,
      'ProductNamewithSpecification': instance.ProductNamewithSpecification,
    };

BillingInventoryProductListModel _$BillingInventoryProductListModelFromJson(
        Map<String, dynamic> json) =>
    BillingInventoryProductListModel()
      ..ProductId = json['ProductId'] as String?
      ..Name = json['Name'] as String?;

Map<String, dynamic> _$BillingInventoryProductListModelToJson(
        BillingInventoryProductListModel instance) =>
    <String, dynamic>{
      'ProductId': instance.ProductId,
      'Name': instance.Name,
    };

ProcessStatusView _$ProcessStatusViewFromJson(Map<String, dynamic> json) =>
    ProcessStatusView()
      ..ProcessStatusId = json['ProcessStatusId'] as String?
      ..Name = json['Name'] as String?
      ..Type = json['Type'] as int?
      ..MappedProcessId = json['MappedProcessId'] as String?
      ..ColorCode = json['ColorCode'] as String?;

Map<String, dynamic> _$ProcessStatusViewToJson(ProcessStatusView instance) =>
    <String, dynamic>{
      'ProcessStatusId': instance.ProcessStatusId,
      'Name': instance.Name,
      'Type': instance.Type,
      'MappedProcessId': instance.MappedProcessId,
      'ColorCode': instance.ColorCode,
    };

OrderProcessVM _$OrderProcessVMFromJson(Map<String, dynamic> json) =>
    OrderProcessVM()
      ..Id = json['Id'] as String?
      ..ProcessId = json['ProcessId'] as String?
      ..ProcessStatusId = json['ProcessStatusId'] as String?
      ..Name = json['Name'] as String?
      ..ProcessName = json['ProcessName'] as String?
      ..Owner = json['Owner'] as String?
      ..OwnerList = (json['OwnerList'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList()
      ..OwnerName = json['OwnerName'] as String?
      ..AssignTo = json['AssignTo'] as String?
      ..Remark = json['Remark'] as String?
      ..ESD = json['ESD'] == null ? null : DateTime.parse(json['ESD'] as String)
      ..ECD = json['ECD'] == null ? null : DateTime.parse(json['ECD'] as String)
      ..ASD = json['ASD'] == null ? null : DateTime.parse(json['ASD'] as String)
      ..NewASD = json['NewASD'] == null
          ? null
          : DateTime.parse(json['NewASD'] as String)
      ..DocumentUploadRequired = json['DocumentUploadRequired'] as bool?
      ..Location = json['Location'] as String?
      ..PortionName = json['PortionName'] as String?
      ..TaskCategoryId = json['TaskCategoryId'] as String?
      ..duration = json['duration'] as int?
      ..DurationDay = json['DurationDay'] as String?
      ..OntimeDay = json['OntimeDay'] as String?
      ..Progress = (json['Progress'] as num?)?.toDouble()
      ..stESD = json['stESD'] as String?
      ..stECD = json['stECD'] as String?
      ..stASD = json['stASD'] as String?
      ..ACD = json['ACD'] == null ? null : DateTime.parse(json['ACD'] as String)
      ..stACD = json['stACD'] as String?
      ..JobId = json['JobId'] as String?
      ..OrderId = json['OrderId'] as String?
      ..ColorCode = json['ColorCode'] as String?
      ..ProcessStatusType = json['ProcessStatusType'] as int?
      ..ProcessForId =
          $enumDecodeNullable(_$processForIdEnumMap, json['ProcessForId'])
      ..ProcessLineId = json['ProcessLineId'] as String?
      ..CreateJob = json['CreateJob'] as String?
      ..ParentProcessStatusId = json['ParentProcessStatusId'] as String?
      ..ParentProcessStatusName = json['ParentProcessStatusName'] as String?
      ..Child = (json['Child'] as List<dynamic>?)
          ?.map((e) => OrderProcessVM.fromJson(e as Map<String, dynamic>))
          .toList()
      ..UserList = (json['UserList'] as List<dynamic>?)
          ?.map((e) => UserView.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ProcessStatusOrder = json['ProcessStatusOrder'] as int?
      ..SMS = json['SMS'] as bool?
      ..TemplateId = json['TemplateId'] as String?
      ..Email = json['Email'] as bool?
      ..TotalComponents = json['TotalComponents'] as int?
      ..RoleId = json['RoleId'] as String?
      ..ProcessDocuments = (json['ProcessDocuments'] as List<dynamic>?)
          ?.map((e) => Document.fromJson(e as Map<String, dynamic>))
          .toList()
      ..DependentProcesses = json['DependentProcesses'] as String?
      ..CustomerSubCategoryId = json['CustomerSubCategoryId'] as String?
      ..CustomerCategoryId = json['CustomerCategoryId'] as String?
      ..EstDays = json['EstDays'] as int?
      ..PortionId = json['PortionId'] as String?
      ..OctabeesProcess = json['OctabeesProcess'] as String?
      ..GovernmentProcess = json['GovernmentProcess'] as String?
      ..DefoultDateTime = json['DefoultDateTime'] as int?
      ..TotalProcessCount = json['TotalProcessCount'] as int?
      ..IsOpen = json['IsOpen'] as bool?
      ..IsMilestone = json['IsMilestone'] as bool?
      ..UnitOfMeasurement = json['UnitOfMeasurement'] as String?
      ..WBSProcessStatusId = json['WBSProcessStatusId'] as String?
      ..MilestonePercentage = (json['MilestonePercentage'] as num?)?.toDouble();

Map<String, dynamic> _$OrderProcessVMToJson(OrderProcessVM instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'ProcessId': instance.ProcessId,
      'ProcessStatusId': instance.ProcessStatusId,
      'Name': instance.Name,
      'ProcessName': instance.ProcessName,
      'Owner': instance.Owner,
      'OwnerList': instance.OwnerList,
      'OwnerName': instance.OwnerName,
      'AssignTo': instance.AssignTo,
      'Remark': instance.Remark,
      'ESD': instance.ESD?.toIso8601String(),
      'ECD': instance.ECD?.toIso8601String(),
      'ASD': instance.ASD?.toIso8601String(),
      'NewASD': instance.NewASD?.toIso8601String(),
      'DocumentUploadRequired': instance.DocumentUploadRequired,
      'Location': instance.Location,
      'PortionName': instance.PortionName,
      'TaskCategoryId': instance.TaskCategoryId,
      'duration': instance.duration,
      'DurationDay': instance.DurationDay,
      'OntimeDay': instance.OntimeDay,
      'Progress': instance.Progress,
      'stESD': instance.stESD,
      'stECD': instance.stECD,
      'stASD': instance.stASD,
      'ACD': instance.ACD?.toIso8601String(),
      'stACD': instance.stACD,
      'JobId': instance.JobId,
      'OrderId': instance.OrderId,
      'ColorCode': instance.ColorCode,
      'ProcessStatusType': instance.ProcessStatusType,
      'ProcessForId': _$processForIdEnumMap[instance.ProcessForId],
      'ProcessLineId': instance.ProcessLineId,
      'CreateJob': instance.CreateJob,
      'ParentProcessStatusId': instance.ParentProcessStatusId,
      'ParentProcessStatusName': instance.ParentProcessStatusName,
      'Child': instance.Child?.map((e) => e.toJson()).toList(),
      'UserList': instance.UserList?.map((e) => e.toJson()).toList(),
      'ProcessStatusOrder': instance.ProcessStatusOrder,
      'SMS': instance.SMS,
      'TemplateId': instance.TemplateId,
      'Email': instance.Email,
      'TotalComponents': instance.TotalComponents,
      'RoleId': instance.RoleId,
      'ProcessDocuments':
          instance.ProcessDocuments?.map((e) => e.toJson()).toList(),
      'DependentProcesses': instance.DependentProcesses,
      'CustomerSubCategoryId': instance.CustomerSubCategoryId,
      'CustomerCategoryId': instance.CustomerCategoryId,
      'EstDays': instance.EstDays,
      'PortionId': instance.PortionId,
      'OctabeesProcess': instance.OctabeesProcess,
      'GovernmentProcess': instance.GovernmentProcess,
      'DefoultDateTime': instance.DefoultDateTime,
      'TotalProcessCount': instance.TotalProcessCount,
      'IsOpen': instance.IsOpen,
      'IsMilestone': instance.IsMilestone,
      'UnitOfMeasurement': instance.UnitOfMeasurement,
      'WBSProcessStatusId': instance.WBSProcessStatusId,
      'MilestonePercentage': instance.MilestonePercentage,
    };

const _$processForIdEnumMap = {
  processForId.CustomerOrder: 'CustomerOrder',
  processForId.Quotation: 'Quotation',
  processForId.PurchaseOrder: 'PurchaseOrder',
  processForId.Invoice: 'Invoice',
  processForId.Bill: 'Bill',
  processForId.Lead: 'Lead',
  processForId.Complaint: 'Complaint',
  processForId.ProformaInvoice: 'ProformaInvoice',
  processForId.CreditNote: 'CreditNote',
  processForId.ManufacturingOrder: 'ManufacturingOrder',
  processForId.Costing: 'Costing',
  processForId.SubOrder: 'SubOrder',
  processForId.MaterialRequisition: 'MaterialRequisition',
  processForId.RepairAndReplace: 'RepairAndReplace',
  processForId.RFQ: 'RFQ',
  processForId.PurchaseRequisition: 'PurchaseRequisition',
  processForId.POS: 'POS',
  processForId.Opportunity: 'Opportunity',
  processForId.CustomerOrderNew: 'CustomerOrderNew',
  processForId.QuotationPayment: 'QuotationPayment',
  processForId.CustomerOrderPayment: 'CustomerOrderPayment',
  processForId.InvoicePayment: 'InvoicePayment',
  processForId.ProformaInvoicePayment: 'ProformaInvoicePayment',
  processForId.PurchaseOrderPayment: 'PurchaseOrderPayment',
  processForId.BillPayment: 'BillPayment',
  processForId.Salary: 'Salary',
  processForId.Tender: 'Tender',
  processForId.DebitNote: 'DebitNote',
  processForId.Customer: 'Customer',
  processForId.PaymentRequest: 'PaymentRequest',
  processForId.Receipt: 'Receipt',
  processForId.OMProjects: 'OMProjects',
  processForId.Profile: 'Profile',
  processForId.Recruitment: 'Recruitment',
  processForId.Position: 'Position',
  processForId.Interview: 'Interview',
  processForId.AMC: 'AMC',
  processForId.ProductionPlanning: 'ProductionPlanning',
  processForId.JobWork: 'JobWork',
  processForId.TravelBooking: 'TravelBooking',
  processForId.SubProject: 'SubProject',
  processForId.PurchasePlanning: 'PurchasePlanning',
};

UserView _$UserViewFromJson(Map<String, dynamic> json) => UserView()
  ..Id = json['Id'] as String?
  ..Name = json['Name'] as String?
  ..ProcessStatusId = json['ProcessStatusId'] as String?
  ..UserIds =
      (json['UserIds'] as List<dynamic>?)?.map((e) => e as String).toList();

Map<String, dynamic> _$UserViewToJson(UserView instance) => <String, dynamic>{
      'Id': instance.Id,
      'Name': instance.Name,
      'ProcessStatusId': instance.ProcessStatusId,
      'UserIds': instance.UserIds,
    };

lookup _$lookupFromJson(Map<String, dynamic> json) => lookup()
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
  ..LookupCategoryId = json['LookupCategoryId'] as String?
  ..Name = json['Name'] as String?
  ..ParentId = json['ParentId'] as String?
  ..Order = json['Order'] as int?
  ..BusinessId = json['BusinessId'] as String?
  ..Value = json['Value'] as String?
  ..SubValue = json['SubValue'] as String?
  ..CategoryName = json['CategoryName'] as String?
  ..LookupCategory = json['LookupCategory'] == null
      ? null
      : lookupCategory.fromJson(json['LookupCategory'] as Map<String, dynamic>);

Map<String, dynamic> _$lookupToJson(lookup instance) => <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'LookupCategoryId': instance.LookupCategoryId,
      'Name': instance.Name,
      'ParentId': instance.ParentId,
      'Order': instance.Order,
      'BusinessId': instance.BusinessId,
      'Value': instance.Value,
      'SubValue': instance.SubValue,
      'CategoryName': instance.CategoryName,
      'LookupCategory': instance.LookupCategory?.toJson(),
    };

lookupCategory _$lookupCategoryFromJson(Map<String, dynamic> json) =>
    lookupCategory()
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
      ..CategoryName = json['CategoryName'] as String?
      ..BusinessID = json['BusinessID'] as String?
      ..TenantId = json['TenantId'] as String?;

Map<String, dynamic> _$lookupCategoryToJson(lookupCategory instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'CategoryName': instance.CategoryName,
      'BusinessID': instance.BusinessID,
      'TenantId': instance.TenantId,
    };

processStatus _$processStatusFromJson(Map<String, dynamic> json) =>
    processStatus()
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
      ..ProcessId = json['ProcessId'] as String?
      ..Status = json['Status'] as String?
      ..ParentProcessStatusId = json['ParentProcessStatusId'] as String?
      ..Isparallel = json['Isparallel'] as bool?
      ..ProcessStatusType = $enumDecodeNullable(
          _$processStatusTypeEnumMap, json['ProcessStatusType'])
      ..ProcessStatusOrder = json['ProcessStatusOrder'] as int?
      ..ColorCode = json['ColorCode'] as String?
      ..TaskCategoryId = json['TaskCategoryId'] as String?
      ..ResponsiblePerson = json['ResponsiblePerson'] as String?
      ..LeadTime = (json['LeadTime'] as num?)?.toDouble()
      ..DocumentUploadRequired = json['DocumentUploadRequired'] as bool?
      ..RoleId = json['RoleId'] as String?
      ..CustomerCategoryId = json['CustomerCategoryId'] as String?
      ..CustomerSubCategoryId = json['CustomerSubCategoryId'] as String?
      ..IsActive = json['IsActive'] as bool?
      ..MappedProcessId = json['MappedProcessId'] as String?
      ..EstDays = json['EstDays'] as int?
      ..IsDefaultStatus = json['IsDefaultStatus'] as bool?
      ..IsDisableFields = json['IsDisableFields'] as bool?
      ..PreviewPDF = json['PreviewPDF'] as bool?
      ..MappedProcessStatus = json['MappedProcessStatus'] as String?
      ..Process = json['Process'] == null
          ? null
          : process.fromJson(json['Process'] as Map<String, dynamic>)
      ..TenantId = json['TenantId'] as String?
      ..IsMilestone = json['IsMilestone'] as bool?
      ..ProgressStatus = json['ProgressStatus'] as String?
      ..MilestonePercentage = (json['MilestonePercentage'] as num?)?.toDouble()
      ..ProcessWeightage = (json['ProcessWeightage'] as num?)?.toDouble();

Map<String, dynamic> _$processStatusToJson(processStatus instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'ProcessId': instance.ProcessId,
      'Status': instance.Status,
      'ParentProcessStatusId': instance.ParentProcessStatusId,
      'Isparallel': instance.Isparallel,
      'ProcessStatusType':
          _$processStatusTypeEnumMap[instance.ProcessStatusType],
      'ProcessStatusOrder': instance.ProcessStatusOrder,
      'ColorCode': instance.ColorCode,
      'TaskCategoryId': instance.TaskCategoryId,
      'ResponsiblePerson': instance.ResponsiblePerson,
      'LeadTime': instance.LeadTime,
      'DocumentUploadRequired': instance.DocumentUploadRequired,
      'RoleId': instance.RoleId,
      'CustomerCategoryId': instance.CustomerCategoryId,
      'CustomerSubCategoryId': instance.CustomerSubCategoryId,
      'IsActive': instance.IsActive,
      'MappedProcessId': instance.MappedProcessId,
      'EstDays': instance.EstDays,
      'IsDefaultStatus': instance.IsDefaultStatus,
      'IsDisableFields': instance.IsDisableFields,
      'PreviewPDF': instance.PreviewPDF,
      'MappedProcessStatus': instance.MappedProcessStatus,
      'Process': instance.Process,
      'TenantId': instance.TenantId,
      'IsMilestone': instance.IsMilestone,
      'ProgressStatus': instance.ProgressStatus,
      'MilestonePercentage': instance.MilestonePercentage,
      'ProcessWeightage': instance.ProcessWeightage,
    };

const _$processStatusTypeEnumMap = {
  processStatusType.Status: 'Status',
  processStatusType.Stage: 'Stage',
  processStatusType.Both: 'Both',
};

process _$processFromJson(Map<String, dynamic> json) => process()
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
  ..ProcessFor = json['ProcessFor'] as String?
  ..IsParallel = json['IsParallel'] as bool?
  ..ProductLineId = json['ProductLineId'] as String?
  ..ProcessForId =
      $enumDecodeNullable(_$processForIdEnumMap, json['ProcessForId'])
  ..TenantId = json['TenantId'] as String?;

Map<String, dynamic> _$processToJson(process instance) => <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'ProcessFor': instance.ProcessFor,
      'IsParallel': instance.IsParallel,
      'ProductLineId': instance.ProductLineId,
      'ProcessForId': _$processForIdEnumMap[instance.ProcessForId],
      'TenantId': instance.TenantId,
    };

LeadList _$LeadListFromJson(Map<String, dynamic> json) => LeadList()
  ..RowCount = json['RowCount'] as int?
  ..CreatedBy = json['CreatedBy'] as String?
  ..Id = json['Id'] as String?
  ..LeadNo = json['LeadNo'] as int
  ..CompanyName = json['CompanyName'] as String?
  ..EntityName = json['EntityName'] as String?
  ..CompanyId = json['CompanyId'] as String?
  ..EntityId = json['EntityId'] as String?
  ..RightCode = json['RightCode'] as String?
  ..Email = json['Email'] as String?
  ..ContactName = json['ContactName'] as String?
  ..ContactNo = json['ContactNo'] as String?
  ..AlternateNo = json['AlternateNo'] as String?
  ..Country = json['Country'] as String?
  ..State = json['State'] as String?
  ..District = json['District'] as String?
  ..Taluka = json['Taluka'] as String?
  ..City = json['City'] as String?
  ..Quality = json['Quality'] as String?
  ..DealerName = json['DealerName'] as String?
  ..LeadAssignees = json['LeadAssignees'] as String?
  ..AdditionalFieldAns = json['AdditionalFieldAns'] as String?
  ..AdditionalFieldKilowattAns = json['AdditionalFieldKilowattAns'] as String?
  ..LostReason = json['LostReason'] as String?
  ..Address1 = json['Address1'] as String?
  ..Address2 = json['Address2'] as String?
  ..Zipcode = json['Zipcode'] as String?
  ..AboutUs = json['AboutUs'] as String?
  ..LeadStatus = json['LeadStatus'] as String?
  ..AssignTo = json['AssignTo'] as String?
  ..LeadSourceOther = json['LeadSourceOther'] as String?
  ..CurrencyId = json['CurrencyId'] as String?
  ..LeadAmount = (json['LeadAmount'] as num?)?.toDouble()
  ..Description = json['Description'] as String?
  ..Category = json['Category'] as String?
  ..CategoryName = json['CategoryName'] as String?
  ..LeadStatusName = json['LeadStatusName'] as String?
  ..SearchCompanyName = json['SearchCompanyName'] as String?
  ..ProductCategoryId = json['ProductCategoryId'] as String?
  ..LeadQualityId = json['LeadQualityId'] as String?
  ..ColorCode = json['ColorCode'] as String?
  ..DealerId = json['DealerId'] as String?
  ..CreatedDate = json['CreatedDate'] == null
      ? null
      : DateTime.parse(json['CreatedDate'] as String)
  ..LeadDate = json['LeadDate'] == null
      ? null
      : DateTime.parse(json['LeadDate'] as String)
  ..CreatedDateDateString = json['CreatedDateDateString'] as String?
  ..FullCustomerName = json['FullCustomerName'] as String?
  ..CurrencySign = json['CurrencySign'] as String?
  ..LeadPrefix = json['LeadPrefix'] as String?
  ..TaxNo = json['TaxNo'] as String?
  ..RegistrationNo = json['RegistrationNo'] as String?
  ..LeadPrefixNo = json['LeadPrefixNo'] as String?
  ..LostReasonName = json['LostReasonName'] as String?
  ..DistrictName = json['DistrictName'] as String?
  ..CityName = json['CityName'] as String?
  ..CountryName = json['CountryName'] as String?
  ..StateName = json['StateName'] as String?
  ..FullAddress = json['FullAddress'] as String?
  ..CustomerReference = json['CustomerReference'] as String?
  ..CustomerReferenceName = json['CustomerReferenceName'] as String?
  ..CustomerName = json['CustomerName'] as String?
  ..IsOpportunity = json['IsOpportunity'] as bool?
  ..SubCategory = json['SubCategory'] as String?
  ..Process = json['Process'] as String?
  ..EstimateClosingDate = json['EstimateClosingDate'] == null
      ? null
      : DateTime.parse(json['EstimateClosingDate'] as String)
  ..CreatedByName = json['CreatedByName'] as String?
  ..SubCategoryName = json['SubCategoryName'] as String?
  ..ProductLine = json['ProductLine'] as String?
  ..TerritoryId = json['TerritoryId'] as String?
  ..IsDisableFields = json['IsDisableFields'] as bool?
  ..NextFollowUpDate = json['NextFollowUpDate'] == null
      ? null
      : DateTime.parse(json['NextFollowUpDate'] as String)
  ..TaskCategoryId = json['TaskCategoryId'] as String?
  ..ProjectNumber = json['ProjectNumber'] as String?
  ..Salutation = json['Salutation'] as int?
  ..NextActivityDate = json['NextActivityDate'] == null
      ? null
      : DateTime.parse(json['NextActivityDate'] as String)
  ..ConvertedLeadNo = json['ConvertedLeadNo'] as String?
  ..AccountManagerId = json['AccountManagerId'] as String?
  ..AccountManagerName = json['AccountManagerName'] as String?
  ..IsDuplicateLead = json['IsDuplicateLead'] as bool?
  ..NotesCount = json['NotesCount'] as int
  ..BillingCompanyId = json['BillingCompanyId'] as String?
  ..IsApprovalPending = json['IsApprovalPending'] as int?
  ..ProjectTitle = json['ProjectTitle'] as String?;

Map<String, dynamic> _$LeadListToJson(LeadList instance) => <String, dynamic>{
      'RowCount': instance.RowCount,
      'CreatedBy': instance.CreatedBy,
      'Id': instance.Id,
      'LeadNo': instance.LeadNo,
      'CompanyName': instance.CompanyName,
      'EntityName': instance.EntityName,
      'CompanyId': instance.CompanyId,
      'EntityId': instance.EntityId,
      'RightCode': instance.RightCode,
      'Email': instance.Email,
      'ContactName': instance.ContactName,
      'ContactNo': instance.ContactNo,
      'AlternateNo': instance.AlternateNo,
      'Country': instance.Country,
      'State': instance.State,
      'District': instance.District,
      'Taluka': instance.Taluka,
      'City': instance.City,
      'Quality': instance.Quality,
      'DealerName': instance.DealerName,
      'LeadAssignees': instance.LeadAssignees,
      'AdditionalFieldAns': instance.AdditionalFieldAns,
      'AdditionalFieldKilowattAns': instance.AdditionalFieldKilowattAns,
      'LostReason': instance.LostReason,
      'Address1': instance.Address1,
      'Address2': instance.Address2,
      'Zipcode': instance.Zipcode,
      'AboutUs': instance.AboutUs,
      'LeadStatus': instance.LeadStatus,
      'AssignTo': instance.AssignTo,
      'LeadSourceOther': instance.LeadSourceOther,
      'CurrencyId': instance.CurrencyId,
      'LeadAmount': instance.LeadAmount,
      'Description': instance.Description,
      'Category': instance.Category,
      'CategoryName': instance.CategoryName,
      'LeadStatusName': instance.LeadStatusName,
      'SearchCompanyName': instance.SearchCompanyName,
      'ProductCategoryId': instance.ProductCategoryId,
      'LeadQualityId': instance.LeadQualityId,
      'ColorCode': instance.ColorCode,
      'DealerId': instance.DealerId,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'LeadDate': instance.LeadDate?.toIso8601String(),
      'CreatedDateDateString': instance.CreatedDateDateString,
      'FullCustomerName': instance.FullCustomerName,
      'CurrencySign': instance.CurrencySign,
      'LeadPrefix': instance.LeadPrefix,
      'TaxNo': instance.TaxNo,
      'RegistrationNo': instance.RegistrationNo,
      'LeadPrefixNo': instance.LeadPrefixNo,
      'LostReasonName': instance.LostReasonName,
      'DistrictName': instance.DistrictName,
      'CityName': instance.CityName,
      'CountryName': instance.CountryName,
      'StateName': instance.StateName,
      'FullAddress': instance.FullAddress,
      'CustomerReference': instance.CustomerReference,
      'CustomerReferenceName': instance.CustomerReferenceName,
      'CustomerName': instance.CustomerName,
      'IsOpportunity': instance.IsOpportunity,
      'SubCategory': instance.SubCategory,
      'Process': instance.Process,
      'EstimateClosingDate': instance.EstimateClosingDate?.toIso8601String(),
      'CreatedByName': instance.CreatedByName,
      'SubCategoryName': instance.SubCategoryName,
      'ProductLine': instance.ProductLine,
      'TerritoryId': instance.TerritoryId,
      'IsDisableFields': instance.IsDisableFields,
      'NextFollowUpDate': instance.NextFollowUpDate?.toIso8601String(),
      'TaskCategoryId': instance.TaskCategoryId,
      'ProjectNumber': instance.ProjectNumber,
      'Salutation': instance.Salutation,
      'NextActivityDate': instance.NextActivityDate?.toIso8601String(),
      'ConvertedLeadNo': instance.ConvertedLeadNo,
      'AccountManagerId': instance.AccountManagerId,
      'AccountManagerName': instance.AccountManagerName,
      'IsDuplicateLead': instance.IsDuplicateLead,
      'NotesCount': instance.NotesCount,
      'BillingCompanyId': instance.BillingCompanyId,
      'IsApprovalPending': instance.IsApprovalPending,
      'ProjectTitle': instance.ProjectTitle,
    };

LeadSearch _$LeadSearchFromJson(Map<String, dynamic> json) => LeadSearch()
  ..draw = json['draw'] as String
  ..length = json['length'] as int
  ..start = json['start'] as int
  ..Search = json['Search'] as String?
  ..PlId = json['PlId'] as String?
  ..CompanyName = json['CompanyName'] as String?
  ..FromDate = json['FromDate'] == null
      ? null
      : DateTime.parse(json['FromDate'] as String)
  ..ToDate =
      json['ToDate'] == null ? null : DateTime.parse(json['ToDate'] as String)
  ..Id = json['Id'] as String?
  ..Category = json['Category'] as String?
  ..LeadStatus = json['LeadStatus'] as String?
  ..LeadOwner = json['LeadOwner'] as String?
  ..ProductCategory = json['ProductCategory'] as String?
  ..LeadQuality = json['LeadQuality'] as String?
  ..Location = json['Location'] as String?
  ..Name = json['Name'] as String?
  ..BranchId = json['BranchId'] as String?
  ..Dealer = json['Dealer'] as String?
  ..LeadDate = json['LeadDate'] == null
      ? null
      : DateTime.parse(json['LeadDate'] as String)
  ..ContactName = json['ContactName'] as String?
  ..ContactNo = json['ContactNo'] as String?
  ..LeadNo = json['LeadNo'] as String?
  ..SortBy = json['SortBy'] as String?
  ..OrderBy = json['OrderBy'] as String?
  ..AboutUs = json['AboutUs'] as String?
  ..SortOrder = json['SortOrder'] as String?
  ..IsSearch = json['IsSearch'] as bool
  ..CustomerReference = json['CustomerReference'] as String?
  ..LeadType = json['LeadType'] as int
  ..SubCategory = json['SubCategory'] as String?
  ..EntityId = json['EntityId'] as String?
  ..UserState = json['UserState'] as int?
  ..OrderType = json['OrderType'] as String?
  ..LeadIdList =
      (json['LeadIdList'] as List<dynamic>).map((e) => e as String).toList()
  ..IsforApprovalLead = json['IsforApprovalLead'] as bool
  ..IsFromMobileAPP = json['IsFromMobileAPP'] as bool
  ..CommonSearch = json['CommonSearch'] as String?
  ..OtherSource = json['OtherSource'] as String?
  ..TerritoryId = json['TerritoryId'] as String?
  ..ProcessStatusId = json['ProcessStatusId'] as String?
  ..ProcessType = json['ProcessType'] as int?
  ..QuickSearch = json['QuickSearch'] as String?
  ..IsRequestForDuplicateLead = json['IsRequestForDuplicateLead'] as bool?
  ..isShowAllCustomer = json['isShowAllCustomer'] as bool?
  ..DuplicateLeadStatus = json['DuplicateLeadStatus'] as int
  ..UpdatedLeadId = json['UpdatedLeadId'] as String?
  ..BillingCompanyId = json['BillingCompanyId'] as String?
  ..ProductLineId = json['ProductLineId'] as String?;

Map<String, dynamic> _$LeadSearchToJson(LeadSearch instance) =>
    <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'CompanyName': instance.CompanyName,
      'FromDate': instance.FromDate?.toIso8601String(),
      'ToDate': instance.ToDate?.toIso8601String(),
      'Id': instance.Id,
      'Category': instance.Category,
      'LeadStatus': instance.LeadStatus,
      'LeadOwner': instance.LeadOwner,
      'ProductCategory': instance.ProductCategory,
      'LeadQuality': instance.LeadQuality,
      'Location': instance.Location,
      'Name': instance.Name,
      'BranchId': instance.BranchId,
      'Dealer': instance.Dealer,
      'LeadDate': instance.LeadDate?.toIso8601String(),
      'ContactName': instance.ContactName,
      'ContactNo': instance.ContactNo,
      'LeadNo': instance.LeadNo,
      'SortBy': instance.SortBy,
      'OrderBy': instance.OrderBy,
      'AboutUs': instance.AboutUs,
      'SortOrder': instance.SortOrder,
      'IsSearch': instance.IsSearch,
      'CustomerReference': instance.CustomerReference,
      'LeadType': instance.LeadType,
      'SubCategory': instance.SubCategory,
      'EntityId': instance.EntityId,
      'UserState': instance.UserState,
      'OrderType': instance.OrderType,
      'LeadIdList': instance.LeadIdList,
      'IsforApprovalLead': instance.IsforApprovalLead,
      'IsFromMobileAPP': instance.IsFromMobileAPP,
      'CommonSearch': instance.CommonSearch,
      'OtherSource': instance.OtherSource,
      'TerritoryId': instance.TerritoryId,
      'ProcessStatusId': instance.ProcessStatusId,
      'ProcessType': instance.ProcessType,
      'QuickSearch': instance.QuickSearch,
      'IsRequestForDuplicateLead': instance.IsRequestForDuplicateLead,
      'isShowAllCustomer': instance.isShowAllCustomer,
      'DuplicateLeadStatus': instance.DuplicateLeadStatus,
      'UpdatedLeadId': instance.UpdatedLeadId,
      'BillingCompanyId': instance.BillingCompanyId,
      'ProductLineId': instance.ProductLineId,
    };

LeadDetails _$LeadDetailsFromJson(Map<String, dynamic> json) => LeadDetails()
  ..leadList = json['leadList'] == null
      ? null
      : LeadList.fromJson(json['leadList'] as Map<String, dynamic>)
  ..lstBranchList = (json['lstBranchList'] as List<dynamic>?)
      ?.map((e) => Dropdown.fromJson(e as Map<String, dynamic>))
      .toList()
  ..lookupDroupDownList = json['lookupDroupDownList'] == null
      ? null
      : LookupDropDownList.fromJson(
          json['lookupDroupDownList'] as Map<String, dynamic>)
  ..HasProductLine = json['HasProductLine'] as bool?
  ..Leadstatus = (json['Leadstatus'] as List<dynamic>?)
      ?.map((e) => LeadStatusViewModel.fromJson(e as Map<String, dynamic>))
      .toList()
  ..ProcessList = (json['ProcessList'] as List<dynamic>?)
      ?.map((e) => OrderProcessViewModel.fromJson(e as Map<String, dynamic>))
      .toList()
  ..CategoryList = (json['CategoryList'] as List<dynamic>?)
      ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
      .toList()
  ..LastApprovalDetails = json['LastApprovalDetails'] == null
      ? null
      : LastApprovalDetailsModel.fromJson(
          json['LastApprovalDetails'] as Map<String, dynamic>)
  ..TerritoryList = (json['TerritoryList'] as List<dynamic>?)
      ?.map((e) => IDValuePair.fromJson(e as Map<String, dynamic>))
      .toList()
  ..SubCategoryList = (json['SubCategoryList'] as List<dynamic>?)
      ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
      .toList()
  ..ShippingAddress = json['ShippingAddress'] == null
      ? null
      : AddressModel.fromJson(json['ShippingAddress'] as Map<String, dynamic>);

Map<String, dynamic> _$LeadDetailsToJson(LeadDetails instance) =>
    <String, dynamic>{
      'leadList': instance.leadList?.toJson(),
      'lstBranchList': instance.lstBranchList?.map((e) => e.toJson()).toList(),
      'lookupDroupDownList': instance.lookupDroupDownList?.toJson(),
      'HasProductLine': instance.HasProductLine,
      'Leadstatus': instance.Leadstatus?.map((e) => e.toJson()).toList(),
      'ProcessList': instance.ProcessList?.map((e) => e.toJson()).toList(),
      'CategoryList': instance.CategoryList?.map((e) => e.toJson()).toList(),
      'LastApprovalDetails': instance.LastApprovalDetails?.toJson(),
      'TerritoryList': instance.TerritoryList?.map((e) => e.toJson()).toList(),
      'SubCategoryList':
          instance.SubCategoryList?.map((e) => e.toJson()).toList(),
      'ShippingAddress': instance.ShippingAddress?.toJson(),
    };

Dropdown _$DropdownFromJson(Map<String, dynamic> json) => Dropdown()
  ..id = json['id'] as String?
  ..label = json['label'] as String?
  ..Email = json['Email'] as String?;

Map<String, dynamic> _$DropdownToJson(Dropdown instance) => <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'Email': instance.Email,
    };

DropdownList _$DropdownListFromJson(Map<String, dynamic> json) => DropdownList()
  ..Id = json['Id'] as String?
  ..Name = json['Name'] as String?
  ..dropdownName = json['dropdownName'] as String?
  ..TabName = json['TabName'] as String?
  ..IsGSTEnable = json['IsGSTEnable'] as bool?
  ..ContactNo = json['ContactNo'] as String?
  ..ContactName = json['ContactName'] as String?
  ..SubValue = json['SubValue'] as String?
  ..ParentId = json['ParentId'] as String?
  ..EmpNo = json['EmpNo'] as String?
  ..ID = json['ID'] as String?
  ..LocaleString = json['LocaleString'] as String?
  ..IsActive = json['IsActive'] as bool?
  ..ProductCategoryId = json['ProductCategoryId'] as String?
  ..UserRoles = json['UserRoles'] as String?;

Map<String, dynamic> _$DropdownListToJson(DropdownList instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'Name': instance.Name,
      'dropdownName': instance.dropdownName,
      'TabName': instance.TabName,
      'IsGSTEnable': instance.IsGSTEnable,
      'ContactNo': instance.ContactNo,
      'ContactName': instance.ContactName,
      'SubValue': instance.SubValue,
      'ParentId': instance.ParentId,
      'EmpNo': instance.EmpNo,
      'ID': instance.ID,
      'LocaleString': instance.LocaleString,
      'IsActive': instance.IsActive,
      'ProductCategoryId': instance.ProductCategoryId,
      'UserRoles': instance.UserRoles,
    };

LookupDropDownList _$LookupDropDownListFromJson(Map<String, dynamic> json) =>
    LookupDropDownList()
      ..StateList = (json['StateList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..DistrictList = (json['DistrictList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..TalukaList = (json['TalukaList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..CityList = (json['CityList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$LookupDropDownListToJson(LookupDropDownList instance) =>
    <String, dynamic>{
      'StateList': instance.StateList?.map((e) => e.toJson()).toList(),
      'DistrictList': instance.DistrictList?.map((e) => e.toJson()).toList(),
      'TalukaList': instance.TalukaList?.map((e) => e.toJson()).toList(),
      'CityList': instance.CityList?.map((e) => e.toJson()).toList(),
    };

LeadStatusViewModel _$LeadStatusViewModelFromJson(Map<String, dynamic> json) =>
    LeadStatusViewModel()
      ..Id = json['Id'] as String?
      ..Name = json['Name'] as String?
      ..ColorCode = json['ColorCode'] as String?
      ..Type = json['Type'] as int?
      ..MappedProcessId = json['MappedProcessId'] as String?
      ..IsDisableFields = json['IsDisableFields'] as bool?
      ..ProcessStatusId = json['ProcessStatusId'] as String?
      ..CustomerCategoryId = json['CustomerCategoryId'] as String?
      ..CustomerSubCategoryId = json['CustomerSubCategoryId'] as String?
      ..DependentStatusId = json['DependentStatusId'] as String?;

Map<String, dynamic> _$LeadStatusViewModelToJson(
        LeadStatusViewModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'Name': instance.Name,
      'ColorCode': instance.ColorCode,
      'Type': instance.Type,
      'MappedProcessId': instance.MappedProcessId,
      'IsDisableFields': instance.IsDisableFields,
      'ProcessStatusId': instance.ProcessStatusId,
      'CustomerCategoryId': instance.CustomerCategoryId,
      'CustomerSubCategoryId': instance.CustomerSubCategoryId,
      'DependentStatusId': instance.DependentStatusId,
    };

OrderProcessViewModel _$OrderProcessViewModelFromJson(
        Map<String, dynamic> json) =>
    OrderProcessViewModel()
      ..Id = json['Id'] as String?
      ..ProcessId = json['ProcessId'] as String?
      ..ProcessStatusId = json['ProcessStatusId'] as String?
      ..Name = json['Name'] as String?
      ..ProcessName = json['ProcessName'] as String?
      ..Owner = json['Owner'] as String?
      ..OwnerList = (json['OwnerList'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList()
      ..OwnerName = json['OwnerName'] as String?
      ..AssignTo = json['AssignTo'] as String?
      ..Remark = json['Remark'] as String?
      ..ESD = json['ESD'] == null ? null : DateTime.parse(json['ESD'] as String)
      ..ECD = json['ECD'] == null ? null : DateTime.parse(json['ECD'] as String)
      ..ASD = json['ASD'] == null ? null : DateTime.parse(json['ASD'] as String)
      ..NewASD = json['NewASD'] == null
          ? null
          : DateTime.parse(json['NewASD'] as String)
      ..DocumentUploadRequired = json['DocumentUploadRequired'] as bool?
      ..Location = json['Location'] as String?
      ..PortionName = json['PortionName'] as String?
      ..TaskCategoryId = json['TaskCategoryId'] as String?
      ..duration = json['duration'] as int?
      ..DurationDay = json['DurationDay'] as String?
      ..OntimeDay = json['OntimeDay'] as String?
      ..Progress = (json['Progress'] as num?)?.toDouble()
      ..stESD = json['stESD'] as String?
      ..stECD = json['stECD'] as String?
      ..stASD = json['stASD'] as String?
      ..ACD = json['ACD'] == null ? null : DateTime.parse(json['ACD'] as String)
      ..stACD = json['stACD'] as String?
      ..JobId = json['JobId'] as String?
      ..OrderId = json['OrderId'] as String?
      ..ColorCode = json['ColorCode'] as String?
      ..ProcessStatusType = json['ProcessStatusType'] as int?
      ..OnTimeDays = json['OnTimeDays'] as int?
      ..EstimatedDays = json['EstimatedDays'] as int?
      ..ProcessLineId = json['ProcessLineId'] as String?
      ..CreateJob = json['CreateJob'] as String?
      ..ParentProcessStatusId = json['ParentProcessStatusId'] as String?
      ..ParentProcessStatusName = json['ParentProcessStatusName'] as String?
      ..Child = (json['Child'] as List<dynamic>?)
          ?.map(
              (e) => OrderProcessViewModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ProcessStatusOrder = json['ProcessStatusOrder'] as int?
      ..SMS = json['SMS'] as bool?
      ..TemplateId = json['TemplateId'] as String?
      ..Email = json['Email'] as bool?
      ..TotalComponents = (json['TotalComponents'] as num?)?.toDouble()
      ..RoleId = json['RoleId'] as String?
      ..DependentProcesses = json['DependentProcesses'] as String?
      ..CustomerSubCategoryId = json['CustomerSubCategoryId'] as String?
      ..CustomerCategoryId = json['CustomerCategoryId'] as String?
      ..EstDays = json['EstDays'] as int?
      ..PortionId = json['PortionId'] as String?
      ..OctabeesProcess = json['OctabeesProcess'] as String?
      ..GovernmentProcess = json['GovernmentProcess'] as String?
      ..DefoultDateTime = json['DefoultDateTime'] as int?
      ..TotalProcessCount = json['TotalProcessCount'] as int?
      ..IsOpen = json['IsOpen'] as bool?
      ..IsMilestone = json['IsMilestone'] as bool?
      ..IsParent = json['IsParent'] as bool?
      ..UnitOfMeasurement = json['UnitOfMeasurement'] as String?
      ..WBSProcessStatusId = json['WBSProcessStatusId'] as String?
      ..Value = json['Value'] as String?
      ..ProcessNumber = json['ProcessNumber'] as String?;

Map<String, dynamic> _$OrderProcessViewModelToJson(
        OrderProcessViewModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'ProcessId': instance.ProcessId,
      'ProcessStatusId': instance.ProcessStatusId,
      'Name': instance.Name,
      'ProcessName': instance.ProcessName,
      'Owner': instance.Owner,
      'OwnerList': instance.OwnerList,
      'OwnerName': instance.OwnerName,
      'AssignTo': instance.AssignTo,
      'Remark': instance.Remark,
      'ESD': instance.ESD?.toIso8601String(),
      'ECD': instance.ECD?.toIso8601String(),
      'ASD': instance.ASD?.toIso8601String(),
      'NewASD': instance.NewASD?.toIso8601String(),
      'DocumentUploadRequired': instance.DocumentUploadRequired,
      'Location': instance.Location,
      'PortionName': instance.PortionName,
      'TaskCategoryId': instance.TaskCategoryId,
      'duration': instance.duration,
      'DurationDay': instance.DurationDay,
      'OntimeDay': instance.OntimeDay,
      'Progress': instance.Progress,
      'stESD': instance.stESD,
      'stECD': instance.stECD,
      'stASD': instance.stASD,
      'ACD': instance.ACD?.toIso8601String(),
      'stACD': instance.stACD,
      'JobId': instance.JobId,
      'OrderId': instance.OrderId,
      'ColorCode': instance.ColorCode,
      'ProcessStatusType': instance.ProcessStatusType,
      'OnTimeDays': instance.OnTimeDays,
      'EstimatedDays': instance.EstimatedDays,
      'ProcessLineId': instance.ProcessLineId,
      'CreateJob': instance.CreateJob,
      'ParentProcessStatusId': instance.ParentProcessStatusId,
      'ParentProcessStatusName': instance.ParentProcessStatusName,
      'Child': instance.Child?.map((e) => e.toJson()).toList(),
      'ProcessStatusOrder': instance.ProcessStatusOrder,
      'SMS': instance.SMS,
      'TemplateId': instance.TemplateId,
      'Email': instance.Email,
      'TotalComponents': instance.TotalComponents,
      'RoleId': instance.RoleId,
      'DependentProcesses': instance.DependentProcesses,
      'CustomerSubCategoryId': instance.CustomerSubCategoryId,
      'CustomerCategoryId': instance.CustomerCategoryId,
      'EstDays': instance.EstDays,
      'PortionId': instance.PortionId,
      'OctabeesProcess': instance.OctabeesProcess,
      'GovernmentProcess': instance.GovernmentProcess,
      'DefoultDateTime': instance.DefoultDateTime,
      'TotalProcessCount': instance.TotalProcessCount,
      'IsOpen': instance.IsOpen,
      'IsMilestone': instance.IsMilestone,
      'IsParent': instance.IsParent,
      'UnitOfMeasurement': instance.UnitOfMeasurement,
      'WBSProcessStatusId': instance.WBSProcessStatusId,
      'Value': instance.Value,
      'ProcessNumber': instance.ProcessNumber,
    };

IDValuePair _$IDValuePairFromJson(Map<String, dynamic> json) => IDValuePair()
  ..ID = json['ID'] as String?
  ..IdString = json['IdString'] as String?
  ..Name = json['Name'] as String?
  ..Order = json['Order'] as int?
  ..EmployeeId = json['EmployeeId'] as String?
  ..Template = json['Template'] as String?
  ..TermsTemplate = json['TermsTemplate'] as bool?
  ..RefrenceId = json['RefrenceId'] as String?
  ..WorkCenterId = json['WorkCenterId'] as String?
  ..ParentId = json['ParentId'] as String?
  ..IsProductSelected = json['IsProductSelected'] as bool?
  ..CategoryType = json['CategoryType'] as String?
  ..BranchId = json['BranchId'] as String?
  ..LookupCategoryId = json['LookupCategoryId'] as String?
  ..Gender = json['Gender'] as String?
  ..UserType = json['UserType'] as String?
  ..ApprovalWorkflowId = json['ApprovalWorkflowId'] as String?
  ..IsDefaultLocation = json['IsDefaultLocation'] as bool?
  ..MaritalStatus = json['MaritalStatus'] as String?
  ..Id = json['Id'] as String?
  ..SubValue = json['SubValue'] as String?
  ..Value = json['Value'] as String?
  ..IsDelete = json['IsDelete'] as bool?
  ..OrderNo = json['OrderNo'] as String?
  ..VehicalNumber = json['VehicalNumber'] as String?
  ..TransporterName = json['TransporterName'] as String?
  ..IsActive = json['IsActive'] as bool?
  ..userId = json['userId'] as String?;

Map<String, dynamic> _$IDValuePairToJson(IDValuePair instance) =>
    <String, dynamic>{
      'ID': instance.ID,
      'IdString': instance.IdString,
      'Name': instance.Name,
      'Order': instance.Order,
      'EmployeeId': instance.EmployeeId,
      'Template': instance.Template,
      'TermsTemplate': instance.TermsTemplate,
      'RefrenceId': instance.RefrenceId,
      'WorkCenterId': instance.WorkCenterId,
      'ParentId': instance.ParentId,
      'IsProductSelected': instance.IsProductSelected,
      'CategoryType': instance.CategoryType,
      'BranchId': instance.BranchId,
      'LookupCategoryId': instance.LookupCategoryId,
      'Gender': instance.Gender,
      'UserType': instance.UserType,
      'ApprovalWorkflowId': instance.ApprovalWorkflowId,
      'IsDefaultLocation': instance.IsDefaultLocation,
      'MaritalStatus': instance.MaritalStatus,
      'Id': instance.Id,
      'SubValue': instance.SubValue,
      'Value': instance.Value,
      'IsDelete': instance.IsDelete,
      'OrderNo': instance.OrderNo,
      'VehicalNumber': instance.VehicalNumber,
      'TransporterName': instance.TransporterName,
      'IsActive': instance.IsActive,
      'userId': instance.userId,
    };

StateViewModel _$StateViewModelFromJson(Map<String, dynamic> json) =>
    StateViewModel()
      ..Id = json['Id'] as String?
      ..StateId = json['StateId'] as String?
      ..Name = json['Name'] as String?
      ..ParentId = json['ParentId'] as String?
      ..Order = json['Order'] as int?;

Map<String, dynamic> _$StateViewModelToJson(StateViewModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'StateId': instance.StateId,
      'Name': instance.Name,
      'ParentId': instance.ParentId,
      'Order': instance.Order,
    };

DistrictViewModel _$DistrictViewModelFromJson(Map<String, dynamic> json) =>
    DistrictViewModel()
      ..Id = json['Id'] as String?
      ..DistrictId = json['DistrictId'] as String?
      ..Name = json['Name'] as String?
      ..ParentId = json['ParentId'] as String?
      ..Order = json['Order'] as int?;

Map<String, dynamic> _$DistrictViewModelToJson(DistrictViewModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'DistrictId': instance.DistrictId,
      'Name': instance.Name,
      'ParentId': instance.ParentId,
      'Order': instance.Order,
    };

TalukaViewModel _$TalukaViewModelFromJson(Map<String, dynamic> json) =>
    TalukaViewModel()
      ..Id = json['Id'] as String?
      ..TalukaId = json['TalukaId'] as String?
      ..Name = json['Name'] as String?
      ..ParentId = json['ParentId'] as String?
      ..Order = json['Order'] as int?;

Map<String, dynamic> _$TalukaViewModelToJson(TalukaViewModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'TalukaId': instance.TalukaId,
      'Name': instance.Name,
      'ParentId': instance.ParentId,
      'Order': instance.Order,
    };

CityViewModel _$CityViewModelFromJson(Map<String, dynamic> json) =>
    CityViewModel()
      ..Id = json['Id'] as String?
      ..CityId = json['CityId'] as String?
      ..Name = json['Name'] as String?
      ..ParentId = json['ParentId'] as String?
      ..Order = json['Order'] as int?;

Map<String, dynamic> _$CityViewModelToJson(CityViewModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'CityId': instance.CityId,
      'Name': instance.Name,
      'ParentId': instance.ParentId,
      'Order': instance.Order,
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

CsvLead _$CsvLeadFromJson(Map<String, dynamic> json) => CsvLead()
  ..RowCount = json['RowCount'] as int?
  ..Id = json['Id'] as String?
  ..ProductLineId = json['ProductLineId'] as String?
  ..LeadPrefix = json['LeadPrefix'] as String?
  ..CustomerName = json['CustomerName'] as String?
  ..EmailId = json['EmailId'] as String?
  ..ContactName = json['ContactName'] as String?
  ..ContactNo = json['ContactNo'] as String?
  ..AlternateNo = json['AlternateNo'] as String?
  ..CategoryName = json['CategoryName'] as String?
  ..Country = json['Country'] as String?
  ..State = json['State'] as String?
  ..District = json['District'] as String?
  ..Taluka = json['Taluka'] as String?
  ..City = json['City'] as String?
  ..Address1 = json['Address1'] as String?
  ..Address2 = json['Address2'] as String?
  ..Zipcode = json['Zipcode'] as String?
  ..AboutUs = json['AboutUs'] as String?
  ..AssignTo = json['AssignTo'] as String?
  ..LeadAmount = (json['LeadAmount'] as num?)?.toDouble()
  ..ProductLine = json['ProductLine'] as String?
  ..Status = json['Status'] as String?
  ..ColorCode = json['ColorCode'] as String?
  ..LeadQuality = json['LeadQuality'] as String?
  ..OtherSource = json['OtherSource'] as String?
  ..Dealer = json['Dealer'] as String?
  ..Description = json['Description'] as String?
  ..DealerName = json['DealerName'] as String?
  ..FullCustomerName = json['FullCustomerName'] as String?
  ..FullAddress = json['FullAddress'] as String?
  ..IsLeadOwner = json['IsLeadOwner'] as int?
  ..AllowDuplicateLead = json['AllowDuplicateLead'] as String?
  ..SubCategory = json['SubCategory'] as String?
  ..LeadSource = json['LeadSource'] as String?
  ..WithCategory = json['WithCategory'] as String?
  ..WithoutCategory = json['WithoutCategory'] as String?
  ..Salutation = json['Salutation'] as int?
  ..ProductCode = json['ProductCode'] as String?
  ..Qty = json['Qty'] as String?
  ..UOM = json['UOM'] as String?
  ..ProductDescription = json['ProductDescription'] as String?
  ..EntityNo = json['EntityNo'] as int?
  ..EntityCode = json['EntityCode'] as String?
  ..CustomerCategoryId = json['CustomerCategoryId'] as String?
  ..CustomerSubCategoryId = json['CustomerSubCategoryId'] as String?
  ..LeadDate = json['LeadDate'] == null
      ? null
      : DateTime.parse(json['LeadDate'] as String)
  ..stLeadDate = json['stLeadDate'] as String?
  ..AdditionalFields = (json['AdditionalFields'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as String),
  )
  ..additionalFieldsData = (json['additionalFieldsData'] as List<dynamic>?)
      ?.map((e) => AdditionalFieldData.fromJson(e as Map<String, dynamic>))
      .toList()
  ..additionalFieldAnswerList = (json['additionalFieldAnswerList']
          as List<dynamic>?)
      ?.map(
          (e) => AdditionalFieldAnswerList.fromJson(e as Map<String, dynamic>))
      .toList()
  ..Quotation = json['Quotation'] as String?
  ..CustomerOrder = json['CustomerOrder'] as String?
  ..Costing = json['Costing'] as String?
  ..RegistrationNo = json['RegistrationNo'] as String?
  ..TaxNo = json['TaxNo'] as String?
  ..Products = json['Products'] as String?
  ..CountryId = json['CountryId'] as String?
  ..StateId = json['StateId'] as String?
  ..DistrictId = json['DistrictId'] as String?
  ..TalukaId = json['TalukaId'] as String?
  ..CityId = json['CityId'] as String?
  ..BillingCompany = json['BillingCompany'] as String?
  ..AccountManagerName = json['AccountManagerName'] as String?
  ..Notes = json['Notes'] as String?
  ..EntityType = json['EntityType'] as String?;

Map<String, dynamic> _$CsvLeadToJson(CsvLead instance) => <String, dynamic>{
      'RowCount': instance.RowCount,
      'Id': instance.Id,
      'ProductLineId': instance.ProductLineId,
      'LeadPrefix': instance.LeadPrefix,
      'CustomerName': instance.CustomerName,
      'EmailId': instance.EmailId,
      'ContactName': instance.ContactName,
      'ContactNo': instance.ContactNo,
      'AlternateNo': instance.AlternateNo,
      'CategoryName': instance.CategoryName,
      'Country': instance.Country,
      'State': instance.State,
      'District': instance.District,
      'Taluka': instance.Taluka,
      'City': instance.City,
      'Address1': instance.Address1,
      'Address2': instance.Address2,
      'Zipcode': instance.Zipcode,
      'AboutUs': instance.AboutUs,
      'AssignTo': instance.AssignTo,
      'LeadAmount': instance.LeadAmount,
      'ProductLine': instance.ProductLine,
      'Status': instance.Status,
      'ColorCode': instance.ColorCode,
      'LeadQuality': instance.LeadQuality,
      'OtherSource': instance.OtherSource,
      'Dealer': instance.Dealer,
      'Description': instance.Description,
      'DealerName': instance.DealerName,
      'FullCustomerName': instance.FullCustomerName,
      'FullAddress': instance.FullAddress,
      'IsLeadOwner': instance.IsLeadOwner,
      'AllowDuplicateLead': instance.AllowDuplicateLead,
      'SubCategory': instance.SubCategory,
      'LeadSource': instance.LeadSource,
      'WithCategory': instance.WithCategory,
      'WithoutCategory': instance.WithoutCategory,
      'Salutation': instance.Salutation,
      'ProductCode': instance.ProductCode,
      'Qty': instance.Qty,
      'UOM': instance.UOM,
      'ProductDescription': instance.ProductDescription,
      'EntityNo': instance.EntityNo,
      'EntityCode': instance.EntityCode,
      'CustomerCategoryId': instance.CustomerCategoryId,
      'CustomerSubCategoryId': instance.CustomerSubCategoryId,
      'LeadDate': instance.LeadDate?.toIso8601String(),
      'stLeadDate': instance.stLeadDate,
      'AdditionalFields': instance.AdditionalFields,
      'additionalFieldsData':
          instance.additionalFieldsData?.map((e) => e.toJson()).toList(),
      'additionalFieldAnswerList':
          instance.additionalFieldAnswerList?.map((e) => e.toJson()).toList(),
      'Quotation': instance.Quotation,
      'CustomerOrder': instance.CustomerOrder,
      'Costing': instance.Costing,
      'RegistrationNo': instance.RegistrationNo,
      'TaxNo': instance.TaxNo,
      'Products': instance.Products,
      'CountryId': instance.CountryId,
      'StateId': instance.StateId,
      'DistrictId': instance.DistrictId,
      'TalukaId': instance.TalukaId,
      'CityId': instance.CityId,
      'BillingCompany': instance.BillingCompany,
      'AccountManagerName': instance.AccountManagerName,
      'Notes': instance.Notes,
      'EntityType': instance.EntityType,
    };

AdditionalFieldData _$AdditionalFieldDataFromJson(Map<String, dynamic> json) =>
    AdditionalFieldData()
      ..FieldName = json['FieldName'] as String?
      ..Answer = json['Answer'] as String?;

Map<String, dynamic> _$AdditionalFieldDataToJson(
        AdditionalFieldData instance) =>
    <String, dynamic>{
      'FieldName': instance.FieldName,
      'Answer': instance.Answer,
    };

AdditionalFieldAnswerList _$AdditionalFieldAnswerListFromJson(
        Map<String, dynamic> json) =>
    AdditionalFieldAnswerList()
      ..Id = json['Id'] as String?
      ..AdditionalFieldId = json['AdditionalFieldId'] as String?
      ..Answer = json['Answer'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..PurchaseOrderId = json['PurchaseOrderId'] as String?
      ..FieldName = json['FieldName'] as String?
      ..GroupId = json['GroupId'] as String?
      ..GroupName = json['GroupName'] as String?
      ..Order = json['Order'] as int?
      ..AdditionalFieldsId = json['AdditionalFieldsId'] as String?
      ..AdditionalFieldAnswerId = json['AdditionalFieldAnswerId'] as String?
      ..FieldType = json['FieldType'] as String?
      ..IsMandatory = json['IsMandatory'] as bool?;

Map<String, dynamic> _$AdditionalFieldAnswerListToJson(
        AdditionalFieldAnswerList instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'AdditionalFieldId': instance.AdditionalFieldId,
      'Answer': instance.Answer,
      'ReferenceId': instance.ReferenceId,
      'PurchaseOrderId': instance.PurchaseOrderId,
      'FieldName': instance.FieldName,
      'GroupId': instance.GroupId,
      'GroupName': instance.GroupName,
      'Order': instance.Order,
      'AdditionalFieldsId': instance.AdditionalFieldsId,
      'AdditionalFieldAnswerId': instance.AdditionalFieldAnswerId,
      'FieldType': instance.FieldType,
      'IsMandatory': instance.IsMandatory,
    };

DropdownSearch _$DropdownSearchFromJson(Map<String, dynamic> json) =>
    DropdownSearch()
      ..Id = json['Id'] as String?
      ..Type = json['Type'] as String?
      ..BranchId = json['BranchId'] as String?
      ..TabName = json['TabName'] as String?
      ..UserRole = json['UserRole'] as String?
      ..OrderId = json['OrderId'] as String?;

Map<String, dynamic> _$DropdownSearchToJson(DropdownSearch instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'Type': instance.Type,
      'BranchId': instance.BranchId,
      'TabName': instance.TabName,
      'UserRole': instance.UserRole,
      'OrderId': instance.OrderId,
    };

DropDownDataList _$DropDownDataListFromJson(Map<String, dynamic> json) =>
    DropDownDataList()
      ..CategoryList = (json['CategoryList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..SubCategoryList = (json['SubCategoryList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ProductLineList = (json['ProductLineList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..LeadQualityList = (json['LeadQualityList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..LeadSourceList = (json['LeadSourceList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..DealerList = (json['DealerList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..OwnerList = (json['OwnerList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ContractorList = (json['ContractorList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..CallStatusList = (json['CallStatusList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..TaskCategoryList = (json['TaskCategoryList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..JobStatusList = (json['JobStatusList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..BranchLists = (json['BranchLists'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..EntityList = (json['EntityList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ProductCategoryList = (json['ProductCategoryList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ProductList = (json['ProductList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ProductvariantList = (json['ProductvariantList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ChequeStatusTypeList = (json['ChequeStatusTypeList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..WorkTypeList = (json['WorkTypeList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..DesignationList = (json['DesignationList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..EmployeeList = (json['EmployeeList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..LostReasonList = (json['LostReasonList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..CurrencyList = (json['CurrencyList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..TDSList = (json['TDSList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..TransportationTerms = (json['TransportationTerms'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..PaymentTerms = (json['PaymentTerms'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..TCSList = (json['TCSList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..CommissionTypeList = (json['CommissionTypeList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..CityList = (json['CityList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..DepartmentList = (json['DepartmentList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..MappedTemplateList = (json['MappedTemplateList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..StateList = (json['StateList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..KRAList = (json['KRAList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..TypeList = (json['TypeList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..BillingCompanyList = (json['BillingCompanyList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..DeactivatedOwnerList = (json['DeactivatedOwnerList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ProgressStatus = (json['ProgressStatus'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..CountryList = (json['CountryList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..objSettingValues = (json['objSettingValues'] as List<dynamic>?)
          ?.map((e) => IDValuePair.fromJson(e as Map<String, dynamic>))
          .toList()
      ..DealerId = json['DealerId'] as String?;

Map<String, dynamic> _$DropDownDataListToJson(DropDownDataList instance) =>
    <String, dynamic>{
      'CategoryList': instance.CategoryList?.map((e) => e.toJson()).toList(),
      'SubCategoryList':
          instance.SubCategoryList?.map((e) => e.toJson()).toList(),
      'ProductLineList':
          instance.ProductLineList?.map((e) => e.toJson()).toList(),
      'LeadQualityList':
          instance.LeadQualityList?.map((e) => e.toJson()).toList(),
      'LeadSourceList':
          instance.LeadSourceList?.map((e) => e.toJson()).toList(),
      'DealerList': instance.DealerList?.map((e) => e.toJson()).toList(),
      'OwnerList': instance.OwnerList?.map((e) => e.toJson()).toList(),
      'ContractorList':
          instance.ContractorList?.map((e) => e.toJson()).toList(),
      'CallStatusList':
          instance.CallStatusList?.map((e) => e.toJson()).toList(),
      'TaskCategoryList':
          instance.TaskCategoryList?.map((e) => e.toJson()).toList(),
      'JobStatusList': instance.JobStatusList?.map((e) => e.toJson()).toList(),
      'BranchLists': instance.BranchLists?.map((e) => e.toJson()).toList(),
      'EntityList': instance.EntityList?.map((e) => e.toJson()).toList(),
      'ProductCategoryList':
          instance.ProductCategoryList?.map((e) => e.toJson()).toList(),
      'ProductList': instance.ProductList?.map((e) => e.toJson()).toList(),
      'ProductvariantList':
          instance.ProductvariantList?.map((e) => e.toJson()).toList(),
      'ChequeStatusTypeList':
          instance.ChequeStatusTypeList?.map((e) => e.toJson()).toList(),
      'WorkTypeList': instance.WorkTypeList?.map((e) => e.toJson()).toList(),
      'DesignationList':
          instance.DesignationList?.map((e) => e.toJson()).toList(),
      'EmployeeList': instance.EmployeeList?.map((e) => e.toJson()).toList(),
      'LostReasonList':
          instance.LostReasonList?.map((e) => e.toJson()).toList(),
      'CurrencyList': instance.CurrencyList?.map((e) => e.toJson()).toList(),
      'TDSList': instance.TDSList?.map((e) => e.toJson()).toList(),
      'TransportationTerms':
          instance.TransportationTerms?.map((e) => e.toJson()).toList(),
      'PaymentTerms': instance.PaymentTerms?.map((e) => e.toJson()).toList(),
      'TCSList': instance.TCSList?.map((e) => e.toJson()).toList(),
      'CommissionTypeList':
          instance.CommissionTypeList?.map((e) => e.toJson()).toList(),
      'CityList': instance.CityList?.map((e) => e.toJson()).toList(),
      'DepartmentList':
          instance.DepartmentList?.map((e) => e.toJson()).toList(),
      'MappedTemplateList':
          instance.MappedTemplateList?.map((e) => e.toJson()).toList(),
      'StateList': instance.StateList?.map((e) => e.toJson()).toList(),
      'KRAList': instance.KRAList?.map((e) => e.toJson()).toList(),
      'TypeList': instance.TypeList?.map((e) => e.toJson()).toList(),
      'BillingCompanyList':
          instance.BillingCompanyList?.map((e) => e.toJson()).toList(),
      'DeactivatedOwnerList':
          instance.DeactivatedOwnerList?.map((e) => e.toJson()).toList(),
      'ProgressStatus':
          instance.ProgressStatus?.map((e) => e.toJson()).toList(),
      'CountryList': instance.CountryList?.map((e) => e.toJson()).toList(),
      'objSettingValues':
          instance.objSettingValues?.map((e) => e.toJson()).toList(),
      'DealerId': instance.DealerId,
    };

ProductList _$ProductListFromJson(Map<String, dynamic> json) => ProductList()
  ..RowCount = json['RowCount'] as int?
  ..Id = json['Id'] as String?
  ..Code = json['Code'] as String?
  ..Name = json['Name'] as String?
  ..ProductCategoryId = json['ProductCategoryId'] as String?
  ..ProductManufacturerId = json['ProductManufacturerId'] as String?
  ..ProductManufacturer = json['ProductManufacturer'] as String?
  ..Price = (json['Price'] as num?)?.toDouble()
  ..PurchasePrice = (json['PurchasePrice'] as num?)?.toDouble()
  ..ProductRate = (json['ProductRate'] as num?)?.toDouble()
  ..SalePrice = (json['SalePrice'] as num?)?.toDouble()
  ..TaxPercentage = json['TaxPercentage'] as String?
  ..IsForSale = json['IsForSale'] as bool?
  ..IsForPurchase = json['IsForPurchase'] as bool?
  ..IsForGroupProduct = json['IsForGroupProduct'] as bool?
  ..GroupProductId = json['GroupProductId'] as String?
  ..CreateById = json['CreateById'] as String?
  ..CreatedDate = json['CreatedDate'] as String?
  ..Description = json['Description'] as String?
  ..CurrentStock = json['CurrentStock'] as int?
  ..LowStockQuantity = json['LowStockQuantity'] as int?
  ..HSNCode = json['HSNCode'] as String?
  ..TaxId = json['TaxId'] as String?
  ..UnitOfMeasurement = json['UnitOfMeasurement'] as String?
  ..UnitOfMeasurementString = json['UnitOfMeasurementString'] as String?
  ..ProductCategory = json['ProductCategory'] as String?
  ..ProductCode = json['ProductCode'] as String?
  ..ProductVariantId = json['ProductVariantId'] as String?
  ..VariantNo = json['VariantNo'] as int?
  ..IsForProduction = json['IsForProduction'] as bool?
  ..IsForTrackInventory = json['IsForTrackInventory'] as bool?
  ..IsForBatchNo = json['IsForBatchNo'] as bool?
  ..IsActive = json['IsActive'] as bool?
  ..UnitConvertionId = json['UnitConvertionId'] as String?
  ..AvailableStock = (json['AvailableStock'] as num?)?.toDouble()
  ..ProductSerialId = json['ProductSerialId'] as String?
  ..ProductSerialNo = json['ProductSerialNo'] as String?
  ..ProductNo = json['ProductNo'] as int?
  ..ProductPrefixNo = json['ProductPrefixNo'] as String?
  ..ImageName = json['ImageName'] as String?
  ..ImageType = json['ImageType'] as String?
  ..CustomerWarranty = json['CustomerWarranty'] as String?
  ..CompanyWarranty = json['CompanyWarranty'] as String?
  ..IsKitProduct = json['IsKitProduct'] as bool?
  ..IsForTrackSerialNo = json['IsForTrackSerialNo'] as bool?
  ..Class = json['Class'] as int?
  ..IsExcludeTax = json['IsExcludeTax'] as bool?
  ..Specification = json['Specification'] as String?
  ..IsAsset = json['IsAsset'] as bool?
  ..ProductLineId = json['ProductLineId'] as String?
  ..PurchaseAccountId = json['PurchaseAccountId'] as String?
  ..SalesAccountId = json['SalesAccountId'] as String?
  ..Tolerance = (json['Tolerance'] as num?)?.toDouble()
  ..QcRequired = json['QcRequired'] as bool?
  ..QcFormId = json['QcFormId'] as String?
  ..QcSamplingId = json['QcSamplingId'] as String?
  ..ApplicableUomList = (json['ApplicableUomList'] as List<dynamic>?)
      ?.map((e) => ApplicableUom.fromJson(e as Map<String, dynamic>))
      .toList()
  ..UnitConversionId = json['UnitConversionId'] as String?
  ..UOMDecimalPoint = json['UOMDecimalPoint'] as int?
  ..ProductLine = json['ProductLine'] as String?
  ..IsProductService = json['IsProductService'] as bool?
  ..VariantCount = json['VariantCount'] as int?
  ..DealerWarranty = json['DealerWarranty'] as String?
  ..IsLooseMaterial = json['IsLooseMaterial'] as bool?
  ..MOSerialNoLabel = json['MOSerialNoLabel'] as String?;

Map<String, dynamic> _$ProductListToJson(ProductList instance) =>
    <String, dynamic>{
      'RowCount': instance.RowCount,
      'Id': instance.Id,
      'Code': instance.Code,
      'Name': instance.Name,
      'ProductCategoryId': instance.ProductCategoryId,
      'ProductManufacturerId': instance.ProductManufacturerId,
      'ProductManufacturer': instance.ProductManufacturer,
      'Price': instance.Price,
      'PurchasePrice': instance.PurchasePrice,
      'ProductRate': instance.ProductRate,
      'SalePrice': instance.SalePrice,
      'TaxPercentage': instance.TaxPercentage,
      'IsForSale': instance.IsForSale,
      'IsForPurchase': instance.IsForPurchase,
      'IsForGroupProduct': instance.IsForGroupProduct,
      'GroupProductId': instance.GroupProductId,
      'CreateById': instance.CreateById,
      'CreatedDate': instance.CreatedDate,
      'Description': instance.Description,
      'CurrentStock': instance.CurrentStock,
      'LowStockQuantity': instance.LowStockQuantity,
      'HSNCode': instance.HSNCode,
      'TaxId': instance.TaxId,
      'UnitOfMeasurement': instance.UnitOfMeasurement,
      'UnitOfMeasurementString': instance.UnitOfMeasurementString,
      'ProductCategory': instance.ProductCategory,
      'ProductCode': instance.ProductCode,
      'ProductVariantId': instance.ProductVariantId,
      'VariantNo': instance.VariantNo,
      'IsForProduction': instance.IsForProduction,
      'IsForTrackInventory': instance.IsForTrackInventory,
      'IsForBatchNo': instance.IsForBatchNo,
      'IsActive': instance.IsActive,
      'UnitConvertionId': instance.UnitConvertionId,
      'AvailableStock': instance.AvailableStock,
      'ProductSerialId': instance.ProductSerialId,
      'ProductSerialNo': instance.ProductSerialNo,
      'ProductNo': instance.ProductNo,
      'ProductPrefixNo': instance.ProductPrefixNo,
      'ImageName': instance.ImageName,
      'ImageType': instance.ImageType,
      'CustomerWarranty': instance.CustomerWarranty,
      'CompanyWarranty': instance.CompanyWarranty,
      'IsKitProduct': instance.IsKitProduct,
      'IsForTrackSerialNo': instance.IsForTrackSerialNo,
      'Class': instance.Class,
      'IsExcludeTax': instance.IsExcludeTax,
      'Specification': instance.Specification,
      'IsAsset': instance.IsAsset,
      'ProductLineId': instance.ProductLineId,
      'PurchaseAccountId': instance.PurchaseAccountId,
      'SalesAccountId': instance.SalesAccountId,
      'Tolerance': instance.Tolerance,
      'QcRequired': instance.QcRequired,
      'QcFormId': instance.QcFormId,
      'QcSamplingId': instance.QcSamplingId,
      'ApplicableUomList': instance.ApplicableUomList,
      'UnitConversionId': instance.UnitConversionId,
      'UOMDecimalPoint': instance.UOMDecimalPoint,
      'ProductLine': instance.ProductLine,
      'IsProductService': instance.IsProductService,
      'VariantCount': instance.VariantCount,
      'DealerWarranty': instance.DealerWarranty,
      'IsLooseMaterial': instance.IsLooseMaterial,
      'MOSerialNoLabel': instance.MOSerialNoLabel,
    };

ApplicableUom _$ApplicableUomFromJson(Map<String, dynamic> json) =>
    ApplicableUom()
      ..UnitConversionId = json['UnitConversionId'] as String?
      ..LookupId = json['LookupId'] as String?
      ..Name = json['Name'] as String?
      ..UnitRate = (json['UnitRate'] as num?)?.toDouble()
      ..UnitOfMeasureMent = json['UnitOfMeasureMent'] as bool?
      ..ProductId = json['ProductId'] as String?
      ..Order = json['Order'] as int?
      ..UOMDecimalPoint = json['UOMDecimalPoint'] as int?;

Map<String, dynamic> _$ApplicableUomToJson(ApplicableUom instance) =>
    <String, dynamic>{
      'UnitConversionId': instance.UnitConversionId,
      'LookupId': instance.LookupId,
      'Name': instance.Name,
      'UnitRate': instance.UnitRate,
      'UnitOfMeasureMent': instance.UnitOfMeasureMent,
      'ProductId': instance.ProductId,
      'Order': instance.Order,
      'UOMDecimalPoint': instance.UOMDecimalPoint,
    };

CompetitorSearch _$CompetitorSearchFromJson(Map<String, dynamic> json) =>
    CompetitorSearch()
      ..draw = json['draw'] as String
      ..length = json['length'] as int
      ..start = json['start'] as int
      ..Search = json['Search'] as String?
      ..PlId = json['PlId'] as String?
      ..CompetitorId = json['CompetitorId'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..CompetitorName = json['CompetitorName'] as String?
      ..Location = json['Location'] as String?
      ..Amount = (json['Amount'] as num?)?.toDouble()
      ..Remarks = json['Remarks'] as String?;

Map<String, dynamic> _$CompetitorSearchToJson(CompetitorSearch instance) =>
    <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'CompetitorId': instance.CompetitorId,
      'ReferenceId': instance.ReferenceId,
      'CompetitorName': instance.CompetitorName,
      'Location': instance.Location,
      'Amount': instance.Amount,
      'Remarks': instance.Remarks,
    };

LeadDetailsInfo _$LeadDetailsInfoFromJson(Map<String, dynamic> json) =>
    LeadDetailsInfo()
      ..IsProcessAvailable = json['IsProcessAvailable'] as bool?
      ..Role = json['Role'] as String?
      ..LeadData = json['LeadData'] == null
          ? null
          : Lead.fromJson(json['LeadData'] as Map<String, dynamic>)
      ..lstOrderProcess = (json['lstOrderProcess'] as List<dynamic>?)
          ?.map((e) => OrderProcess.fromJson(e as Map<String, dynamic>))
          .toList()
      ..LeadAssignees = (json['LeadAssignees'] as List<dynamic>?)
          ?.map((e) => LeadAssignee.fromJson(e as Map<String, dynamic>))
          .toList()
      ..AdditionalFieldAnswers = (json['AdditionalFieldAnswers']
              as List<dynamic>?)
          ?.map(
              (e) => AdditionalFieldAnswer.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ProductList = (json['ProductList'] as List<dynamic>?)
          ?.map((e) => BillingProductModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..CompetitorList = (json['CompetitorList'] as List<dynamic>?)
          ?.map((e) => CompetitorDetails.fromJson(e as Map<String, dynamic>))
          .toList()
      ..NextActivityData = json['NextActivityData'] == null
          ? null
          : NextActivity.fromJson(
              json['NextActivityData'] as Map<String, dynamic>)
      ..IsDealerUser = json['IsDealerUser'] as bool?;

Map<String, dynamic> _$LeadDetailsInfoToJson(LeadDetailsInfo instance) =>
    <String, dynamic>{
      'IsProcessAvailable': instance.IsProcessAvailable,
      'Role': instance.Role,
      'LeadData': instance.LeadData?.toJson(),
      'lstOrderProcess':
          instance.lstOrderProcess?.map((e) => e.toJson()).toList(),
      'LeadAssignees': instance.LeadAssignees?.map((e) => e.toJson()).toList(),
      'AdditionalFieldAnswers':
          instance.AdditionalFieldAnswers?.map((e) => e.toJson()).toList(),
      'ProductList': instance.ProductList?.map((e) => e.toJson()).toList(),
      'CompetitorList':
          instance.CompetitorList?.map((e) => e.toJson()).toList(),
      'NextActivityData': instance.NextActivityData?.toJson(),
      'IsDealerUser': instance.IsDealerUser,
    };

OrderProcess _$OrderProcessFromJson(Map<String, dynamic> json) => OrderProcess()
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
  ..ProcessStatusId = json['ProcessStatusId'] as String?
  ..Owner = json['Owner'] as String?
  ..ESD = json['ESD'] == null ? null : DateTime.parse(json['ESD'] as String)
  ..ECD = json['ECD'] == null ? null : DateTime.parse(json['ECD'] as String)
  ..ASD = json['ASD'] == null ? null : DateTime.parse(json['ASD'] as String)
  ..ACD = json['ACD'] == null ? null : DateTime.parse(json['ACD'] as String)
  ..JobId = json['JobId'] as String?
  ..OrderId = json['OrderId'] as String?
  ..PortionId = json['PortionId'] as String?
  ..UnitOfMeasurement = json['UnitOfMeasurement'] as String?
  ..TotalComponents = json['TotalComponents'] as int?
  ..Remark = json['Remark'] as String?
  ..Location = json['Location'] as String?
  ..ProcessName = json['ProcessName'] as String?
  ..ProcessStatusOrder = json['ProcessStatusOrder'] as int?
  ..ParentProcessStatusId = json['ParentProcessStatusId'] as String?
  ..Name = json['Name'] as String?
  ..LeadData = json['LeadData'] == null
      ? null
      : Lead.fromJson(json['LeadData'] as Map<String, dynamic>)
  ..CreateJob = json['CreateJob'] as bool?
  ..ParentProcessName = json['ParentProcessName'] as String?
  ..IsNewJob = json['IsNewJob'] as bool?
  ..OrderType = json['OrderType'] as String?
  ..TaskCategoryId = json['TaskCategoryId'] as String?
  ..NewOwnerList = (json['NewOwnerList'] as List<dynamic>?)
      ?.map((e) => ProcessTaskAssignees.fromJson(e as Map<String, dynamic>))
      .toList();

Map<String, dynamic> _$OrderProcessToJson(OrderProcess instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'ProcessStatusId': instance.ProcessStatusId,
      'Owner': instance.Owner,
      'ESD': instance.ESD?.toIso8601String(),
      'ECD': instance.ECD?.toIso8601String(),
      'ASD': instance.ASD?.toIso8601String(),
      'ACD': instance.ACD?.toIso8601String(),
      'JobId': instance.JobId,
      'OrderId': instance.OrderId,
      'PortionId': instance.PortionId,
      'UnitOfMeasurement': instance.UnitOfMeasurement,
      'TotalComponents': instance.TotalComponents,
      'Remark': instance.Remark,
      'Location': instance.Location,
      'ProcessName': instance.ProcessName,
      'ProcessStatusOrder': instance.ProcessStatusOrder,
      'ParentProcessStatusId': instance.ParentProcessStatusId,
      'Name': instance.Name,
      'LeadData': instance.LeadData?.toJson(),
      'CreateJob': instance.CreateJob,
      'ParentProcessName': instance.ParentProcessName,
      'IsNewJob': instance.IsNewJob,
      'OrderType': instance.OrderType,
      'TaskCategoryId': instance.TaskCategoryId,
      'NewOwnerList': instance.NewOwnerList?.map((e) => e.toJson()).toList(),
    };

Lead _$LeadFromJson(Map<String, dynamic> json) => Lead()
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
  ..LeadNo = json['LeadNo'] as int?
  ..LeadPrefix = json['LeadPrefix'] as String?
  ..BranchId = json['BranchId'] as String?
  ..CompanyId = json['CompanyId'] as String?
  ..CompanyName = json['CompanyName'] as String?
  ..Email = json['Email'] as String?
  ..ContactName = json['ContactName'] as String?
  ..ContactNo = json['ContactNo'] as String?
  ..AlternateNo = json['AlternateNo'] as String?
  ..Country = json['Country'] as String?
  ..State = json['State'] as String?
  ..District = json['District'] as String?
  ..Taluka = json['Taluka'] as String?
  ..City = json['City'] as String?
  ..Address1 = json['Address1'] as String?
  ..Address2 = json['Address2'] as String?
  ..Zipcode = json['Zipcode'] as String?
  ..AboutUs = json['AboutUs'] as String?
  ..LeadSourceOther = json['LeadSourceOther'] as String?
  ..LeadStatus = json['LeadStatus'] as String?
  ..AssignTo = json['AssignTo'] as String?
  ..CurrencyId = json['CurrencyId'] as String?
  ..LeadAmount = (json['LeadAmount'] as num?)?.toDouble()
  ..Description = json['Description'] as String?
  ..BusinessId = json['BusinessId'] as String?
  ..Category = json['Category'] as String?
  ..ProductCategoryId = json['ProductCategoryId'] as String?
  ..LeadQualityId = json['LeadQualityId'] as String?
  ..DealerId = json['DealerId'] as String?
  ..LeadDate = json['LeadDate'] == null
      ? null
      : DateTime.parse(json['LeadDate'] as String)
  ..LostReason = json['LostReason'] as String?
  ..IsOpportunity = json['IsOpportunity'] as bool?
  ..EstimateClosingDate = json['EstimateClosingDate'] == null
      ? null
      : DateTime.parse(json['EstimateClosingDate'] as String)
  ..TerritoryId = json['TerritoryId'] as String?
  ..NextFollowUpDate = json['NextFollowUpDate'] == null
      ? null
      : DateTime.parse(json['NextFollowUpDate'] as String)
  ..TaskCategoryId = json['TaskCategoryId'] as String?
  ..ConvertedLeadId = json['ConvertedLeadId'] as String?
  ..ConvertedLeadNo = json['ConvertedLeadNo'] as String?
  ..SubCategory = json['SubCategory'] as String?
  ..AccountManagerName = json['AccountManagerName'] as String?
  ..IsRequestForDuplicateLead = json['IsRequestForDuplicateLead'] as bool?
  ..additionalFieldAnswer = (json['additionalFieldAnswer'] as List<dynamic>?)
      ?.map((e) => AdditionalFieldAnswer.fromJson(e as Map<String, dynamic>))
      .toList()
  ..isLead = json['isLead'] as bool?
  ..CustomerReference = json['CustomerReference'] as String?
  ..TaxNo = json['TaxNo'] as String?
  ..RegistrationNo = json['RegistrationNo'] as String?
  ..Salutation = json['Salutation'] as int?
  ..ProductLineName = json['ProductLineName'] as String?
  ..OfflineId = json['OfflineId'] as String?
  ..IsDuplicateLead = json['IsDuplicateLead'] as bool?
  ..ParentEntityId = json['ParentEntityId'] as String?
  ..BillingCompanyId = json['BillingCompanyId'] as String?
  ..IndiaMart_Unique_Id = json['IndiaMart_Unique_Id'] as String?
  ..JustdialId = json['JustdialId'] as String?
  ..ProjectTitle = json['ProjectTitle'] as String?
  ..ShippingAddress = json['ShippingAddress'] == null
      ? null
      : AddressModel.fromJson(json['ShippingAddress'] as Map<String, dynamic>);

Map<String, dynamic> _$LeadToJson(Lead instance) => <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'LeadNo': instance.LeadNo,
      'LeadPrefix': instance.LeadPrefix,
      'BranchId': instance.BranchId,
      'CompanyId': instance.CompanyId,
      'CompanyName': instance.CompanyName,
      'Email': instance.Email,
      'ContactName': instance.ContactName,
      'ContactNo': instance.ContactNo,
      'AlternateNo': instance.AlternateNo,
      'Country': instance.Country,
      'State': instance.State,
      'District': instance.District,
      'Taluka': instance.Taluka,
      'City': instance.City,
      'Address1': instance.Address1,
      'Address2': instance.Address2,
      'Zipcode': instance.Zipcode,
      'AboutUs': instance.AboutUs,
      'LeadSourceOther': instance.LeadSourceOther,
      'LeadStatus': instance.LeadStatus,
      'AssignTo': instance.AssignTo,
      'CurrencyId': instance.CurrencyId,
      'LeadAmount': instance.LeadAmount,
      'Description': instance.Description,
      'BusinessId': instance.BusinessId,
      'Category': instance.Category,
      'ProductCategoryId': instance.ProductCategoryId,
      'LeadQualityId': instance.LeadQualityId,
      'DealerId': instance.DealerId,
      'LeadDate': instance.LeadDate?.toIso8601String(),
      'LostReason': instance.LostReason,
      'IsOpportunity': instance.IsOpportunity,
      'EstimateClosingDate': instance.EstimateClosingDate?.toIso8601String(),
      'TerritoryId': instance.TerritoryId,
      'NextFollowUpDate': instance.NextFollowUpDate?.toIso8601String(),
      'TaskCategoryId': instance.TaskCategoryId,
      'ConvertedLeadId': instance.ConvertedLeadId,
      'ConvertedLeadNo': instance.ConvertedLeadNo,
      'SubCategory': instance.SubCategory,
      'AccountManagerName': instance.AccountManagerName,
      'IsRequestForDuplicateLead': instance.IsRequestForDuplicateLead,
      'additionalFieldAnswer':
          instance.additionalFieldAnswer?.map((e) => e.toJson()).toList(),
      'isLead': instance.isLead,
      'CustomerReference': instance.CustomerReference,
      'TaxNo': instance.TaxNo,
      'RegistrationNo': instance.RegistrationNo,
      'Salutation': instance.Salutation,
      'ProductLineName': instance.ProductLineName,
      'OfflineId': instance.OfflineId,
      'IsDuplicateLead': instance.IsDuplicateLead,
      'ParentEntityId': instance.ParentEntityId,
      'BillingCompanyId': instance.BillingCompanyId,
      'IndiaMart_Unique_Id': instance.IndiaMart_Unique_Id,
      'JustdialId': instance.JustdialId,
      'ProjectTitle': instance.ProjectTitle,
      'ShippingAddress': instance.ShippingAddress?.toJson(),
    };

LeadAssignee _$LeadAssigneeFromJson(Map<String, dynamic> json) => LeadAssignee()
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
  ..LeadId = json['LeadId'] as String?
  ..UserId = json['UserId'] as String?
  ..Comments = json['Comments'] as String?;

Map<String, dynamic> _$LeadAssigneeToJson(LeadAssignee instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'LeadId': instance.LeadId,
      'UserId': instance.UserId,
      'Comments': instance.Comments,
    };

AdditionalFieldAnswer _$AdditionalFieldAnswerFromJson(
        Map<String, dynamic> json) =>
    AdditionalFieldAnswer()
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
      ..AdditionalFieldId = json['AdditionalFieldId'] as String?
      ..Answer = json['Answer'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..AdditionalFieldName = json['AdditionalFieldName'] as String?;

Map<String, dynamic> _$AdditionalFieldAnswerToJson(
        AdditionalFieldAnswer instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'AdditionalFieldId': instance.AdditionalFieldId,
      'Answer': instance.Answer,
      'ReferenceId': instance.ReferenceId,
      'AdditionalFieldName': instance.AdditionalFieldName,
    };

BillingProductModel _$BillingProductModelFromJson(Map<String, dynamic> json) =>
    BillingProductModel()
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
      ..ReferenceId = json['ReferenceId'] as String?
      ..ProductId = json['ProductId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..WarehouseId = json['WarehouseId'] as String?
      ..Name = json['Name'] as String?
      ..NoOfUnit = (json['NoOfUnit'] as num?)?.toDouble()
      ..ClientRate = (json['ClientRate'] as num?)?.toDouble()
      ..Vatable = json['Vatable'] as bool?
      ..GSTAmount = (json['GSTAmount'] as num?)?.toDouble()
      ..DiscountType = json['DiscountType'] as int?
      ..DiscountAmount = (json['DiscountAmount'] as num?)?.toDouble()
      ..TotalAmount = (json['TotalAmount'] as num?)?.toDouble()
      ..GST = (json['GST'] as num?)?.toDouble()
      ..CGSTPercent = (json['CGSTPercent'] as num?)?.toDouble()
      ..CGSTAmount = (json['CGSTAmount'] as num?)?.toDouble()
      ..SGSTPercent = (json['SGSTPercent'] as num?)?.toDouble()
      ..SGSTAmount = (json['SGSTAmount'] as num?)?.toDouble()
      ..ItemTotal = (json['ItemTotal'] as num?)?.toDouble()
      ..MNRERate = (json['MNRERate'] as num?)?.toDouble()
      ..ItemHSNCode = json['ItemHSNCode'] as String?
      ..ItemDescription = json['ItemDescription'] as String?
      ..BusinessID = json['BusinessID'] as String?
      ..UnitConversionId = json['UnitConversionId'] as String?
      ..IsExcludeTax = json['IsExcludeTax'] as bool?
      ..TaxHeader = json['TaxHeader'] as String?
      ..AccountId = json['AccountId'] as String?
      ..ProductOrder = json['ProductOrder'] as int?
      ..ConvertedQty = (json['ConvertedQty'] as num?)?.toDouble()
      ..ConvertedUOMId = json['ConvertedUOMId'] as String?
      ..InventoryId = json['InventoryId'] as String?
      ..DiscountPrice = json['DiscountPrice'] as String?
      ..OrderTaxComponent = (json['OrderTaxComponent'] as List<dynamic>?)
          ?.map(
              (e) => OrderTaxComponentModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ProductUOMId = json['ProductUOMId'] as String?
      ..UnitConversionQty = (json['UnitConversionQty'] as num?)?.toDouble()
      ..RevisedReferenceId = json['RevisedReferenceId'] as String?
      ..UnitConversionUOM = json['UnitConversionUOM'] as String?
      ..IsProductOrTCSTDSChange = json['IsProductOrTCSTDSChange'] as bool?;

Map<String, dynamic> _$BillingProductModelToJson(
        BillingProductModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'ReferenceId': instance.ReferenceId,
      'ProductId': instance.ProductId,
      'ProductVariantId': instance.ProductVariantId,
      'WarehouseId': instance.WarehouseId,
      'Name': instance.Name,
      'NoOfUnit': instance.NoOfUnit,
      'ClientRate': instance.ClientRate,
      'Vatable': instance.Vatable,
      'GSTAmount': instance.GSTAmount,
      'DiscountType': instance.DiscountType,
      'DiscountAmount': instance.DiscountAmount,
      'TotalAmount': instance.TotalAmount,
      'GST': instance.GST,
      'CGSTPercent': instance.CGSTPercent,
      'CGSTAmount': instance.CGSTAmount,
      'SGSTPercent': instance.SGSTPercent,
      'SGSTAmount': instance.SGSTAmount,
      'ItemTotal': instance.ItemTotal,
      'MNRERate': instance.MNRERate,
      'ItemHSNCode': instance.ItemHSNCode,
      'ItemDescription': instance.ItemDescription,
      'BusinessID': instance.BusinessID,
      'UnitConversionId': instance.UnitConversionId,
      'IsExcludeTax': instance.IsExcludeTax,
      'TaxHeader': instance.TaxHeader,
      'AccountId': instance.AccountId,
      'ProductOrder': instance.ProductOrder,
      'ConvertedQty': instance.ConvertedQty,
      'ConvertedUOMId': instance.ConvertedUOMId,
      'InventoryId': instance.InventoryId,
      'DiscountPrice': instance.DiscountPrice,
      'OrderTaxComponent':
          instance.OrderTaxComponent?.map((e) => e.toJson()).toList(),
      'ProductUOMId': instance.ProductUOMId,
      'UnitConversionQty': instance.UnitConversionQty,
      'RevisedReferenceId': instance.RevisedReferenceId,
      'UnitConversionUOM': instance.UnitConversionUOM,
      'IsProductOrTCSTDSChange': instance.IsProductOrTCSTDSChange,
    };

CompetitorDetails _$CompetitorDetailsFromJson(Map<String, dynamic> json) =>
    CompetitorDetails()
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
      ..CompetitorId = json['CompetitorId'] as String?
      ..Location = json['Location'] as String?
      ..Amount = (json['Amount'] as num?)?.toDouble()
      ..Remarks = json['Remarks'] as String?
      ..TenantId = json['TenantId'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..IsOrderAssigned = json['IsOrderAssigned'] as bool?
      ..Number = json['Number'] as int?
      ..CompetitorName = json['CompetitorName'] as String?;

Map<String, dynamic> _$CompetitorDetailsToJson(CompetitorDetails instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'CompetitorId': instance.CompetitorId,
      'Location': instance.Location,
      'Amount': instance.Amount,
      'Remarks': instance.Remarks,
      'TenantId': instance.TenantId,
      'ReferenceId': instance.ReferenceId,
      'IsOrderAssigned': instance.IsOrderAssigned,
      'Number': instance.Number,
      'CompetitorName': instance.CompetitorName,
    };

NextActivity _$NextActivityFromJson(Map<String, dynamic> json) => NextActivity()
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
  ..NextActivityDate = json['NextActivityDate'] == null
      ? null
      : DateTime.parse(json['NextActivityDate'] as String)
  ..ReferenceId = json['ReferenceId'] as String?
  ..Remark = json['Remark'] as String?
  ..Module = json['Module'] as String?;

Map<String, dynamic> _$NextActivityToJson(NextActivity instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'NextActivityDate': instance.NextActivityDate?.toIso8601String(),
      'ReferenceId': instance.ReferenceId,
      'Remark': instance.Remark,
      'Module': instance.Module,
    };

ProcessTaskAssignees _$ProcessTaskAssigneesFromJson(
        Map<String, dynamic> json) =>
    ProcessTaskAssignees()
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
      ..AssignTo = json['AssignTo'] as String?
      ..ReferenceId = json['ReferenceId'] as String?;

Map<String, dynamic> _$ProcessTaskAssigneesToJson(
        ProcessTaskAssignees instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'AssignTo': instance.AssignTo,
      'ReferenceId': instance.ReferenceId,
    };

CompetitorNames _$CompetitorNamesFromJson(Map<String, dynamic> json) =>
    CompetitorNames()
      ..Id = json['Id'] as String?
      ..CompetitorName = json['CompetitorName'] as String?
      ..ProductLineId = json['ProductLineId'] as String?;

Map<String, dynamic> _$CompetitorNamesToJson(CompetitorNames instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'CompetitorName': instance.CompetitorName,
      'ProductLineId': instance.ProductLineId,
    };

AdditionalFieldListModel _$AdditionalFieldListModelFromJson(
        Map<String, dynamic> json) =>
    AdditionalFieldListModel()
      ..Id = json['Id'] as String?
      ..FieldName = json['FieldName'] as String?
      ..FieldType = json['FieldType'] as String?
      ..Type = json['Type'] as String?
      ..OptionalValue = json['OptionalValue'] as String?
      ..FieldFor = json['FieldFor'] as String?
      ..Order = json['Order'] as int?
      ..GroupId = json['GroupId'] as String?
      ..GroupName = json['GroupName'] as String?
      ..IsMandatory = json['IsMandatory'] as bool?
      ..IsReadOnly = json['IsReadOnly'] as bool?
      ..AdditionalFieldAnswerId = json['AdditionalFieldAnswerId'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..CustomerCategoryId = json['CustomerCategoryId'] as String?
      ..CustomerSubCategoryId = json['CustomerSubCategoryId'] as String?
      ..AddConsumerNoData = (json['AddConsumerNoData'] as List<dynamic>?)
          ?.map((e) => AddConsumerNoDataVM.fromJson(e as Map<String, dynamic>))
          .toList()
      ..DefaultValue = json['DefaultValue'] as String?;

Map<String, dynamic> _$AdditionalFieldListModelToJson(
        AdditionalFieldListModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'FieldName': instance.FieldName,
      'FieldType': instance.FieldType,
      'Type': instance.Type,
      'OptionalValue': instance.OptionalValue,
      'FieldFor': instance.FieldFor,
      'Order': instance.Order,
      'GroupId': instance.GroupId,
      'GroupName': instance.GroupName,
      'IsMandatory': instance.IsMandatory,
      'IsReadOnly': instance.IsReadOnly,
      'AdditionalFieldAnswerId': instance.AdditionalFieldAnswerId,
      'ProductLineId': instance.ProductLineId,
      'CustomerCategoryId': instance.CustomerCategoryId,
      'CustomerSubCategoryId': instance.CustomerSubCategoryId,
      'AddConsumerNoData': instance.AddConsumerNoData,
      'DefaultValue': instance.DefaultValue,
    };

TerritorySerachViewModel _$TerritorySerachViewModelFromJson(
        Map<String, dynamic> json) =>
    TerritorySerachViewModel()
      ..ProductLineIds = (json['ProductLineIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList()
      ..CategoryIds = (json['CategoryIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList();

Map<String, dynamic> _$TerritorySerachViewModelToJson(
        TerritorySerachViewModel instance) =>
    <String, dynamic>{
      'ProductLineIds': instance.ProductLineIds,
      'CategoryIds': instance.CategoryIds,
    };

LeadAssigneeSearch _$LeadAssigneeSearchFromJson(Map<String, dynamic> json) =>
    LeadAssigneeSearch()
      ..SubCategoryId = json['SubCategoryId'] as String?
      ..CategoryId = json['CategoryId'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..CountryId = json['CountryId'] as String?
      ..StateId = json['StateId'] as String?
      ..CityId = json['CityId'] as String?
      ..TicketCategoryId = json['TicketCategoryId'] as String?
      ..ProductCategoryId = json['ProductCategoryId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..TerritoryId = json['TerritoryId'] as String?;

Map<String, dynamic> _$LeadAssigneeSearchToJson(LeadAssigneeSearch instance) =>
    <String, dynamic>{
      'SubCategoryId': instance.SubCategoryId,
      'CategoryId': instance.CategoryId,
      'ProductLineId': instance.ProductLineId,
      'CountryId': instance.CountryId,
      'StateId': instance.StateId,
      'CityId': instance.CityId,
      'TicketCategoryId': instance.TicketCategoryId,
      'ProductCategoryId': instance.ProductCategoryId,
      'ProductVariantId': instance.ProductVariantId,
      'TerritoryId': instance.TerritoryId,
    };

ViewLeadDetailsModel _$ViewLeadDetailsModelFromJson(
        Map<String, dynamic> json) =>
    ViewLeadDetailsModel()
      ..Id = json['Id'] as String?
      ..CompAddress = json['CompAddress'] as String?
      ..ContactName = json['ContactName'] as String?
      ..StatusName = json['StatusName'] as String?
      ..TaskCategory = json['TaskCategory'] as String?
      ..ContactNo = json['ContactNo'] as String?
      ..Email = json['Email'] as String?
      ..Description = json['Description'] as String?
      ..LeadAmount = json['LeadAmount'] as String?
      ..BranchId = json['BranchId'] as String?
      ..LeadQuality = json['LeadQuality'] as String?
      ..ProductCategory = json['ProductCategory'] as String?
      ..ColorCode = json['ColorCode'] as String?
      ..FieldName = json['FieldName'] as String?
      ..Answer = json['Answer'] as String?
      ..LeadDate = json['LeadDate'] == null
          ? null
          : DateTime.parse(json['LeadDate'] as String)
      ..Category = json['Category'] as String?
      ..CompanyId = json['CompanyId'] as String?
      ..ProductCategoryId = json['ProductCategoryId'] as String?
      ..LeadAssignees = json['LeadAssignees'] as String?
      ..LeadCreatedBy = json['LeadCreatedBy'] as String?
      ..CostingStatusName = json['CostingStatusName'] as String?
      ..CostingPriceType = json['CostingPriceType'] as bool?
      ..ProductLineId = json['ProductLineId'] as String?
      ..CompanyName = json['CompanyName'] as String?
      ..CustomerName = json['CustomerName'] as String?
      ..CountLeadCToOrder = json['CountLeadCToOrder'] as int?
      ..IsLeadApplyToCo = json['IsLeadApplyToCo'] as bool?
      ..CustomerEmailId = json['CustomerEmailId'] as String?
      ..LeadNo = json['LeadNo'] as int?
      ..LeadPrefix = json['LeadPrefix'] as String?
      ..SubCategory = json['SubCategory'] as String?
      ..IsGeoLocationAvailable = json['IsGeoLocationAvailable'] as bool?
      ..TerritoryId = json['TerritoryId'] as String?
      ..AboutUs = json['AboutUs'] as String?
      ..LeadSourceOther = json['LeadSourceOther'] as String?
      ..DealerId = json['DealerId'] as String?
      ..LeadStatus = json['LeadStatus'] as String?
      ..IsDisableFields = json['IsDisableFields'] as bool?
      ..ConvertedLeadNo = json['ConvertedLeadNo'] as String?
      ..CompetitorDataList = (json['CompetitorDataList'] as List<dynamic>?)
          ?.map((e) =>
              CompetitorDataListModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..BillingProductListing =
          (json['BillingProductListing'] as List<dynamic>?)
              ?.map((e) =>
                  BillingProductListModel.fromJson(e as Map<String, dynamic>))
              .toList()
      ..AdditionalFieldList = (json['AdditionalFieldList'] as List<dynamic>?)
          ?.map((e) =>
              ViewAdditinalFieldDetails.fromJson(e as Map<String, dynamic>))
          .toList()
      ..AdditionalFieldGroup = (json['AdditionalFieldGroup'] as List<dynamic>?)
          ?.map((e) =>
              AdditionalFieldGroupModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..NoteList = (json['NoteList'] as List<dynamic>?)
          ?.map((e) => DateWiseNoteList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..LastApprovalDetails = json['LastApprovalDetails'] == null
          ? null
          : LastApprovalDetailsModel.fromJson(
              json['LastApprovalDetails'] as Map<String, dynamic>)
      ..CreatedDate = json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String)
      ..stCreatedDate = json['stCreatedDate'] as String?
      ..CategoryName = json['CategoryName'] as String?
      ..SubCategoryName = json['SubCategoryName'] as String?
      ..LeadSource = json['LeadSource'] as String?
      ..CustomerReference = json['CustomerReference'] as String?
      ..ChannelPartner = json['ChannelPartner'] as String?;

Map<String, dynamic> _$ViewLeadDetailsModelToJson(
        ViewLeadDetailsModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'CompAddress': instance.CompAddress,
      'ContactName': instance.ContactName,
      'StatusName': instance.StatusName,
      'TaskCategory': instance.TaskCategory,
      'ContactNo': instance.ContactNo,
      'Email': instance.Email,
      'Description': instance.Description,
      'LeadAmount': instance.LeadAmount,
      'BranchId': instance.BranchId,
      'LeadQuality': instance.LeadQuality,
      'ProductCategory': instance.ProductCategory,
      'ColorCode': instance.ColorCode,
      'FieldName': instance.FieldName,
      'Answer': instance.Answer,
      'LeadDate': instance.LeadDate?.toIso8601String(),
      'Category': instance.Category,
      'CompanyId': instance.CompanyId,
      'ProductCategoryId': instance.ProductCategoryId,
      'LeadAssignees': instance.LeadAssignees,
      'LeadCreatedBy': instance.LeadCreatedBy,
      'CostingStatusName': instance.CostingStatusName,
      'CostingPriceType': instance.CostingPriceType,
      'ProductLineId': instance.ProductLineId,
      'CompanyName': instance.CompanyName,
      'CustomerName': instance.CustomerName,
      'CountLeadCToOrder': instance.CountLeadCToOrder,
      'IsLeadApplyToCo': instance.IsLeadApplyToCo,
      'CustomerEmailId': instance.CustomerEmailId,
      'LeadNo': instance.LeadNo,
      'LeadPrefix': instance.LeadPrefix,
      'SubCategory': instance.SubCategory,
      'IsGeoLocationAvailable': instance.IsGeoLocationAvailable,
      'TerritoryId': instance.TerritoryId,
      'AboutUs': instance.AboutUs,
      'LeadSourceOther': instance.LeadSourceOther,
      'DealerId': instance.DealerId,
      'LeadStatus': instance.LeadStatus,
      'IsDisableFields': instance.IsDisableFields,
      'ConvertedLeadNo': instance.ConvertedLeadNo,
      'CompetitorDataList':
          instance.CompetitorDataList?.map((e) => e.toJson()).toList(),
      'BillingProductListing':
          instance.BillingProductListing?.map((e) => e.toJson()).toList(),
      'AdditionalFieldList':
          instance.AdditionalFieldList?.map((e) => e.toJson()).toList(),
      'AdditionalFieldGroup':
          instance.AdditionalFieldGroup?.map((e) => e.toJson()).toList(),
      'NoteList': instance.NoteList?.map((e) => e.toJson()).toList(),
      'LastApprovalDetails': instance.LastApprovalDetails?.toJson(),
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'stCreatedDate': instance.stCreatedDate,
      'CategoryName': instance.CategoryName,
      'SubCategoryName': instance.SubCategoryName,
      'LeadSource': instance.LeadSource,
      'CustomerReference': instance.CustomerReference,
      'ChannelPartner': instance.ChannelPartner,
    };

CompetitorDataListModel _$CompetitorDataListModelFromJson(
        Map<String, dynamic> json) =>
    CompetitorDataListModel()
      ..CompetitorId = json['CompetitorId'] as String?
      ..Id = json['Id'] as String?
      ..CompetitorName = json['CompetitorName'] as String?
      ..Location = json['Location'] as String?
      ..Amount = (json['Amount'] as num?)?.toDouble()
      ..Remarks = json['Remarks'] as String?
      ..IsOrderAssigned = json['IsOrderAssigned'] as bool?
      ..Number = json['Number'] as int?
      ..ReferenceId = json['ReferenceId'] as String?;

Map<String, dynamic> _$CompetitorDataListModelToJson(
        CompetitorDataListModel instance) =>
    <String, dynamic>{
      'CompetitorId': instance.CompetitorId,
      'Id': instance.Id,
      'CompetitorName': instance.CompetitorName,
      'Location': instance.Location,
      'Amount': instance.Amount,
      'Remarks': instance.Remarks,
      'IsOrderAssigned': instance.IsOrderAssigned,
      'Number': instance.Number,
      'ReferenceId': instance.ReferenceId,
    };

AdditionalFieldGroupModel _$AdditionalFieldGroupModelFromJson(
        Map<String, dynamic> json) =>
    AdditionalFieldGroupModel()
      ..GroupName = json['GroupName'] as String?
      ..AdditionalFieldList = (json['AdditionalFieldList'] as List<dynamic>?)
          ?.map((e) =>
              ViewAdditinalFieldDetails.fromJson(e as Map<String, dynamic>))
          .toList()
      ..AdditionalFieldWithAns =
          (json['AdditionalFieldWithAns'] as List<dynamic>?)
              ?.map((e) =>
                  AdditionalFieldListModel.fromJson(e as Map<String, dynamic>))
              .toList();

Map<String, dynamic> _$AdditionalFieldGroupModelToJson(
        AdditionalFieldGroupModel instance) =>
    <String, dynamic>{
      'GroupName': instance.GroupName,
      'AdditionalFieldList':
          instance.AdditionalFieldList?.map((e) => e.toJson()).toList(),
      'AdditionalFieldWithAns':
          instance.AdditionalFieldWithAns?.map((e) => e.toJson()).toList(),
    };

DateWiseNoteList _$DateWiseNoteListFromJson(Map<String, dynamic> json) =>
    DateWiseNoteList()
      ..Date =
          json['Date'] == null ? null : DateTime.parse(json['Date'] as String)
      ..CDate = json['CDate'] as String?
      ..NoteList = (json['NoteList'] as List<dynamic>?)
          ?.map((e) => NoteListModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$DateWiseNoteListToJson(DateWiseNoteList instance) =>
    <String, dynamic>{
      'Date': instance.Date?.toIso8601String(),
      'CDate': instance.CDate,
      'NoteList': instance.NoteList?.map((e) => e.toJson()).toList(),
    };

NoteListModel _$NoteListModelFromJson(Map<String, dynamic> json) =>
    NoteListModel()
      ..Id = json['Id'] as String?
      ..CreatedBy = json['CreatedBy'] as String?
      ..CreatedDate = json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String)
      ..NoteTitle = json['NoteTitle'] as String?
      ..NoteContent = json['NoteContent'] as String?
      ..CTime = json['CTime'] as String?
      ..NoteByCustomer = json['NoteByCustomer'] as bool?;

Map<String, dynamic> _$NoteListModelToJson(NoteListModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'NoteTitle': instance.NoteTitle,
      'NoteContent': instance.NoteContent,
      'CTime': instance.CTime,
      'NoteByCustomer': instance.NoteByCustomer,
    };

BranchList _$BranchListFromJson(Map<String, dynamic> json) => BranchList()
  ..id = json['id'] as String?
  ..IsDefault = json['IsDefault'] as bool?
  ..SELECTED = json['SELECTED'] as bool
  ..label = json['label'] as String?
  ..BranchLocationList = (json['BranchLocationList'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList()
  ..BranchLocationSelectedList =
      (json['BranchLocationSelectedList'] as List<dynamic>?)
          ?.map((e) => BranchLocationModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$BranchListToJson(BranchList instance) =>
    <String, dynamic>{
      'id': instance.id,
      'IsDefault': instance.IsDefault,
      'SELECTED': instance.SELECTED,
      'label': instance.label,
      'BranchLocationList': instance.BranchLocationList,
      'BranchLocationSelectedList': instance.BranchLocationSelectedList,
    };

BranchLocationModel _$BranchLocationModelFromJson(Map<String, dynamic> json) =>
    BranchLocationModel()
      ..Id = json['Id'] as String?
      ..LocationCode = json['LocationCode'] as String?
      ..ContactName = json['ContactName'] as String?
      ..ContactNo = json['ContactNo'] as String?
      ..IsGSTEnable = json['IsGSTEnable'] as bool?
      ..GSTINNo = json['GSTINNo'] as String?
      ..Address1 = json['Address1'] as String?
      ..Address2 = json['Address2'] as String?
      ..Country = json['Country'] as String?
      ..State = json['State'] as String?
      ..District = json['District'] as String?
      ..Taluka = json['Taluka'] as String?
      ..City = json['City'] as String?
      ..Zipcode = json['Zipcode'] as String?
      ..StateData = (json['StateData'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..DistrictData = (json['DistrictData'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..TalukaData = (json['TalukaData'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..CityData = (json['CityData'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..BranchName = json['BranchName'] as String?
      ..EWBUserName = json['EWBUserName'] as String?
      ..EWBPassword = json['EWBPassword'] as String?
      ..IsPasswordEncrypted = json['IsPasswordEncrypted'] as bool?
      ..EINVUserName = json['EINVUserName'] as String?
      ..EINVPassword = json['EINVPassword'] as String?
      ..IsEINVPasswordEncrypted = json['IsEINVPasswordEncrypted'] as bool?;

Map<String, dynamic> _$BranchLocationModelToJson(
        BranchLocationModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'LocationCode': instance.LocationCode,
      'ContactName': instance.ContactName,
      'ContactNo': instance.ContactNo,
      'IsGSTEnable': instance.IsGSTEnable,
      'GSTINNo': instance.GSTINNo,
      'Address1': instance.Address1,
      'Address2': instance.Address2,
      'Country': instance.Country,
      'State': instance.State,
      'District': instance.District,
      'Taluka': instance.Taluka,
      'City': instance.City,
      'Zipcode': instance.Zipcode,
      'StateData': instance.StateData,
      'DistrictData': instance.DistrictData,
      'TalukaData': instance.TalukaData,
      'CityData': instance.CityData,
      'BranchName': instance.BranchName,
      'EWBUserName': instance.EWBUserName,
      'EWBPassword': instance.EWBPassword,
      'IsPasswordEncrypted': instance.IsPasswordEncrypted,
      'EINVUserName': instance.EINVUserName,
      'EINVPassword': instance.EINVPassword,
      'IsEINVPasswordEncrypted': instance.IsEINVPasswordEncrypted,
    };

RightsViewModel _$RightsViewModelFromJson(Map<String, dynamic> json) =>
    RightsViewModel()
      ..UserRights = (json['UserRights'] as List<dynamic>)
          .map((e) => userRights.fromJson(e as Map<String, dynamic>))
          .toList()
      ..CustomerRights = (json['CustomerRights'] as List<dynamic>)
          .map((e) => userRights.fromJson(e as Map<String, dynamic>))
          .toList()
      ..CustomerSpecificRights =
          (json['CustomerSpecificRights'] as List<dynamic>)
              .map((e) => userRights.fromJson(e as Map<String, dynamic>))
              .toList();

Map<String, dynamic> _$RightsViewModelToJson(RightsViewModel instance) =>
    <String, dynamic>{
      'UserRights': instance.UserRights,
      'CustomerRights': instance.CustomerRights,
      'CustomerSpecificRights': instance.CustomerSpecificRights,
    };

userRights _$userRightsFromJson(Map<String, dynamic> json) => userRights()
  ..ScreenId = json['ScreenId'] as String
  ..ModuleId = json['ModuleId'] as String
  ..ScreenCode = json['ScreenCode'] as String
  ..RightCode = json['RightCode'] as String
  ..Value = json['Value'] as bool;

Map<String, dynamic> _$userRightsToJson(userRights instance) =>
    <String, dynamic>{
      'ScreenId': instance.ScreenId,
      'ModuleId': instance.ModuleId,
      'ScreenCode': instance.ScreenCode,
      'RightCode': instance.RightCode,
      'Value': instance.Value,
    };

ModuleSubScreens _$ModuleSubScreensFromJson(Map<String, dynamic> json) =>
    ModuleSubScreens()
      ..ScreenId = json['ScreenId'] as String
      ..Name = json['Name'] as String
      ..ModuleId = json['ModuleId'] as String
      ..ScreenCode = json['ScreenCode'] as String
      ..IsHidden = json['IsHidden'] as bool?
      ..TenantId = json['TenantId'] as String?;

Map<String, dynamic> _$ModuleSubScreensToJson(ModuleSubScreens instance) =>
    <String, dynamic>{
      'ScreenId': instance.ScreenId,
      'Name': instance.Name,
      'ModuleId': instance.ModuleId,
      'ScreenCode': instance.ScreenCode,
      'IsHidden': instance.IsHidden,
      'TenantId': instance.TenantId,
    };

BillingCompanyListModel _$BillingCompanyListModelFromJson(
        Map<String, dynamic> json) =>
    BillingCompanyListModel()
      ..Id = json['Id'] as String?
      ..BranchName = json['BranchName'] as String
      ..IsGSTEnable = json['IsGSTEnable'] as bool?
      ..IsBillingCompany = json['IsBillingCompany'] as bool?
      ..IsDefaultLocation = json['IsDefaultLocation'] as bool?
      ..BranchId = json['BranchId'] as String?;

Map<String, dynamic> _$BillingCompanyListModelToJson(
        BillingCompanyListModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'BranchName': instance.BranchName,
      'IsGSTEnable': instance.IsGSTEnable,
      'IsBillingCompany': instance.IsBillingCompany,
      'IsDefaultLocation': instance.IsDefaultLocation,
      'BranchId': instance.BranchId,
    };

LoginResponseViewModel _$LoginResponseViewModelFromJson(
        Map<String, dynamic> json) =>
    LoginResponseViewModel()
      ..TenantId = json['TenantId'] as String?
      ..LogoPath = json['LogoPath'] as String?
      ..TenantCode = json['TenantCode'] as String?
      ..LocalCountry = json['LocalCountry'] as String?
      ..IsCustomerPortalEnabled = json['IsCustomerPortalEnabled'] as bool?
      ..BackGroundImageURL = json['BackGroundImageURL'] as String?
      ..URL = json['URL'] as String?;

Map<String, dynamic> _$LoginResponseViewModelToJson(
        LoginResponseViewModel instance) =>
    <String, dynamic>{
      'TenantId': instance.TenantId,
      'LogoPath': instance.LogoPath,
      'TenantCode': instance.TenantCode,
      'LocalCountry': instance.LocalCountry,
      'IsCustomerPortalEnabled': instance.IsCustomerPortalEnabled,
      'BackGroundImageURL': instance.BackGroundImageURL,
      'URL': instance.URL,
    };

ExtraChargeDataViewModel _$ExtraChargeDataViewModelFromJson(
        Map<String, dynamic> json) =>
    ExtraChargeDataViewModel()
      ..ChargeId = json['ChargeId'] as String?
      ..Name = json['Name'] as String?
      ..Id = json['Id'] as String?
      ..ChargeAmount = json['ChargeAmount'] as String?
      ..IsCOCharge = json['IsCOCharge'] as bool?
      ..Effect = json['Effect'] as int?
      ..ChargePrice = (json['ChargePrice'] as num?)?.toDouble()
      ..ProductId = json['ProductId'] as String?
      ..ProductName = json['ProductName'] as String?
      ..ShowEffect = json['ShowEffect'] as String?
      ..FromQty = (json['FromQty'] as num?)?.toDouble()
      ..ToQty = (json['ToQty'] as num?)?.toDouble()
      ..CategoryId = json['CategoryId'] as String?
      ..ExtraChargeId = json['ExtraChargeId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..OnSubTotal = json['OnSubTotal'] as bool?
      ..NotCalculateCharge = json['NotCalculateCharge'] as bool?
      ..OrderId = json['OrderId'] as String?
      ..PurchaseOrderId = json['PurchaseOrderId'] as String?
      ..Tax = json['Tax'] as String?
      ..ShowChargePrice = json['ShowChargePrice'] as String?
      ..DefaultLoad = json['DefaultLoad'] as bool?
      ..ChargeType = json['ChargeType'] as int?
      ..IsReadonlyCharge = json['IsReadonlyCharge'] as bool?
      ..IsApplyBillCharge = json['IsApplyBillCharge'] as bool?
      ..NotCalculatecharge = json['NotCalculatecharge'] as bool?
      ..OrderTaxComponents = (json['OrderTaxComponents'] as List<dynamic>?)
          ?.map((e) => TaxComponentView.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ExtraChargeList = (json['ExtraChargeList'] as List<dynamic>?)
          ?.map((e) =>
              ExtraChargeDataViewModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..GSTData = (json['GSTData'] as List<dynamic>?)
          ?.map((e) => IDValuePair.fromJson(e as Map<String, dynamic>))
          .toList()
      ..GSTStringData = (json['GSTStringData'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList()
      ..DeductionType = json['DeductionType'] as String?;

Map<String, dynamic> _$ExtraChargeDataViewModelToJson(
        ExtraChargeDataViewModel instance) =>
    <String, dynamic>{
      'ChargeId': instance.ChargeId,
      'Name': instance.Name,
      'Id': instance.Id,
      'ChargeAmount': instance.ChargeAmount,
      'IsCOCharge': instance.IsCOCharge,
      'Effect': instance.Effect,
      'ChargePrice': instance.ChargePrice,
      'ProductId': instance.ProductId,
      'ProductName': instance.ProductName,
      'ShowEffect': instance.ShowEffect,
      'FromQty': instance.FromQty,
      'ToQty': instance.ToQty,
      'CategoryId': instance.CategoryId,
      'ExtraChargeId': instance.ExtraChargeId,
      'ProductVariantId': instance.ProductVariantId,
      'OnSubTotal': instance.OnSubTotal,
      'NotCalculateCharge': instance.NotCalculateCharge,
      'OrderId': instance.OrderId,
      'PurchaseOrderId': instance.PurchaseOrderId,
      'Tax': instance.Tax,
      'ShowChargePrice': instance.ShowChargePrice,
      'DefaultLoad': instance.DefaultLoad,
      'ChargeType': instance.ChargeType,
      'IsReadonlyCharge': instance.IsReadonlyCharge,
      'IsApplyBillCharge': instance.IsApplyBillCharge,
      'NotCalculatecharge': instance.NotCalculatecharge,
      'OrderTaxComponents':
          instance.OrderTaxComponents?.map((e) => e.toJson()).toList(),
      'ExtraChargeList':
          instance.ExtraChargeList?.map((e) => e.toJson()).toList(),
      'GSTData': instance.GSTData?.map((e) => e.toJson()).toList(),
      'GSTStringData': instance.GSTStringData,
      'DeductionType': instance.DeductionType,
    };

OrderDetails _$OrderDetailsFromJson(Map<String, dynamic> json) => OrderDetails()
  ..IsTaxEnable = json['IsTaxEnable'] as bool?
  ..OrderList = json['OrderList'] == null
      ? null
      : OrderListModel.fromJson(json['OrderList'] as Map<String, dynamic>)
  ..lstAssignToList = (json['lstAssignToList'] as List<dynamic>?)
      ?.map((e) => Dropdown.fromJson(e as Map<String, dynamic>))
      .toList()
  ..lookupDroupDownList = json['lookupDroupDownList'] == null
      ? null
      : LookupDropDownList.fromJson(
          json['lookupDroupDownList'] as Map<String, dynamic>)
  ..ImplAgenyDroupDownList = json['ImplAgenyDroupDownList'] == null
      ? null
      : LookupDropDownList.fromJson(
          json['ImplAgenyDroupDownList'] as Map<String, dynamic>)
  ..HasProductLine = json['HasProductLine'] as bool?
  ..BillingProductList = (json['BillingProductList'] as List<dynamic>?)
      ?.map((e) => BillingProductListModel.fromJson(e as Map<String, dynamic>))
      .toList()
  ..OrderTaxComponents = (json['OrderTaxComponents'] as List<dynamic>?)
      ?.map((e) => TaxComponentView.fromJson(e as Map<String, dynamic>))
      .toList()
  ..ShippingAddress = json['ShippingAddress'] == null
      ? null
      : ShippingAddressModel.fromJson(
          json['ShippingAddress'] as Map<String, dynamic>)
  ..OrderStatus = (json['OrderStatus'] as List<dynamic>?)
      ?.map((e) => ProcessStatusView.fromJson(e as Map<String, dynamic>))
      .toList()
  ..OrderExtracharge = (json['OrderExtracharge'] as List<dynamic>?)
      ?.map((e) => ExtraChargeDataViewModel.fromJson(e as Map<String, dynamic>))
      .toList()
  ..UserList = (json['UserList'] as List<dynamic>?)
      ?.map((e) => CommonIdNamePair.fromJson(e as Map<String, dynamic>))
      .toList()
  ..CurrencyList = (json['CurrencyList'] as List<dynamic>?)
      ?.map((e) => CommonIdNamePair.fromJson(e as Map<String, dynamic>))
      .toList()
  ..DueAmount = (json['DueAmount'] as num?)?.toDouble()
  ..ExtrachargeList = (json['ExtrachargeList'] as List<dynamic>?)
      ?.map((e) => ExtraChargeDataViewModel.fromJson(e as Map<String, dynamic>))
      .toList()
  ..BillingCompanyList = (json['BillingCompanyList'] as List<dynamic>?)
      ?.map((e) => BillingCompanyListModel.fromJson(e as Map<String, dynamic>))
      .toList()
  ..TaxList = (json['TaxList'] as List<dynamic>?)
      ?.map((e) => IDValuePair.fromJson(e as Map<String, dynamic>))
      .toList()
  ..SystemSettingList = (json['SystemSettingList'] as List<dynamic>?)
      ?.map((e) => IDValuePair.fromJson(e as Map<String, dynamic>))
      .toList()
  ..SubCategoryList = (json['SubCategoryList'] as List<dynamic>?)
      ?.map((e) => IDValuePair.fromJson(e as Map<String, dynamic>))
      .toList()
  ..ProductLineList = (json['ProductLineList'] as List<dynamic>?)
      ?.map((e) => IDValuePair.fromJson(e as Map<String, dynamic>))
      .toList()
  ..ProcessList = (json['ProcessList'] as List<dynamic>?)
      ?.map((e) => OrderProcessViewModel.fromJson(e as Map<String, dynamic>))
      .toList()
  ..HasSubsidyCharges = json['HasSubsidyCharges'] as bool?
  ..CategoryList = (json['CategoryList'] as List<dynamic>?)
      ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
      .toList()
  ..InvoiceFromCO = json['InvoiceFromCO'] as bool?
  ..LastApprovalDetails = json['LastApprovalDetails'] == null
      ? null
      : LastApprovalDetailsModel.fromJson(
          json['LastApprovalDetails'] as Map<String, dynamic>)
  ..TerritoryList = (json['TerritoryList'] as List<dynamic>?)
      ?.map((e) => IDValuePair.fromJson(e as Map<String, dynamic>))
      .toList()
  ..TotalInvoiceAmount = (json['TotalInvoiceAmount'] as num?)?.toDouble()
  ..TotalOrderAmount = (json['TotalOrderAmount'] as num?)?.toDouble()
  ..SubsidyValues = (json['SubsidyValues'] as List<dynamic>?)
      ?.map(
          (e) => AdditionalFieldAnswerList.fromJson(e as Map<String, dynamic>))
      .toList()
  ..SelectedPOList = (json['SelectedPOList'] as List<dynamic>?)
      ?.map((e) =>
          ExpenseBookingMappedPOViewModel.fromJson(e as Map<String, dynamic>))
      .toList()
  ..AMCConverted = json['AMCConverted'] as bool?;

Map<String, dynamic> _$OrderDetailsToJson(OrderDetails instance) =>
    <String, dynamic>{
      'IsTaxEnable': instance.IsTaxEnable,
      'OrderList': instance.OrderList?.toJson(),
      'lstAssignToList':
          instance.lstAssignToList?.map((e) => e.toJson()).toList(),
      'lookupDroupDownList': instance.lookupDroupDownList?.toJson(),
      'ImplAgenyDroupDownList': instance.ImplAgenyDroupDownList?.toJson(),
      'HasProductLine': instance.HasProductLine,
      'BillingProductList':
          instance.BillingProductList?.map((e) => e.toJson()).toList(),
      'OrderTaxComponents':
          instance.OrderTaxComponents?.map((e) => e.toJson()).toList(),
      'ShippingAddress': instance.ShippingAddress?.toJson(),
      'OrderStatus': instance.OrderStatus?.map((e) => e.toJson()).toList(),
      'OrderExtracharge':
          instance.OrderExtracharge?.map((e) => e.toJson()).toList(),
      'UserList': instance.UserList?.map((e) => e.toJson()).toList(),
      'CurrencyList': instance.CurrencyList?.map((e) => e.toJson()).toList(),
      'DueAmount': instance.DueAmount,
      'ExtrachargeList':
          instance.ExtrachargeList?.map((e) => e.toJson()).toList(),
      'BillingCompanyList':
          instance.BillingCompanyList?.map((e) => e.toJson()).toList(),
      'TaxList': instance.TaxList?.map((e) => e.toJson()).toList(),
      'SystemSettingList':
          instance.SystemSettingList?.map((e) => e.toJson()).toList(),
      'SubCategoryList':
          instance.SubCategoryList?.map((e) => e.toJson()).toList(),
      'ProductLineList':
          instance.ProductLineList?.map((e) => e.toJson()).toList(),
      'ProcessList': instance.ProcessList?.map((e) => e.toJson()).toList(),
      'HasSubsidyCharges': instance.HasSubsidyCharges,
      'CategoryList': instance.CategoryList?.map((e) => e.toJson()).toList(),
      'InvoiceFromCO': instance.InvoiceFromCO,
      'LastApprovalDetails': instance.LastApprovalDetails?.toJson(),
      'TerritoryList': instance.TerritoryList?.map((e) => e.toJson()).toList(),
      'TotalInvoiceAmount': instance.TotalInvoiceAmount,
      'TotalOrderAmount': instance.TotalOrderAmount,
      'SubsidyValues': instance.SubsidyValues?.map((e) => e.toJson()).toList(),
      'SelectedPOList':
          instance.SelectedPOList?.map((e) => e.toJson()).toList(),
      'AMCConverted': instance.AMCConverted,
    };

ShippingAddressModel _$ShippingAddressModelFromJson(
        Map<String, dynamic> json) =>
    ShippingAddressModel()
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
      ..AddressType = json['AddressType'] as String?
      ..AddressLine1 = json['AddressLine1'] as String?
      ..AddressLine2 = json['AddressLine2'] as String?
      ..City = json['City'] as String?
      ..State = json['State'] as String?
      ..Country = json['Country'] as String?
      ..District = json['District'] as String?
      ..Taluka = json['Taluka'] as String?
      ..ZipCode = json['ZipCode'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..ConsigneeId = json['ConsigneeId'] as String?
      ..ConsigneeName = json['ConsigneeName'] as String?
      ..ContactNo = json['ContactNo'] as String?
      ..StateList = (json['StateList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..DistrictList = (json['DistrictList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..TalukaList = (json['TalukaList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..CityList = (json['CityList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..GSTNumber = json['GSTNumber'] as String?
      ..FullAddress = json['FullAddress'] as String?;

Map<String, dynamic> _$ShippingAddressModelToJson(
        ShippingAddressModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'AddressType': instance.AddressType,
      'AddressLine1': instance.AddressLine1,
      'AddressLine2': instance.AddressLine2,
      'City': instance.City,
      'State': instance.State,
      'Country': instance.Country,
      'District': instance.District,
      'Taluka': instance.Taluka,
      'ZipCode': instance.ZipCode,
      'ReferenceId': instance.ReferenceId,
      'ConsigneeId': instance.ConsigneeId,
      'ConsigneeName': instance.ConsigneeName,
      'ContactNo': instance.ContactNo,
      'StateList': instance.StateList,
      'DistrictList': instance.DistrictList,
      'TalukaList': instance.TalukaList,
      'CityList': instance.CityList,
      'GSTNumber': instance.GSTNumber,
      'FullAddress': instance.FullAddress,
    };

OrderDetailsInfo _$OrderDetailsInfoFromJson(Map<String, dynamic> json) =>
    OrderDetailsInfo()
      ..OrderData = json['OrderData'] == null
          ? null
          : OrderModel.fromJson(json['OrderData'] as Map<String, dynamic>)
      ..lstOrderProcess = (json['lstOrderProcess'] as List<dynamic>?)
          ?.map((e) => OrderProcess.fromJson(e as Map<String, dynamic>))
          .toList()
      ..BillingProduct = (json['BillingProduct'] as List<dynamic>?)
          ?.map((e) => BillingProductModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..OrderPrefixNo = json['OrderPrefixNo'] as String?
      ..InventoryIdsforBill = json['InventoryIdsforBill'] as String?
      ..Role = json['Role'] as String?
      ..OrderAssignees = (json['OrderAssignees'] as List<dynamic>?)
          ?.map((e) => OrderAssigneesModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ProductsListforPR = (json['ProductsListforPR'] as List<dynamic>?)
          ?.map((e) => TwoIds.fromJson(e as Map<String, dynamic>))
          .toList()
      ..Entity = json['Entity'] == null
          ? null
          : entity.fromJson(json['Entity'] as Map<String, dynamic>)
      ..IsDealerUser = json['IsDealerUser'] as bool?
      ..BudgetAmountValidation = json['BudgetAmountValidation'] as bool?;

Map<String, dynamic> _$OrderDetailsInfoToJson(OrderDetailsInfo instance) =>
    <String, dynamic>{
      'OrderData': instance.OrderData,
      'lstOrderProcess': instance.lstOrderProcess,
      'BillingProduct': instance.BillingProduct,
      'OrderPrefixNo': instance.OrderPrefixNo,
      'InventoryIdsforBill': instance.InventoryIdsforBill,
      'Role': instance.Role,
      'OrderAssignees': instance.OrderAssignees,
      'ProductsListforPR': instance.ProductsListforPR,
      'Entity': instance.Entity,
      'IsDealerUser': instance.IsDealerUser,
      'BudgetAmountValidation': instance.BudgetAmountValidation,
    };

OrderAssigneesModel _$OrderAssigneesModelFromJson(Map<String, dynamic> json) =>
    OrderAssigneesModel()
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
      ..OrderId = json['OrderId'] as String?
      ..UserId = json['UserId'] as String?
      ..Comments = json['Comments'] as String?;

Map<String, dynamic> _$OrderAssigneesModelToJson(
        OrderAssigneesModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'OrderId': instance.OrderId,
      'UserId': instance.UserId,
      'Comments': instance.Comments,
    };

TwoIds _$TwoIdsFromJson(Map<String, dynamic> json) => TwoIds()
  ..Id1 = json['Id1'] as String?
  ..Id2 = json['Id2'] as String?;

Map<String, dynamic> _$TwoIdsToJson(TwoIds instance) => <String, dynamic>{
      'Id1': instance.Id1,
      'Id2': instance.Id2,
    };

OrderModel _$OrderModelFromJson(Map<String, dynamic> json) => OrderModel()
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
  ..OrderNo = json['OrderNo'] as int?
  ..OrderPrefix = json['OrderPrefix'] as String?
  ..EntityId = json['EntityId'] as String?
  ..OrderType = json['OrderType'] as String?
  ..BranchId = json['BranchId'] as String?
  ..ProcessStatusId = json['ProcessStatusId'] as String?
  ..CategoryId = json['CategoryId'] as String?
  ..Memo = json['Memo'] as String?
  ..BillingCompanyId = json['BillingCompanyId'] as String?
  ..BillNumber = json['BillNumber'] as String?
  ..ExpiryDate = json['ExpiryDate'] == null
      ? null
      : DateTime.parse(json['ExpiryDate'] as String)
  ..OrderDate = json['OrderDate'] == null
      ? null
      : DateTime.parse(json['OrderDate'] as String)
  ..DeliveryDate = json['DeliveryDate'] == null
      ? null
      : DateTime.parse(json['DeliveryDate'] as String)
  ..DispatchDate = json['DispatchDate'] == null
      ? null
      : DateTime.parse(json['DispatchDate'] as String)
  ..ConvertReferenceId = json['ConvertReferenceId'] as String?
  ..ProductLineId = json['ProductLineId'] as String?
  ..IsProforma = json['IsProforma'] as bool?
  ..TotalAmount = (json['TotalAmount'] as num?)?.toDouble()
  ..PONumber = json['PONumber'] as String?
  ..DealerId = json['DealerId'] as String?
  ..CreditOrderID = json['CreditOrderID'] as String?
  ..ContractorId = json['ContractorId'] as String?
  ..PODate =
      json['PODate'] == null ? null : DateTime.parse(json['PODate'] as String)
  ..ProjectStartDate = json['ProjectStartDate'] == null
      ? null
      : DateTime.parse(json['ProjectStartDate'] as String)
  ..Projectcompletiondate = json['Projectcompletiondate'] == null
      ? null
      : DateTime.parse(json['Projectcompletiondate'] as String)
  ..IsSubOrder = json['IsSubOrder'] as bool?
  ..Currency = json['Currency'] as String?
  ..CostingId = json['CostingId'] as String?
  ..ProjectName = json['ProjectName'] as String?
  ..TenderNumber = json['TenderNumber'] as String?
  ..ImplAgencyName = json['ImplAgencyName'] as String?
  ..LOI = json['LOI'] as String?
  ..LOIDate =
      json['LOIDate'] == null ? null : DateTime.parse(json['LOIDate'] as String)
  ..WorkOrderNo = json['WorkOrderNo'] as String?
  ..WorkOrderDate = json['WorkOrderDate'] == null
      ? null
      : DateTime.parse(json['WorkOrderDate'] as String)
  ..WorkOrderLastDate = json['WorkOrderLastDate'] == null
      ? null
      : DateTime.parse(json['WorkOrderLastDate'] as String)
  ..EWayBillNumber = json['EWayBillNumber'] as String?
  ..IsTallyExport = json['IsTallyExport'] as bool?
  ..WorkOrderId = json['WorkOrderId'] as String?
  ..BeneficiaryCategoryId = json['BeneficiaryCategoryId'] as String?
  ..RegistrationId = json['RegistrationId'] as String?
  ..ProjectTitle = json['ProjectTitle'] as String?
  ..Remark = json['Remark'] as String?
  ..PlantCapacity = (json['PlantCapacity'] as num?)?.toDouble()
  ..ProjectQty = (json['ProjectQty'] as num?)?.toDouble()
  ..ProjectUOMId = json['ProjectUOMId'] as String?
  ..Margin = (json['Margin'] as num?)?.toDouble()
  ..SubCategoryId = json['SubCategoryId'] as String?
  ..PlannedUnit = json['PlannedUnit'] as int?
  ..TDSAccountId = json['TDSAccountId'] as String?
  ..TDSAmount = (json['TDSAmount'] as num?)?.toDouble()
  ..BOMId = json['BOMId'] as String?
  ..BillDate = json['BillDate'] == null
      ? null
      : DateTime.parse(json['BillDate'] as String)
  ..CreditDays = json['CreditDays'] as String?
  ..TransportationTermId = json['TransportationTermId'] as String?
  ..PaymentTermId = json['PaymentTermId'] as String?
  ..MarginType = json['MarginType'] as int?
  ..TerritoryId = json['TerritoryId'] as String?
  ..OrderSourceId = json['OrderSourceId'] as String?
  ..OrderOtherSource = json['OrderOtherSource'] as String?
  ..IsCommission = json['IsCommission'] as bool?
  ..CommissionType = json['CommissionType'] as String?
  ..CommissionTo = json['CommissionTo'] as String?
  ..CommissionAmount = (json['CommissionAmount'] as num?)?.toDouble()
  ..CommissionToId = json['CommissionToId'] as String?
  ..COToQuoteId = json['COToQuoteId'] as String?
  ..ConvertedOrderNo = json['ConvertedOrderNo'] as String?
  ..ConvertedReferenceIds = json['ConvertedReferenceIds'] as String?
  ..COPrefixNo = json['COPrefixNo'] as String?
  ..IsPosted = json['IsPosted'] as bool?
  ..IsPurchaseExpense = json['IsPurchaseExpense'] as bool?
  ..QuotationVersion = json['QuotationVersion'] as int?
  ..CostingPriceType = json['CostingPriceType'] as bool?
  ..ExpenseAccountId = json['ExpenseAccountId'] as String?
  ..PaymentAccountId = json['PaymentAccountId'] as String?
  ..GSTNumber = json['GSTNumber'] as String?
  ..GSTTreatment = json['GSTTreatment'] as int?
  ..IsSubmitted = json['IsSubmitted'] as bool?
  ..IsCancelled = json['IsCancelled'] as bool?
  ..PaymentStatus = json['PaymentStatus'] as int?
  ..IsAmountRoundOf = json['IsAmountRoundOf'] as bool?
  ..EstClosingDate = json['EstClosingDate'] == null
      ? null
      : DateTime.parse(json['EstClosingDate'] as String)
  ..ClosingProbability = (json['ClosingProbability'] as num?)?.toDouble()
  ..LostReason = json['LostReason'] as String?
  ..IsServiceReturn = json['IsServiceReturn'] as bool?
  ..TCSAccountId = json['TCSAccountId'] as String?
  ..TCSAmount = (json['TCSAmount'] as num?)?.toDouble()
  ..IsClosed = json['IsClosed'] as bool?
  ..UserType = json['UserType'] as int?
  ..InvoiceId = json['InvoiceId'] as String?
  ..ImplAgencyAdd1 = json['ImplAgencyAdd1'] as String?
  ..ImplAgencyAdd2 = json['ImplAgencyAdd2'] as String?
  ..ImplAgencyCountryId = json['ImplAgencyCountryId'] as String?
  ..ImplAgencyStateId = json['ImplAgencyStateId'] as String?
  ..ImplAgencyDistrictId = json['ImplAgencyDistrictId'] as String?
  ..ImplAgencyTalukaId = json['ImplAgencyTalukaId'] as String?
  ..ImplAgencyCityId = json['ImplAgencyCityId'] as String?
  ..ImplAgencyZipCode = json['ImplAgencyZipCode'] as String?
  ..ImplAgencyContactName = json['ImplAgencyContactName'] as String?
  ..ImplAgencyContactNo = json['ImplAgencyContactNo'] as String?
  ..ImplAgencyGSTNumber = json['ImplAgencyGSTNumber'] as String?
  ..IRNNo = json['IRNNo'] as String?
  ..EInvQRCode = json['EInvQRCode'] as String?
  ..IsLetterMailSend = json['IsLetterMailSend'] as bool?
  ..ProjectActualStartDate = json['ProjectActualStartDate'] == null
      ? null
      : DateTime.parse(json['ProjectActualStartDate'] as String)
  ..ProjectActualEndDate = json['ProjectActualEndDate'] == null
      ? null
      : DateTime.parse(json['ProjectActualEndDate'] as String)
  ..ProjectEstStartDate = json['ProjectEstStartDate'] == null
      ? null
      : DateTime.parse(json['ProjectEstStartDate'] as String)
  ..ProjectEstEndDate = json['ProjectEstEndDate'] == null
      ? null
      : DateTime.parse(json['ProjectEstEndDate'] as String)
  ..CurrencyConvertRate = (json['CurrencyConvertRate'] as num?)?.toDouble()
  ..IsProductOrTCSTDSChange = json['IsProductOrTCSTDSChange'] as bool?
  ..InvoiceDueDate = json['InvoiceDueDate'] == null
      ? null
      : DateTime.parse(json['InvoiceDueDate'] as String)
  ..UserTeamId = json['UserTeamId'] as String?
  ..CompanyExpenseType = json['CompanyExpenseType'] as bool?
  ..IsSplitProduct = json['IsSplitProduct'] as bool?;

Map<String, dynamic> _$OrderModelToJson(OrderModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'OrderNo': instance.OrderNo,
      'OrderPrefix': instance.OrderPrefix,
      'EntityId': instance.EntityId,
      'OrderType': instance.OrderType,
      'BranchId': instance.BranchId,
      'ProcessStatusId': instance.ProcessStatusId,
      'CategoryId': instance.CategoryId,
      'Memo': instance.Memo,
      'BillingCompanyId': instance.BillingCompanyId,
      'BillNumber': instance.BillNumber,
      'ExpiryDate': instance.ExpiryDate?.toIso8601String(),
      'OrderDate': instance.OrderDate?.toIso8601String(),
      'DeliveryDate': instance.DeliveryDate?.toIso8601String(),
      'DispatchDate': instance.DispatchDate?.toIso8601String(),
      'ConvertReferenceId': instance.ConvertReferenceId,
      'ProductLineId': instance.ProductLineId,
      'IsProforma': instance.IsProforma,
      'TotalAmount': instance.TotalAmount,
      'PONumber': instance.PONumber,
      'DealerId': instance.DealerId,
      'CreditOrderID': instance.CreditOrderID,
      'ContractorId': instance.ContractorId,
      'PODate': instance.PODate?.toIso8601String(),
      'ProjectStartDate': instance.ProjectStartDate?.toIso8601String(),
      'Projectcompletiondate':
          instance.Projectcompletiondate?.toIso8601String(),
      'IsSubOrder': instance.IsSubOrder,
      'Currency': instance.Currency,
      'CostingId': instance.CostingId,
      'ProjectName': instance.ProjectName,
      'TenderNumber': instance.TenderNumber,
      'ImplAgencyName': instance.ImplAgencyName,
      'LOI': instance.LOI,
      'LOIDate': instance.LOIDate?.toIso8601String(),
      'WorkOrderNo': instance.WorkOrderNo,
      'WorkOrderDate': instance.WorkOrderDate?.toIso8601String(),
      'WorkOrderLastDate': instance.WorkOrderLastDate?.toIso8601String(),
      'EWayBillNumber': instance.EWayBillNumber,
      'IsTallyExport': instance.IsTallyExport,
      'WorkOrderId': instance.WorkOrderId,
      'BeneficiaryCategoryId': instance.BeneficiaryCategoryId,
      'RegistrationId': instance.RegistrationId,
      'ProjectTitle': instance.ProjectTitle,
      'Remark': instance.Remark,
      'PlantCapacity': instance.PlantCapacity,
      'ProjectQty': instance.ProjectQty,
      'ProjectUOMId': instance.ProjectUOMId,
      'Margin': instance.Margin,
      'SubCategoryId': instance.SubCategoryId,
      'PlannedUnit': instance.PlannedUnit,
      'TDSAccountId': instance.TDSAccountId,
      'TDSAmount': instance.TDSAmount,
      'BOMId': instance.BOMId,
      'BillDate': instance.BillDate?.toIso8601String(),
      'CreditDays': instance.CreditDays,
      'TransportationTermId': instance.TransportationTermId,
      'PaymentTermId': instance.PaymentTermId,
      'MarginType': instance.MarginType,
      'TerritoryId': instance.TerritoryId,
      'OrderSourceId': instance.OrderSourceId,
      'OrderOtherSource': instance.OrderOtherSource,
      'IsCommission': instance.IsCommission,
      'CommissionType': instance.CommissionType,
      'CommissionTo': instance.CommissionTo,
      'CommissionAmount': instance.CommissionAmount,
      'CommissionToId': instance.CommissionToId,
      'COToQuoteId': instance.COToQuoteId,
      'ConvertedOrderNo': instance.ConvertedOrderNo,
      'ConvertedReferenceIds': instance.ConvertedReferenceIds,
      'COPrefixNo': instance.COPrefixNo,
      'IsPosted': instance.IsPosted,
      'IsPurchaseExpense': instance.IsPurchaseExpense,
      'QuotationVersion': instance.QuotationVersion,
      'CostingPriceType': instance.CostingPriceType,
      'ExpenseAccountId': instance.ExpenseAccountId,
      'PaymentAccountId': instance.PaymentAccountId,
      'GSTNumber': instance.GSTNumber,
      'GSTTreatment': instance.GSTTreatment,
      'IsSubmitted': instance.IsSubmitted,
      'IsCancelled': instance.IsCancelled,
      'PaymentStatus': instance.PaymentStatus,
      'IsAmountRoundOf': instance.IsAmountRoundOf,
      'EstClosingDate': instance.EstClosingDate?.toIso8601String(),
      'ClosingProbability': instance.ClosingProbability,
      'LostReason': instance.LostReason,
      'IsServiceReturn': instance.IsServiceReturn,
      'TCSAccountId': instance.TCSAccountId,
      'TCSAmount': instance.TCSAmount,
      'IsClosed': instance.IsClosed,
      'UserType': instance.UserType,
      'InvoiceId': instance.InvoiceId,
      'ImplAgencyAdd1': instance.ImplAgencyAdd1,
      'ImplAgencyAdd2': instance.ImplAgencyAdd2,
      'ImplAgencyCountryId': instance.ImplAgencyCountryId,
      'ImplAgencyStateId': instance.ImplAgencyStateId,
      'ImplAgencyDistrictId': instance.ImplAgencyDistrictId,
      'ImplAgencyTalukaId': instance.ImplAgencyTalukaId,
      'ImplAgencyCityId': instance.ImplAgencyCityId,
      'ImplAgencyZipCode': instance.ImplAgencyZipCode,
      'ImplAgencyContactName': instance.ImplAgencyContactName,
      'ImplAgencyContactNo': instance.ImplAgencyContactNo,
      'ImplAgencyGSTNumber': instance.ImplAgencyGSTNumber,
      'IRNNo': instance.IRNNo,
      'EInvQRCode': instance.EInvQRCode,
      'IsLetterMailSend': instance.IsLetterMailSend,
      'ProjectActualStartDate':
          instance.ProjectActualStartDate?.toIso8601String(),
      'ProjectActualEndDate': instance.ProjectActualEndDate?.toIso8601String(),
      'ProjectEstStartDate': instance.ProjectEstStartDate?.toIso8601String(),
      'ProjectEstEndDate': instance.ProjectEstEndDate?.toIso8601String(),
      'CurrencyConvertRate': instance.CurrencyConvertRate,
      'IsProductOrTCSTDSChange': instance.IsProductOrTCSTDSChange,
      'InvoiceDueDate': instance.InvoiceDueDate?.toIso8601String(),
      'UserTeamId': instance.UserTeamId,
      'CompanyExpenseType': instance.CompanyExpenseType,
      'IsSplitProduct': instance.IsSplitProduct,
    };

CommonDropdownListViewModel _$CommonDropdownListViewModelFromJson(
        Map<String, dynamic> json) =>
    CommonDropdownListViewModel()
      ..CurrencyList = (json['CurrencyList'] as List<dynamic>?)
          ?.map((e) => DropdownList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..BillingCompanyList = (json['BillingCompanyList'] as List<dynamic>?)
          ?.map((e) =>
              BillingCompanyListModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..UnitOfMeasurementList =
          (json['UnitOfMeasurementList'] as List<dynamic>?)
              ?.map((e) => IDValuePair.fromJson(e as Map<String, dynamic>))
              .toList();

Map<String, dynamic> _$CommonDropdownListViewModelToJson(
        CommonDropdownListViewModel instance) =>
    <String, dynamic>{
      'CurrencyList': instance.CurrencyList,
      'BillingCompanyList': instance.BillingCompanyList,
      'UnitOfMeasurementList': instance.UnitOfMeasurementList,
    };

AddressModel _$AddressModelFromJson(Map<String, dynamic> json) => AddressModel()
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
  ..AddressType = json['AddressType'] as String?
  ..AddressLine1 = json['AddressLine1'] as String?
  ..AddressLine2 = json['AddressLine2'] as String?
  ..City = json['City'] as String?
  ..State = json['State'] as String?
  ..Country = json['Country'] as String?
  ..District = json['District'] as String?
  ..Taluka = json['Taluka'] as String?
  ..ZipCode = json['ZipCode'] as String?
  ..ReferenceId = json['ReferenceId'] as String?
  ..ConsigneeId = json['ConsigneeId'] as String?
  ..ConsigneeName = json['ConsigneeName'] as String?
  ..GSTNumber = json['GSTNumber'] as String?
  ..ContactNo = json['ContactNo'] as String?;

Map<String, dynamic> _$AddressModelToJson(AddressModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'AddressType': instance.AddressType,
      'AddressLine1': instance.AddressLine1,
      'AddressLine2': instance.AddressLine2,
      'City': instance.City,
      'State': instance.State,
      'Country': instance.Country,
      'District': instance.District,
      'Taluka': instance.Taluka,
      'ZipCode': instance.ZipCode,
      'ReferenceId': instance.ReferenceId,
      'ConsigneeId': instance.ConsigneeId,
      'ConsigneeName': instance.ConsigneeName,
      'GSTNumber': instance.GSTNumber,
      'ContactNo': instance.ContactNo,
    };

OrderExtraCharges _$OrderExtraChargesFromJson(Map<String, dynamic> json) =>
    OrderExtraCharges()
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
      ..ExtraChargeId = json['ExtraChargeId'] as String?
      ..OrderId = json['OrderId'] as String?
      ..ChargeAmount = json['ChargeAmount'] as String?
      ..ProductId = json['ProductId'] as String?
      ..FromQty = (json['FromQty'] as num?)?.toDouble()
      ..ToQty = (json['ToQty'] as num?)?.toDouble()
      ..OnSubTotal = json['OnSubTotal'] as bool?
      ..ChargePrice = (json['ChargePrice'] as num?)?.toDouble()
      ..OrderTaxComponent = (json['OrderTaxComponent'] as List<dynamic>?)
          ?.map(
              (e) => OrderTaxComponentModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..RevisedReferenceId = json['RevisedReferenceId'] as String?
      ..IsProductOrTCSTDSChange = json['IsProductOrTCSTDSChange'] as bool?;

Map<String, dynamic> _$OrderExtraChargesToJson(OrderExtraCharges instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'ExtraChargeId': instance.ExtraChargeId,
      'OrderId': instance.OrderId,
      'ChargeAmount': instance.ChargeAmount,
      'ProductId': instance.ProductId,
      'FromQty': instance.FromQty,
      'ToQty': instance.ToQty,
      'OnSubTotal': instance.OnSubTotal,
      'ChargePrice': instance.ChargePrice,
      'OrderTaxComponent': instance.OrderTaxComponent,
      'RevisedReferenceId': instance.RevisedReferenceId,
      'IsProductOrTCSTDSChange': instance.IsProductOrTCSTDSChange,
    };

ExtraChargeListModel _$ExtraChargeListModelFromJson(
        Map<String, dynamic> json) =>
    ExtraChargeListModel()
      ..Id = json['Id'] as String?
      ..ChargeId = json['ChargeId'] as String?
      ..ChargeAmount = json['ChargeAmount'] as String?
      ..Chargepricing = json['Chargepricing'] as String?
      ..Effect = json['Effect'] as int?
      ..Name = json['Name'] as String?
      ..ProductId = json['ProductId'] as String?
      ..FromQty = (json['FromQty'] as num?)?.toDouble()
      ..ToQty = (json['ToQty'] as num?)?.toDouble()
      ..OnSubTotal = json['OnSubTotal'] as bool?
      ..DefaultLoad = json['DefaultLoad'] as bool?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..CustomerSubCategoryId = json['CustomerSubCategoryId'] as String?
      ..CustomerCategoryId = json['CustomerCategoryId'] as String?
      ..OrderId = json['OrderId'] as String?
      ..ExtraChargeId = json['ExtraChargeId'] as String?
      ..Tax = json['Tax'] as String?
      ..IsReadonlyCharge = json['IsReadonlyCharge'] as bool?
      ..RevisedReferenceId = json['RevisedReferenceId'] as String?
      ..IsApplyBillCharge = json['IsApplyBillCharge'] as bool?;

Map<String, dynamic> _$ExtraChargeListModelToJson(
        ExtraChargeListModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'ChargeId': instance.ChargeId,
      'ChargeAmount': instance.ChargeAmount,
      'Chargepricing': instance.Chargepricing,
      'Effect': instance.Effect,
      'Name': instance.Name,
      'ProductId': instance.ProductId,
      'FromQty': instance.FromQty,
      'ToQty': instance.ToQty,
      'OnSubTotal': instance.OnSubTotal,
      'DefaultLoad': instance.DefaultLoad,
      'ProductVariantId': instance.ProductVariantId,
      'CustomerSubCategoryId': instance.CustomerSubCategoryId,
      'CustomerCategoryId': instance.CustomerCategoryId,
      'OrderId': instance.OrderId,
      'ExtraChargeId': instance.ExtraChargeId,
      'Tax': instance.Tax,
      'IsReadonlyCharge': instance.IsReadonlyCharge,
      'RevisedReferenceId': instance.RevisedReferenceId,
      'IsApplyBillCharge': instance.IsApplyBillCharge,
    };

ApproveModel _$ApproveModelFromJson(Map<String, dynamic> json) => ApproveModel()
  ..ApprovalTypeName = json['ApprovalTypeName'] as String?
  ..NameToShow = json['NameToShow'] as String?
  ..ApprovalTypes = json['ApprovalTypes'] as int?
  ..TotalApprovals = json['TotalApprovals'] as int?
  ..ReferenceIdList = (json['ReferenceIdList'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList();

Map<String, dynamic> _$ApproveModelToJson(ApproveModel instance) =>
    <String, dynamic>{
      'ApprovalTypeName': instance.ApprovalTypeName,
      'NameToShow': instance.NameToShow,
      'ApprovalTypes': instance.ApprovalTypes,
      'TotalApprovals': instance.TotalApprovals,
      'ReferenceIdList': instance.ReferenceIdList,
    };

ApprovalListApp _$ApprovalListAppFromJson(Map<String, dynamic> json) =>
    ApprovalListApp()
      ..Id = json['Id'] as String?
      ..OrderNo = json['OrderNo'] as String?
      ..CustomerName = json['CustomerName'] as String?
      ..LeaveType = json['LeaveType'] as String?
      ..EmpName = json['EmpName'] as String?
      ..LeavePeriod = json['LeavePeriod'] as String?
      ..FromDate = json['FromDate'] == null
          ? null
          : DateTime.parse(json['FromDate'] as String)
      ..ToDate = json['ToDate'] == null
          ? null
          : DateTime.parse(json['ToDate'] as String)
      ..StatusId = json['StatusId'] as String?
      ..ApprovalWorkFlowId = json['ApprovalWorkFlowId'] as String?
      ..StatusName = json['StatusName'] as String?
      ..ExpenseName = json['ExpenseName'] as String?
      ..Amount = (json['Amount'] as num?)?.toDouble()
      ..ExpenseCategory = json['ExpenseCategory'] as String?
      ..RequestedBy = json['RequestedBy'] as String?
      ..EDate =
          json['EDate'] == null ? null : DateTime.parse(json['EDate'] as String)
      ..AppliedDate = json['AppliedDate'] == null
          ? null
          : DateTime.parse(json['AppliedDate'] as String)
      ..ActualLeaves = (json['ActualLeaves'] as num?)?.toDouble()
      ..Comments = json['Comments'] as String?
      ..CurrencySign = json['CurrencySign'] as String?
      ..CreatedDate = json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String)
      ..EmployeeId = json['EmployeeId'] as String?
      ..ColorCode = json['ColorCode'] as String?
      ..VendorName = json['VendorName'] as String?;

Map<String, dynamic> _$ApprovalListAppToJson(ApprovalListApp instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'OrderNo': instance.OrderNo,
      'CustomerName': instance.CustomerName,
      'LeaveType': instance.LeaveType,
      'EmpName': instance.EmpName,
      'LeavePeriod': instance.LeavePeriod,
      'FromDate': instance.FromDate?.toIso8601String(),
      'ToDate': instance.ToDate?.toIso8601String(),
      'StatusId': instance.StatusId,
      'ApprovalWorkFlowId': instance.ApprovalWorkFlowId,
      'StatusName': instance.StatusName,
      'ExpenseName': instance.ExpenseName,
      'Amount': instance.Amount,
      'ExpenseCategory': instance.ExpenseCategory,
      'RequestedBy': instance.RequestedBy,
      'EDate': instance.EDate?.toIso8601String(),
      'AppliedDate': instance.AppliedDate?.toIso8601String(),
      'ActualLeaves': instance.ActualLeaves,
      'Comments': instance.Comments,
      'CurrencySign': instance.CurrencySign,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'EmployeeId': instance.EmployeeId,
      'ColorCode': instance.ColorCode,
      'VendorName': instance.VendorName,
    };

InventoryTransactionList _$InventoryTransactionListFromJson(
        Map<String, dynamic> json) =>
    InventoryTransactionList();

Map<String, dynamic> _$InventoryTransactionListToJson(
        InventoryTransactionList instance) =>
    <String, dynamic>{};

MRTransactionListVM _$MRTransactionListVMFromJson(Map<String, dynamic> json) =>
    MRTransactionListVM()
      ..Id = json['Id'] as String?
      ..MaterialRequisitionPrefixNo =
          json['MaterialRequisitionPrefixNo'] as String?
      ..WarehouseName = json['WarehouseName'] as String?
      ..StatusName = json['StatusName'] as String?
      ..ColorCode = json['ColorCode'] as String?
      ..RequestedBy = json['RequestedBy'] as String?
      ..RequestedDate = json['RequestedDate'] as String?
      ..ApprovedBy = json['ApprovedBy'] as String?;

Map<String, dynamic> _$MRTransactionListVMToJson(
        MRTransactionListVM instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'MaterialRequisitionPrefixNo': instance.MaterialRequisitionPrefixNo,
      'WarehouseName': instance.WarehouseName,
      'StatusName': instance.StatusName,
      'ColorCode': instance.ColorCode,
      'RequestedBy': instance.RequestedBy,
      'RequestedDate': instance.RequestedDate,
      'ApprovedBy': instance.ApprovedBy,
    };

InventoryHistory _$InventoryHistoryFromJson(Map<String, dynamic> json) =>
    InventoryHistory()
      ..Id = json['Id'] as String?
      ..InventoryId = json['InventoryId'] as String?
      ..InventoryDate = json['InventoryDate'] as String?
      ..PODateString = json['PODateString'] as String?
      ..InvoiceDateString = json['InvoiceDateString'] as String?
      ..InventoryDate1 = json['InventoryDate1'] == null
          ? null
          : DateTime.parse(json['InventoryDate1'] as String)
      ..DriverName = json['DriverName'] as String?
      ..Name = json['Name'] as String?
      ..VehicalNumber = json['VehicalNumber'] as String?
      ..InventoryStatus = json['InventoryStatus'] as int?
      ..Status = json['Status'] as String?
      ..ReceiptNumber = json['ReceiptNumber'] as String?
      ..InvoiceNo = json['InvoiceNo'] as String?
      ..InvoiceDate = json['InvoiceDate'] == null
          ? null
          : DateTime.parse(json['InvoiceDate'] as String)
      ..VendorId = json['VendorId'] as String?
      ..PONumber = json['PONumber'] as String?
      ..PODate = json['PODate'] == null
          ? null
          : DateTime.parse(json['PODate'] as String)
      ..CustomerId = json['CustomerId'] as String?
      ..InventoryNo = json['InventoryNo'] as int?
      ..Adjustment = (json['Adjustment'] as num?)?.toDouble()
      ..TotalReturnedQty = (json['TotalReturnedQty'] as num?)?.toDouble()
      ..Price = (json['Price'] as num?)?.toDouble()
      ..Label = json['Label'] as String?
      ..HSNCode = json['HSNCode'] as String?
      ..WarehouseID = json['WarehouseID'] as String?
      ..Reason = json['Reason'] as String?
      ..ETA = json['ETA'] == null ? null : DateTime.parse(json['ETA'] as String)
      ..TrackingLink = json['TrackingLink'] as String?
      ..LRNumber = json['LRNumber'] as String?
      ..InsuranceCompany = json['InsuranceCompany'] as String?
      ..InsuranceNo = json['InsuranceNo'] as String?
      ..BookDispatchDate = json['BookDispatchDate'] == null
          ? null
          : DateTime.parse(json['BookDispatchDate'] as String)
      ..ReceivedDate = json['ReceivedDate'] == null
          ? null
          : DateTime.parse(json['ReceivedDate'] as String)
      ..ReceivedBy = json['ReceivedBy'] as String?
      ..ReceivedByName = json['ReceivedByName'] as String?
      ..InventoryAdjustementId = json['InventoryAdjustementId'] as String?
      ..ReceivedQuantity = (json['ReceivedQuantity'] as num?)?.toDouble()
      ..ReceiveQuantity = (json['ReceiveQuantity'] as num?)?.toDouble()
      ..TaxPercentage = json['TaxPercentage'] as String?
      ..TotalProductSerial = json['TotalProductSerial'] as int?
      ..InvBookQty = (json['InvBookQty'] as num?)?.toDouble()
      ..UnitConversionId = json['UnitConversionId'] as String?
      ..UnitConversionUOM = json['UnitConversionUOM'] as String?
      ..ProductCategory = json['ProductCategory'] as String?
      ..ActualQuantity = (json['ActualQuantity'] as num?)?.toDouble()
      ..ActualUnit = json['ActualUnit'] as String?
      ..ProductId = json['ProductId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..ProductReasonId = json['ProductReasonId'] as String?
      ..ProductReason = json['ProductReason'] as String?
      ..PSerialNo = json['PSerialNo'] as String?
      ..CustomerWarranty = json['CustomerWarranty'] as String?
      ..CompanyWarranty = json['CompanyWarranty'] as String?
      ..FromWarehouse = json['FromWarehouse'] as String?
      ..ToWarehouse = json['ToWarehouse'] as String?
      ..FromWarehouseCode = json['FromWarehouseCode'] as String?
      ..ToWarehouseCode = json['ToWarehouseCode'] as String?
      ..PendBookedQty = (json['PendBookedQty'] as num?)?.toDouble()
      ..ReleasedQty = (json['ReleasedQty'] as num?)?.toDouble()
      ..Quantity = json['Quantity'] as int?
      ..PurchaseOrderID = json['PurchaseOrderID'] as String?
      ..SalesOrderId = json['SalesOrderId'] as String?
      ..BillNumber = json['BillNumber'] as String?
      ..DeliveryType = json['DeliveryType'] as String?
      ..EwayBill = json['EwayBill'] as String?
      ..InventoryCreatedBy = json['InventoryCreatedBy'] as String?
      ..FromWarehouseAddress = json['FromWarehouseAddress'] as String?
      ..ToWarehouseAddress = json['ToWarehouseAddress'] as String?
      ..FromWarehouseCompanyName = json['FromWarehouseCompanyName'] as String?
      ..ToWarehouseCompanyName = json['ToWarehouseCompanyName'] as String?
      ..FromWarehouseAddress1 = json['FromWarehouseAddress1'] as String?
      ..ToWarehouseAddress1 = json['ToWarehouseAddress1'] as String?
      ..FromWarehouseAddress2 = json['FromWarehouseAddress2'] as String?
      ..ToWarehouseAddress2 = json['ToWarehouseAddress2'] as String?
      ..FromWarehouseZipCode = json['FromWarehouseZipCode'] as String?
      ..ToWarehouseZipCode = json['ToWarehouseZipCode'] as String?
      ..FromWarehouseState = json['FromWarehouseState'] as String?
      ..ToWarehouseState = json['ToWarehouseState'] as String?
      ..FromWarehouseCity = json['FromWarehouseCity'] as String?
      ..ToWarehouseCity = json['ToWarehouseCity'] as String?
      ..TransportationId = json['TransportationId'] as String?
      ..BatchNoEnable = json['BatchNoEnable'] as bool?
      ..IsForTrackSerialNo = json['IsForTrackSerialNo'] as bool?
      ..FromWarehouseCountryName = json['FromWarehouseCountryName'] as String?
      ..ToWarehouseCountryName = json['ToWarehouseCountryName'] as String?
      ..CompanyName = json['CompanyName'] as String?
      ..ContactName = json['ContactName'] as String?
      ..DriverNumber = json['DriverNumber'] as String?
      ..TransporterGSTNo = json['TransporterGSTNo'] as String?
      ..Freight = json['Freight'] as String?
      ..TransporterName = json['TransporterName'] as String?
      ..PackagingType = json['PackagingType'] as String?
      ..NoOfUnit = (json['NoOfUnit'] as num?)?.toDouble()
      ..OrderQuantity = (json['OrderQuantity'] as num?)?.toDouble()
      ..InventoryReason = json['InventoryReason'] as String?
      ..ReceivedPrice = (json['ReceivedPrice'] as num?)?.toDouble()
      ..ReferenceNumber = json['ReferenceNumber'] as String?
      ..TallyInvoiceNo = json['TallyInvoiceNo'] as String?
      ..FullName = json['FullName'] as String?
      ..TransportationName = json['TransportationName'] as String?
      ..OrderNumber = json['OrderNumber'] as String?
      ..PendingInwardQty = (json['PendingInwardQty'] as num?)?.toDouble()
      ..CreatedByName = json['CreatedByName'] as String?
      ..CreatedDate = json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String)
      ..TrackingLink1 = json['TrackingLink1'] as String?
      ..TrackingLink2 = json['TrackingLink2'] as String?
      ..TrackingLink3 = json['TrackingLink3'] as String?
      ..UOMDecimalPoint = json['UOMDecimalPoint'] as int?
      ..CreatedDateDateString = json['CreatedDateDateString'] as String?
      ..CustomerName = json['CustomerName'] as String?
      ..InvoiceCount = json['InvoiceCount'] as int?
      ..ContractorName = json['ContractorName'] as String?
      ..ContractorId = json['ContractorId'] as String?
      ..QcStatus = json['QcStatus'] as String?
      ..EntityGSTNumber = json['EntityGSTNumber'] as String?
      ..TotalPOBillQty = (json['TotalPOBillQty'] as num?)?.toDouble()
      ..ReplacementType = json['ReplacementType'] as int?
      ..DeliveryStatus = json['DeliveryStatus'] as String?
      ..DeliveryStatusId = json['DeliveryStatusId'] as String?
      ..DeliveredDate = json['DeliveredDate'] == null
          ? null
          : DateTime.parse(json['DeliveredDate'] as String)
      ..stDeliveredDate = json['stDeliveredDate'] as String?
      ..OrderId = json['OrderId'] as String?
      ..IsTransferStock = json['IsTransferStock'] as bool?
      ..WarehouseName = json['WarehouseName'] as String?
      ..OrderNo = json['OrderNo'] as String?
      ..Replacementflg = json['Replacementflg'] as bool?
      ..StatusColor = json['StatusColor'] as String?;

Map<String, dynamic> _$InventoryHistoryToJson(InventoryHistory instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'InventoryId': instance.InventoryId,
      'InventoryDate': instance.InventoryDate,
      'PODateString': instance.PODateString,
      'InvoiceDateString': instance.InvoiceDateString,
      'InventoryDate1': instance.InventoryDate1?.toIso8601String(),
      'DriverName': instance.DriverName,
      'Name': instance.Name,
      'VehicalNumber': instance.VehicalNumber,
      'InventoryStatus': instance.InventoryStatus,
      'Status': instance.Status,
      'ReceiptNumber': instance.ReceiptNumber,
      'InvoiceNo': instance.InvoiceNo,
      'InvoiceDate': instance.InvoiceDate?.toIso8601String(),
      'VendorId': instance.VendorId,
      'PONumber': instance.PONumber,
      'PODate': instance.PODate?.toIso8601String(),
      'CustomerId': instance.CustomerId,
      'InventoryNo': instance.InventoryNo,
      'Adjustment': instance.Adjustment,
      'TotalReturnedQty': instance.TotalReturnedQty,
      'Price': instance.Price,
      'Label': instance.Label,
      'HSNCode': instance.HSNCode,
      'WarehouseID': instance.WarehouseID,
      'Reason': instance.Reason,
      'ETA': instance.ETA?.toIso8601String(),
      'TrackingLink': instance.TrackingLink,
      'LRNumber': instance.LRNumber,
      'InsuranceCompany': instance.InsuranceCompany,
      'InsuranceNo': instance.InsuranceNo,
      'BookDispatchDate': instance.BookDispatchDate?.toIso8601String(),
      'ReceivedDate': instance.ReceivedDate?.toIso8601String(),
      'ReceivedBy': instance.ReceivedBy,
      'ReceivedByName': instance.ReceivedByName,
      'InventoryAdjustementId': instance.InventoryAdjustementId,
      'ReceivedQuantity': instance.ReceivedQuantity,
      'ReceiveQuantity': instance.ReceiveQuantity,
      'TaxPercentage': instance.TaxPercentage,
      'TotalProductSerial': instance.TotalProductSerial,
      'InvBookQty': instance.InvBookQty,
      'UnitConversionId': instance.UnitConversionId,
      'UnitConversionUOM': instance.UnitConversionUOM,
      'ProductCategory': instance.ProductCategory,
      'ActualQuantity': instance.ActualQuantity,
      'ActualUnit': instance.ActualUnit,
      'ProductId': instance.ProductId,
      'ProductVariantId': instance.ProductVariantId,
      'ProductReasonId': instance.ProductReasonId,
      'ProductReason': instance.ProductReason,
      'PSerialNo': instance.PSerialNo,
      'CustomerWarranty': instance.CustomerWarranty,
      'CompanyWarranty': instance.CompanyWarranty,
      'FromWarehouse': instance.FromWarehouse,
      'ToWarehouse': instance.ToWarehouse,
      'FromWarehouseCode': instance.FromWarehouseCode,
      'ToWarehouseCode': instance.ToWarehouseCode,
      'PendBookedQty': instance.PendBookedQty,
      'ReleasedQty': instance.ReleasedQty,
      'Quantity': instance.Quantity,
      'PurchaseOrderID': instance.PurchaseOrderID,
      'SalesOrderId': instance.SalesOrderId,
      'BillNumber': instance.BillNumber,
      'DeliveryType': instance.DeliveryType,
      'EwayBill': instance.EwayBill,
      'InventoryCreatedBy': instance.InventoryCreatedBy,
      'FromWarehouseAddress': instance.FromWarehouseAddress,
      'ToWarehouseAddress': instance.ToWarehouseAddress,
      'FromWarehouseCompanyName': instance.FromWarehouseCompanyName,
      'ToWarehouseCompanyName': instance.ToWarehouseCompanyName,
      'FromWarehouseAddress1': instance.FromWarehouseAddress1,
      'ToWarehouseAddress1': instance.ToWarehouseAddress1,
      'FromWarehouseAddress2': instance.FromWarehouseAddress2,
      'ToWarehouseAddress2': instance.ToWarehouseAddress2,
      'FromWarehouseZipCode': instance.FromWarehouseZipCode,
      'ToWarehouseZipCode': instance.ToWarehouseZipCode,
      'FromWarehouseState': instance.FromWarehouseState,
      'ToWarehouseState': instance.ToWarehouseState,
      'FromWarehouseCity': instance.FromWarehouseCity,
      'ToWarehouseCity': instance.ToWarehouseCity,
      'TransportationId': instance.TransportationId,
      'BatchNoEnable': instance.BatchNoEnable,
      'IsForTrackSerialNo': instance.IsForTrackSerialNo,
      'FromWarehouseCountryName': instance.FromWarehouseCountryName,
      'ToWarehouseCountryName': instance.ToWarehouseCountryName,
      'CompanyName': instance.CompanyName,
      'ContactName': instance.ContactName,
      'DriverNumber': instance.DriverNumber,
      'TransporterGSTNo': instance.TransporterGSTNo,
      'Freight': instance.Freight,
      'TransporterName': instance.TransporterName,
      'PackagingType': instance.PackagingType,
      'NoOfUnit': instance.NoOfUnit,
      'OrderQuantity': instance.OrderQuantity,
      'InventoryReason': instance.InventoryReason,
      'ReceivedPrice': instance.ReceivedPrice,
      'ReferenceNumber': instance.ReferenceNumber,
      'TallyInvoiceNo': instance.TallyInvoiceNo,
      'FullName': instance.FullName,
      'TransportationName': instance.TransportationName,
      'OrderNumber': instance.OrderNumber,
      'PendingInwardQty': instance.PendingInwardQty,
      'CreatedByName': instance.CreatedByName,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'TrackingLink1': instance.TrackingLink1,
      'TrackingLink2': instance.TrackingLink2,
      'TrackingLink3': instance.TrackingLink3,
      'UOMDecimalPoint': instance.UOMDecimalPoint,
      'CreatedDateDateString': instance.CreatedDateDateString,
      'CustomerName': instance.CustomerName,
      'InvoiceCount': instance.InvoiceCount,
      'ContractorName': instance.ContractorName,
      'ContractorId': instance.ContractorId,
      'QcStatus': instance.QcStatus,
      'EntityGSTNumber': instance.EntityGSTNumber,
      'TotalPOBillQty': instance.TotalPOBillQty,
      'ReplacementType': instance.ReplacementType,
      'DeliveryStatus': instance.DeliveryStatus,
      'DeliveryStatusId': instance.DeliveryStatusId,
      'DeliveredDate': instance.DeliveredDate?.toIso8601String(),
      'stDeliveredDate': instance.stDeliveredDate,
      'OrderId': instance.OrderId,
      'IsTransferStock': instance.IsTransferStock,
      'WarehouseName': instance.WarehouseName,
      'OrderNo': instance.OrderNo,
      'Replacementflg': instance.Replacementflg,
      'StatusColor': instance.StatusColor,
    };

InventorySearch _$InventorySearchFromJson(Map<String, dynamic> json) =>
    InventorySearch()
      ..draw = json['draw'] as String
      ..length = json['length'] as int
      ..start = json['start'] as int
      ..Search = json['Search'] as String?
      ..PlId = json['PlId'] as String?
      ..WarehouseID = json['WarehouseID'] as String?
      ..InventoryDate = json['InventoryDate'] == null
          ? null
          : DateTime.parse(json['InventoryDate'] as String)
      ..InventoryToDate = json['InventoryToDate'] == null
          ? null
          : DateTime.parse(json['InventoryToDate'] as String)
      ..CustomerName = json['CustomerName'] as String?
      ..InvoiceNo = json['InvoiceNo'] as String?
      ..UserId = json['UserId'] as String?
      ..ProductCategoryId = json['ProductCategoryId'] as String?
      ..StatusId = json['StatusId'] as int?
      ..SerialNumberStatus = json['SerialNumberStatus'] as int?
      ..InventoryStatus = json['InventoryStatus'] as int?
      ..UserRole = json['UserRole'] as String?
      ..EntityId = json['EntityId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..ProjectId = json['ProjectId'] as String?
      ..ProductVarinatName = json['ProductVarinatName'] as String?;

Map<String, dynamic> _$InventorySearchToJson(InventorySearch instance) =>
    <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'WarehouseID': instance.WarehouseID,
      'InventoryDate': instance.InventoryDate?.toIso8601String(),
      'InventoryToDate': instance.InventoryToDate?.toIso8601String(),
      'CustomerName': instance.CustomerName,
      'InvoiceNo': instance.InvoiceNo,
      'UserId': instance.UserId,
      'ProductCategoryId': instance.ProductCategoryId,
      'StatusId': instance.StatusId,
      'SerialNumberStatus': instance.SerialNumberStatus,
      'InventoryStatus': instance.InventoryStatus,
      'UserRole': instance.UserRole,
      'EntityId': instance.EntityId,
      'ProductVariantId': instance.ProductVariantId,
      'ProjectId': instance.ProjectId,
      'ProductVarinatName': instance.ProductVarinatName,
    };

InventoryList _$InventoryListFromJson(Map<String, dynamic> json) =>
    InventoryList()
      ..RowCount = json['RowCount'] as int?
      ..Id = json['Id'] as String?
      ..InventoryDate = json['InventoryDate'] == null
          ? null
          : DateTime.parse(json['InventoryDate'] as String)
      ..WarehouseID = json['WarehouseID'] as String?
      ..WarehouseName = json['WarehouseName'] as String?
      ..WarehouseLocation = json['WarehouseLocation'] as String?
      ..WarehouseCode = json['WarehouseCode'] as String?
      ..ProductId = json['ProductId'] as String?
      ..ProductName = json['ProductName'] as String?
      ..Quantity = json['Quantity'] as int?
      ..Rate = (json['Rate'] as num?)?.toDouble()
      ..ProductCategory = json['ProductCategory'] as String?
      ..UnitOfMeasurement = json['UnitOfMeasurement'] as String?
      ..ProductCategoryName = json['ProductCategoryName'] as String?
      ..InventoryStatus = json['InventoryStatus'] as int?
      ..Notes = json['Notes'] as String?
      ..SalesOrder = json['SalesOrder'] as String?
      ..PurchaseOrder = json['PurchaseOrder'] as String?
      ..ManufacturingOrder = json['ManufacturingOrder'] as String?
      ..ReceiptNumber = json['ReceiptNumber'] as String?
      ..PONumber = json['PONumber'] as String?
      ..InvoiceNo = json['InvoiceNo'] as String?
      ..CustomerName = json['CustomerName'] as String?
      ..VendorName = json['VendorName'] as String?
      ..EntityCustomerName = json['EntityCustomerName'] as String?
      ..EntityVendorName = json['EntityVendorName'] as String?
      ..CustomerId = json['CustomerId'] as String?
      ..VendorId = json['VendorId'] as String?
      ..InventoryNo = json['InventoryNo'] as int?
      ..SalesOrderID = json['SalesOrderID'] as String?
      ..PurchaseOrderID = json['PurchaseOrderID'] as String?
      ..InventoryId = json['InventoryId'] as String?
      ..SoOrderNo = json['SoOrderNo'] as int?
      ..PoOrderNo = json['PoOrderNo'] as int?
      ..MoOrderNo = json['MoOrderNo'] as int?
      ..TotalProductSerial = json['TotalProductSerial'] as int?
      ..Adjustment = (json['Adjustment'] as num?)?.toDouble()
      ..IsManufacture = json['IsManufacture'] as bool?
      ..MoOrderNo2 = json['MoOrderNo2'] as String?
      ..ProductCategoryId = json['ProductCategoryId'] as String?
      ..BookManufactuingOrder = json['BookManufactuingOrder'] as String?
      ..BookManufactuingOrderNo = json['BookManufactuingOrderNo'] as int?
      ..IsReturn = json['IsReturn'] as bool?
      ..IsOpenStock = json['IsOpenStock'] as bool?
      ..ColorCode = json['ColorCode'] as String?
      ..InventoryDateString = json['InventoryDateString'] as String?
      ..IsTransferStock = json['IsTransferStock'] as bool?
      ..AssemblingDisassemblingId = json['AssemblingDisassemblingId'] as String?
      ..QcStatus = json['QcStatus'] as String?
      ..ReplacementNo = json['ReplacementNo'] as String?
      ..ReplacementType = json['ReplacementType'] as int?
      ..IsSiteWarehouse = json['IsSiteWarehouse'] as bool?
      ..SiteWHOrderNo = json['SiteWHOrderNo'] as String?
      ..statusColor = json['statusColor'] as String?
      ..statusName = json['statusName'] as String?
      ..DCNReceiveId = json['DCNReceiveId'] as String?
      ..Status = json['Status'] as bool?
      ..IsApproval = json['IsApproval'] as bool?;

Map<String, dynamic> _$InventoryListToJson(InventoryList instance) =>
    <String, dynamic>{
      'RowCount': instance.RowCount,
      'Id': instance.Id,
      'InventoryDate': instance.InventoryDate?.toIso8601String(),
      'WarehouseID': instance.WarehouseID,
      'WarehouseName': instance.WarehouseName,
      'WarehouseLocation': instance.WarehouseLocation,
      'WarehouseCode': instance.WarehouseCode,
      'ProductId': instance.ProductId,
      'ProductName': instance.ProductName,
      'Quantity': instance.Quantity,
      'Rate': instance.Rate,
      'ProductCategory': instance.ProductCategory,
      'UnitOfMeasurement': instance.UnitOfMeasurement,
      'ProductCategoryName': instance.ProductCategoryName,
      'InventoryStatus': instance.InventoryStatus,
      'Notes': instance.Notes,
      'SalesOrder': instance.SalesOrder,
      'PurchaseOrder': instance.PurchaseOrder,
      'ManufacturingOrder': instance.ManufacturingOrder,
      'ReceiptNumber': instance.ReceiptNumber,
      'PONumber': instance.PONumber,
      'InvoiceNo': instance.InvoiceNo,
      'CustomerName': instance.CustomerName,
      'VendorName': instance.VendorName,
      'EntityCustomerName': instance.EntityCustomerName,
      'EntityVendorName': instance.EntityVendorName,
      'CustomerId': instance.CustomerId,
      'VendorId': instance.VendorId,
      'InventoryNo': instance.InventoryNo,
      'SalesOrderID': instance.SalesOrderID,
      'PurchaseOrderID': instance.PurchaseOrderID,
      'InventoryId': instance.InventoryId,
      'SoOrderNo': instance.SoOrderNo,
      'PoOrderNo': instance.PoOrderNo,
      'MoOrderNo': instance.MoOrderNo,
      'TotalProductSerial': instance.TotalProductSerial,
      'Adjustment': instance.Adjustment,
      'IsManufacture': instance.IsManufacture,
      'MoOrderNo2': instance.MoOrderNo2,
      'ProductCategoryId': instance.ProductCategoryId,
      'BookManufactuingOrder': instance.BookManufactuingOrder,
      'BookManufactuingOrderNo': instance.BookManufactuingOrderNo,
      'IsReturn': instance.IsReturn,
      'IsOpenStock': instance.IsOpenStock,
      'ColorCode': instance.ColorCode,
      'InventoryDateString': instance.InventoryDateString,
      'IsTransferStock': instance.IsTransferStock,
      'AssemblingDisassemblingId': instance.AssemblingDisassemblingId,
      'QcStatus': instance.QcStatus,
      'ReplacementNo': instance.ReplacementNo,
      'ReplacementType': instance.ReplacementType,
      'IsSiteWarehouse': instance.IsSiteWarehouse,
      'SiteWHOrderNo': instance.SiteWHOrderNo,
      'statusColor': instance.statusColor,
      'statusName': instance.statusName,
      // 'Status': instance.Status,
      // 'IsApproval': instance.IsApproval,
    };

InventoryEditDetail _$InventoryEditDetailFromJson(Map<String, dynamic> json) =>
    InventoryEditDetail()
      ..InventoryViewModel = json['InventoryViewModel'] == null
          ? null
          : InventoryViewModelVM.fromJson(
              json['InventoryViewModel'] as Map<String, dynamic>)
      ..ProductAttributeList = (json['ProductAttributeList'] as List<dynamic>?)
          ?.map((e) =>
              ProductAttributeListModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ProductBatchList = (json['ProductBatchList'] as List<dynamic>?)
          ?.map((e) =>
              ProductBatchViewModalVM.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$InventoryEditDetailToJson(
        InventoryEditDetail instance) =>
    <String, dynamic>{
      'InventoryViewModel': instance.InventoryViewModel?.toJson(),
      'ProductAttributeList':
          instance.ProductAttributeList?.map((e) => e.toJson()).toList(),
      'ProductBatchList':
          instance.ProductBatchList?.map((e) => e.toJson()).toList(),
    };

InventoryViewModelVM _$InventoryViewModelVMFromJson(
        Map<String, dynamic> json) =>
    InventoryViewModelVM()
      ..Id = json['Id'] as String?
      ..CreatedBy = json['CreatedBy'] as String?
      ..CreatedDate = json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String)
      ..UpdatedBy = json['UpdatedBy'] as String?
      ..UpdatedDate = json['UpdatedDate'] == null
          ? null
          : DateTime.parse(json['UpdatedDate'] as String)
      ..InventoryDate = json['InventoryDate'] == null
          ? null
          : DateTime.parse(json['InventoryDate'] as String)
      ..WarehouseID = json['WarehouseID'] as String?
      ..ToWarehouseID = json['ToWarehouseID'] as String?
      ..InvoiceNo = json['InvoiceNo'] as String?
      ..InvoiceDate = json['InvoiceDate'] == null
          ? null
          : DateTime.parse(json['InvoiceDate'] as String)
      ..VendorId = json['VendorId'] as String?
      ..IsReturn = json['IsReturn'] as bool?
      ..ReturnInvoiceReceiptNo = json['ReturnInvoiceReceiptNo'] as String?
      ..PONumber = json['PONumber'] as String?
      ..PODate = json['PODate'] == null
          ? null
          : DateTime.parse(json['PODate'] as String)
      ..CustomerId = json['CustomerId'] as String?
      ..DriverName = json['DriverName'] as String?
      ..VehicalNumber = json['VehicalNumber'] as String?
      ..InventoryNo = json['InventoryNo'] as int?
      ..ReceiptNumber = json['ReceiptNumber'] as String?
      ..SalesOrderID = json['SalesOrderID'] as String?
      ..ETA = json['ETA'] == null ? null : DateTime.parse(json['ETA'] as String)
      ..TrackingLink = json['TrackingLink'] as String?
      ..PurchaseOrderID = json['PurchaseOrderID'] as String?
      ..Reason = json['Reason'] as String?
      ..BranchId = json['BranchId'] as String?
      ..WarehouseLocationId = json['WarehouseLocationId'] as String?
      ..ReceivedDate = json['ReceivedDate'] == null
          ? null
          : DateTime.parse(json['ReceivedDate'] as String)
      ..ReceivedBy = json['ReceivedBy'] as String?
      ..SearchCompanyName = json['SearchCompanyName'] as String?
      ..EntityId = json['EntityId'] as String?
      ..IsSiteWarehouse = json['IsSiteWarehouse'] as bool?
      ..IsTransferStock = json['IsTransferStock'] as bool?
      ..CoOrderNumber1 = json['CoOrderNumber1'] as String?
      ..CustomerName = json['CustomerName'] as String?
      ..LRNumber = json['LRNumber'] as String?
      ..InsuranceCompany = json['InsuranceCompany'] as String?
      ..InsuranceNo = json['InsuranceNo'] as String?
      ..PoOrderNumber1 = json['PoOrderNumber1'] as String?
      ..VendorName = json['VendorName'] as String?
      ..MONumber = json['MONumber'] as String?
      ..ManufacturingOrderId = json['ManufacturingOrderId'] as String?
      ..TransportationId = json['TransportationId'] as String?
      ..ProductReasonId = json['ProductReasonId'] as String?
      ..ProductReason = json['ProductReason'] as String?
      ..DeliveryType = json['DeliveryType'] as String?
      ..EwayBill = json['EwayBill'] as String?
      ..CoOrderNumber = json['CoOrderNumber'] as String?
      ..PoOrderNumber = json['PoOrderNumber'] as String?
      ..ProductName = json['ProductName'] as String?
      ..HSNCode = json['HSNCode'] as String?
      ..UnitConversionUOM = json['UnitConversionUOM'] as String?
      ..Adjustment = (json['Adjustment'] as num?)?.toDouble()
      ..WarehouseCode = json['WarehouseCode'] as String?
      ..WarehouseName = json['WarehouseName'] as String?
      ..BatchNoEnable = json['BatchNoEnable'] as bool?
      ..ContactNo = json['ContactNo'] as String?
      ..EmailId = json['EmailId'] as String?
      ..DriverNumber = json['DriverNumber'] as String?
      ..TransporterGSTNo = json['TransporterGSTNo'] as String?
      ..Freight = json['Freight'] as String?
      ..TransporterName = json['TransporterName'] as String?
      ..PackagingType = json['PackagingType'] as String?
      ..IsClosed = json['IsClosed'] as bool?
      ..ImmediateTransfer = json['ImmediateTransfer'] as bool?
      ..TransferReceiptNo = json['TransferReceiptNo'] as String?
      ..ReferenceNumber = json['ReferenceNumber'] as String?
      ..TallyInvoiceNo = json['TallyInvoiceNo'] as String?
      ..TrackingLink1 = json['TrackingLink1'] as String?
      ..TrackingLink2 = json['TrackingLink2'] as String?
      ..TrackingLink3 = json['TrackingLink3'] as String?
      ..ContractorId = json['ContractorId'] as String?
      ..ContractorName = json['ContractorName'] as String?
      ..TransportationTermsString = json['TransportationTermsString'] as String?
      ..DriverName1 = json['DriverName1'] as String?
      ..DeliveryStatusId = json['DeliveryStatusId'] as String?
      ..DeliveredDate = json['DeliveredDate'] == null
          ? null
          : DateTime.parse(json['DeliveredDate'] as String)
      ..DCNReceiveId = json['DCNReceiveId'] as String?
      ..IsInstallMaterial = json['IsInstallMaterial'] as bool?;

Map<String, dynamic> _$InventoryViewModelVMToJson(
        InventoryViewModelVM instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'InventoryDate': instance.InventoryDate?.toIso8601String(),
      'WarehouseID': instance.WarehouseID,
      'ToWarehouseID': instance.ToWarehouseID,
      'InvoiceNo': instance.InvoiceNo,
      'InvoiceDate': instance.InvoiceDate?.toIso8601String(),
      'VendorId': instance.VendorId,
      'IsReturn': instance.IsReturn,
      'ReturnInvoiceReceiptNo': instance.ReturnInvoiceReceiptNo,
      'PONumber': instance.PONumber,
      'PODate': instance.PODate?.toIso8601String(),
      'CustomerId': instance.CustomerId,
      'DriverName': instance.DriverName,
      'VehicalNumber': instance.VehicalNumber,
      'InventoryNo': instance.InventoryNo,
      'ReceiptNumber': instance.ReceiptNumber,
      'SalesOrderID': instance.SalesOrderID,
      'ETA': instance.ETA?.toIso8601String(),
      'TrackingLink': instance.TrackingLink,
      'PurchaseOrderID': instance.PurchaseOrderID,
      'Reason': instance.Reason,
      'BranchId': instance.BranchId,
      'WarehouseLocationId': instance.WarehouseLocationId,
      'ReceivedDate': instance.ReceivedDate?.toIso8601String(),
      'ReceivedBy': instance.ReceivedBy,
      'SearchCompanyName': instance.SearchCompanyName,
      'EntityId': instance.EntityId,
      'IsSiteWarehouse': instance.IsSiteWarehouse,
      'IsTransferStock': instance.IsTransferStock,
      'CoOrderNumber1': instance.CoOrderNumber1,
      'CustomerName': instance.CustomerName,
      'LRNumber': instance.LRNumber,
      'InsuranceCompany': instance.InsuranceCompany,
      'InsuranceNo': instance.InsuranceNo,
      'PoOrderNumber1': instance.PoOrderNumber1,
      'VendorName': instance.VendorName,
      'MONumber': instance.MONumber,
      'ManufacturingOrderId': instance.ManufacturingOrderId,
      'TransportationId': instance.TransportationId,
      'ProductReasonId': instance.ProductReasonId,
      'ProductReason': instance.ProductReason,
      'DeliveryType': instance.DeliveryType,
      'EwayBill': instance.EwayBill,
      'CoOrderNumber': instance.CoOrderNumber,
      'PoOrderNumber': instance.PoOrderNumber,
      'ProductName': instance.ProductName,
      'HSNCode': instance.HSNCode,
      'UnitConversionUOM': instance.UnitConversionUOM,
      'Adjustment': instance.Adjustment,
      'WarehouseCode': instance.WarehouseCode,
      'WarehouseName': instance.WarehouseName,
      'BatchNoEnable': instance.BatchNoEnable,
      'ContactNo': instance.ContactNo,
      'EmailId': instance.EmailId,
      'DriverNumber': instance.DriverNumber,
      'TransporterGSTNo': instance.TransporterGSTNo,
      'Freight': instance.Freight,
      'TransporterName': instance.TransporterName,
      'PackagingType': instance.PackagingType,
      'IsClosed': instance.IsClosed,
      'ImmediateTransfer': instance.ImmediateTransfer,
      'TransferReceiptNo': instance.TransferReceiptNo,
      'ReferenceNumber': instance.ReferenceNumber,
      'TallyInvoiceNo': instance.TallyInvoiceNo,
      'TrackingLink1': instance.TrackingLink1,
      'TrackingLink2': instance.TrackingLink2,
      'TrackingLink3': instance.TrackingLink3,
      'ContractorId': instance.ContractorId,
      'ContractorName': instance.ContractorName,
      'TransportationTermsString': instance.TransportationTermsString,
      'DriverName1': instance.DriverName1,
      'DeliveryStatusId': instance.DeliveryStatusId,
      'DeliveredDate': instance.DeliveredDate?.toIso8601String(),
      'DCNReceiveId': instance.DCNReceiveId,
      'IsInstallMaterial': instance.IsInstallMaterial,
    };

ProductAttributeListModel _$ProductAttributeListModelFromJson(
        Map<String, dynamic> json) =>
    ProductAttributeListModel()
      ..Id = json['Id'] as String?
      ..InventoryId = json['InventoryId'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..AdjustmentId = json['AdjustmentId'] as String?
      ..ProductName = json['ProductName'] as String?
      ..Name = json['Name'] as String?
      ..ProductId = json['ProductId'] as String?
      ..ProductCategoryId = json['ProductCategoryId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..Answer = json['Answer'] as String?
      ..VariantNo = json['VariantNo'] as int?
      ..FieldName = json['FieldName'] as String?
      ..ProductCode = json['ProductCode'] as String?
      ..WarehouseID = json['WarehouseID'] as String?
      ..CurrentStock = (json['CurrentStock'] as num?)?.toDouble()
      ..TotalBookStock = (json['TotalBookStock'] as num?)?.toDouble()
      ..Adjustment = (json['Adjustment'] as num?)?.toDouble()
      ..ReceivedStock = (json['ReceivedStock'] as num?)?.toDouble()
      ..PastAdjustment = (json['PastAdjustment'] as num?)?.toDouble()
      ..Variants = json['Variants'] as String?
      ..ProductCategory = json['ProductCategory'] as String?
      ..ReceivedPrice = (json['ReceivedPrice'] as num?)?.toDouble()
      ..ProductRate = (json['ProductRate'] as num?)?.toDouble()
      ..ReceivedQty = (json['ReceivedQty'] as num?)?.toDouble()
      ..ReturnedQty = (json['ReturnedQty'] as num?)?.toDouble()
      ..BookedStock = (json['BookedStock'] as num?)?.toDouble()
      ..ApprovedStock = (json['ApprovedStock'] as num?)?.toDouble()
      ..TotalOrderBookStock = (json['TotalOrderBookStock'] as num?)?.toDouble()
      ..RequestedStock = (json['RequestedStock'] as num?)?.toDouble()
      ..DispatchStock = (json['DispatchStock'] as num?)?.toDouble()
      ..UnitConversionQty = (json['UnitConversionQty'] as num?)?.toDouble()
      ..DispatchedQty = (json['DispatchedQty'] as num?)?.toDouble()
      ..CoOrderQty = (json['CoOrderQty'] as num?)?.toDouble()
      ..ProductPrice = (json['ProductPrice'] as num?)?.toDouble()
      ..DispatchedPoQty = (json['DispatchedPoQty'] as num?)?.toDouble()
      ..TotalAdjustmentQty = (json['TotalAdjustmentQty'] as num?)?.toDouble()
      ..PendingQty = (json['PendingQty'] as num?)?.toDouble()
      ..OrderQty = (json['OrderQty'] as num?)?.toDouble()
      ..IsForTrackInventory = json['IsForTrackInventory'] as bool?
      ..IsForTrackSerialNo = json['IsForTrackSerialNo'] as bool?
      ..UnitConversionId = json['UnitConversionId'] as String?
      ..UnitConversionUOM = json['UnitConversionUOM'] as String?
      ..ProductUom = json['ProductUom'] as String?
      ..CustomerWarranty = json['CustomerWarranty'] as String?
      ..CompanyWarranty = json['CompanyWarranty'] as String?
      ..OrderNo = json['OrderNo'] as String?
      ..VendorName = json['VendorName'] as String?
      ..ConvertReferenceId = json['ConvertReferenceId'] as String?
      ..ConvertOrderNo = json['ConvertOrderNo'] as String?
      ..SalesOrderID = json['SalesOrderID'] as String?
      ..PurchaseOrderID = json['PurchaseOrderID'] as String?
      ..IsAddProduct = json['IsAddProduct'] as bool?
      ..PendingReceivedQty = (json['PendingReceivedQty'] as num?)?.toDouble()
      ..TotalRecivedQty = (json['TotalRecivedQty'] as num?)?.toDouble()
      ..RMQuantity = (json['RMQuantity'] as num?)?.toDouble()
      ..TotalOrderQty = (json['TotalOrderQty'] as num?)?.toDouble()
      ..ScrapQuantity = (json['ScrapQuantity'] as num?)?.toDouble()
      ..AvailableQuantity = (json['AvailableQuantity'] as num?)?.toDouble()
      ..ReturnQuantity = (json['ReturnQuantity'] as num?)?.toDouble()
      ..ConsumedQuantity = (json['ConsumedQuantity'] as num?)?.toDouble()
      ..RequestedQuantity = (json['RequestedQuantity'] as num?)?.toDouble()
      ..ReceiveQuantity = (json['ReceiveQuantity'] as num?)?.toDouble()
      ..PendingQuantity = (json['PendingQuantity'] as num?)?.toDouble()
      ..RequiredQuantity = (json['RequiredQuantity'] as num?)?.toDouble()
      ..ManufacturingOrderId = json['ManufacturingOrderId'] as String?
      ..BranchId = json['BranchId'] as String?
      ..ManufacturingProductId = json['ManufacturingProductId'] as String?
      ..UnitOfMeasurementstring = json['UnitOfMeasurementstring'] as String?
      ..Specification = json['Specification'] as String?
      ..IsShowMake = json['IsShowMake'] as bool?
      ..BatchNoEnable = json['BatchNoEnable'] as bool?
      ..MkReturnQuantity = (json['MkReturnQuantity'] as num?)?.toDouble()
      ..MkConsumedQuantity = (json['MkConsumedQuantity'] as num?)?.toDouble()
      ..MkScrapQuantity = (json['MkScrapQuantity'] as num?)?.toDouble()
      ..MkAvailableQuantity = (json['MkAvailableQuantity'] as num?)?.toDouble()
      ..MkReceiveQuantity = (json['MkReceiveQuantity'] as num?)?.toDouble()
      ..TotalProductSerial = json['TotalProductSerial'] as int?
      ..Quantity = json['Quantity'] as int?
      ..InventoryStatus = json['InventoryStatus'] as int?
      ..IsForBatchNo = json['IsForBatchNo'] as bool?
      ..QcRequired = json['QcRequired'] as bool?
      ..InventoryAdjustmentId = json['InventoryAdjustmentId'] as String?
      ..ProductBatchNoList = (json['ProductBatchNoList'] as List<dynamic>?)
          ?.map((e) =>
              ProductBatchViewModalVM.fromJson(e as Map<String, dynamic>))
          .toList()
      ..WarehouseLocationId = json['WarehouseLocationId'] as String?
      ..WarehouseLocationName = json['WarehouseLocationName'] as String?
      ..BatchType = json['BatchType'] as String?
      ..BillingInventoryId = json['BillingInventoryId'] as String?
      ..UOMDecimalPoint = json['UOMDecimalPoint'] as int?
      ..FromQty = (json['FromQty'] as num?)?.toDouble()
      ..ToQty = (json['ToQty'] as num?)?.toDouble()
      ..PurchasePrice = (json['PurchasePrice'] as num?)?.toDouble()
      ..PendingInwardQty = (json['PendingInwardQty'] as num?)?.toDouble()
      ..ConsumedStock = (json['ConsumedStock'] as num?)?.toDouble()
      ..Tolerance = (json['Tolerance'] as num?)?.toDouble()
      ..NegativeTolerance = (json['NegativeTolerance'] as num?)?.toDouble()
      ..ItemDescription = json['ItemDescription'] as String?;

Map<String, dynamic> _$ProductAttributeListModelToJson(
        ProductAttributeListModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'InventoryId': instance.InventoryId,
      'ReferenceId': instance.ReferenceId,
      'AdjustmentId': instance.AdjustmentId,
      'ProductName': instance.ProductName,
      'Name': instance.Name,
      'ProductId': instance.ProductId,
      'ProductCategoryId': instance.ProductCategoryId,
      'ProductVariantId': instance.ProductVariantId,
      'Answer': instance.Answer,
      'VariantNo': instance.VariantNo,
      'FieldName': instance.FieldName,
      'ProductCode': instance.ProductCode,
      'WarehouseID': instance.WarehouseID,
      'CurrentStock': instance.CurrentStock,
      'TotalBookStock': instance.TotalBookStock,
      'Adjustment': instance.Adjustment,
      'ReceivedStock': instance.ReceivedStock,
      'PastAdjustment': instance.PastAdjustment,
      'Variants': instance.Variants,
      'ProductCategory': instance.ProductCategory,
      'ReceivedPrice': instance.ReceivedPrice,
      'ProductRate': instance.ProductRate,
      'ReceivedQty': instance.ReceivedQty,
      'ReturnedQty': instance.ReturnedQty,
      'BookedStock': instance.BookedStock,
      'ApprovedStock': instance.ApprovedStock,
      'TotalOrderBookStock': instance.TotalOrderBookStock,
      'RequestedStock': instance.RequestedStock,
      'DispatchStock': instance.DispatchStock,
      'UnitConversionQty': instance.UnitConversionQty,
      'DispatchedQty': instance.DispatchedQty,
      'CoOrderQty': instance.CoOrderQty,
      'ProductPrice': instance.ProductPrice,
      'DispatchedPoQty': instance.DispatchedPoQty,
      'TotalAdjustmentQty': instance.TotalAdjustmentQty,
      'PendingQty': instance.PendingQty,
      'OrderQty': instance.OrderQty,
      'IsForTrackInventory': instance.IsForTrackInventory,
      'IsForTrackSerialNo': instance.IsForTrackSerialNo,
      'UnitConversionId': instance.UnitConversionId,
      'UnitConversionUOM': instance.UnitConversionUOM,
      'ProductUom': instance.ProductUom,
      'CustomerWarranty': instance.CustomerWarranty,
      'CompanyWarranty': instance.CompanyWarranty,
      'OrderNo': instance.OrderNo,
      'VendorName': instance.VendorName,
      'ConvertReferenceId': instance.ConvertReferenceId,
      'ConvertOrderNo': instance.ConvertOrderNo,
      'SalesOrderID': instance.SalesOrderID,
      'PurchaseOrderID': instance.PurchaseOrderID,
      'IsAddProduct': instance.IsAddProduct,
      'PendingReceivedQty': instance.PendingReceivedQty,
      'TotalRecivedQty': instance.TotalRecivedQty,
      'RMQuantity': instance.RMQuantity,
      'TotalOrderQty': instance.TotalOrderQty,
      'ScrapQuantity': instance.ScrapQuantity,
      'AvailableQuantity': instance.AvailableQuantity,
      'ReturnQuantity': instance.ReturnQuantity,
      'ConsumedQuantity': instance.ConsumedQuantity,
      'RequestedQuantity': instance.RequestedQuantity,
      'ReceiveQuantity': instance.ReceiveQuantity,
      'PendingQuantity': instance.PendingQuantity,
      'RequiredQuantity': instance.RequiredQuantity,
      'ManufacturingOrderId': instance.ManufacturingOrderId,
      'BranchId': instance.BranchId,
      'ManufacturingProductId': instance.ManufacturingProductId,
      'UnitOfMeasurementstring': instance.UnitOfMeasurementstring,
      'Specification': instance.Specification,
      'IsShowMake': instance.IsShowMake,
      'BatchNoEnable': instance.BatchNoEnable,
      'MkReturnQuantity': instance.MkReturnQuantity,
      'MkConsumedQuantity': instance.MkConsumedQuantity,
      'MkScrapQuantity': instance.MkScrapQuantity,
      'MkAvailableQuantity': instance.MkAvailableQuantity,
      'MkReceiveQuantity': instance.MkReceiveQuantity,
      'TotalProductSerial': instance.TotalProductSerial,
      'Quantity': instance.Quantity,
      'InventoryStatus': instance.InventoryStatus,
      'IsForBatchNo': instance.IsForBatchNo,
      'QcRequired': instance.QcRequired,
      'InventoryAdjustmentId': instance.InventoryAdjustmentId,
      'ProductBatchNoList':
          instance.ProductBatchNoList?.map((e) => e.toJson()).toList(),
      'WarehouseLocationId': instance.WarehouseLocationId,
      'WarehouseLocationName': instance.WarehouseLocationName,
      'BatchType': instance.BatchType,
      'BillingInventoryId': instance.BillingInventoryId,
      'UOMDecimalPoint': instance.UOMDecimalPoint,
      'FromQty': instance.FromQty,
      'ToQty': instance.ToQty,
      'PurchasePrice': instance.PurchasePrice,
      'PendingInwardQty': instance.PendingInwardQty,
      'ConsumedStock': instance.ConsumedStock,
      'Tolerance': instance.Tolerance,
      'NegativeTolerance': instance.NegativeTolerance,
      'ItemDescription': instance.ItemDescription,
    };

ProductBatchViewModalVM _$ProductBatchViewModalVMFromJson(
        Map<String, dynamic> json) =>
    ProductBatchViewModalVM()
      ..Id = json['Id'] as String?
      ..ProductBatchNoId = json['ProductBatchNoId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..InventoryId = json['InventoryId'] as String?
      ..InventoryAdjustmentId = json['InventoryAdjustmentId'] as String?
      ..BatchNo = json['BatchNo'] as String?
      ..Variants = json['Variants'] as String?
      ..ManufacturingDate = json['ManufacturingDate'] == null
          ? null
          : DateTime.parse(json['ManufacturingDate'] as String)
      ..ExpiringDate = json['ExpiringDate'] == null
          ? null
          : DateTime.parse(json['ExpiringDate'] as String)
      ..ReceivedDate = json['ReceivedDate'] == null
          ? null
          : DateTime.parse(json['ReceivedDate'] as String)
      ..Price = (json['Price'] as num?)?.toDouble()
      ..Quantity = (json['Quantity'] as num?)?.toDouble()
      ..ReceivedQty = (json['ReceivedQty'] as num?)?.toDouble()
      ..AvailableQty = (json['AvailableQty'] as num?)?.toDouble()
      ..InventoryStatus = json['InventoryStatus'] as int?
      ..ManufacturingDate1 = json['ManufacturingDate1'] as String?
      ..ExpiringDate1 = json['ExpiringDate1'] as String?
      ..CreatedDate1 = json['CreatedDate1'] as String?
      ..UnitConversionUOM = json['UnitConversionUOM'] as String?
      ..WarehouseId = json['WarehouseId'] as String?
      ..WarehouseLocationId = json['WarehouseLocationId'] as String?
      ..IssuesTransferBatchId = json['IssuesTransferBatchId'] as String?
      ..IssueProductBatchNo = json['IssueProductBatchNo'] as String?
      ..TransferDetailId = json['TransferDetailId'] as String?
      ..UnitConversionId = json['UnitConversionId'] as String?
      ..UnitConversionQty = (json['UnitConversionQty'] as num?)?.toDouble()
      ..UOMDecimalPoint = json['UOMDecimalPoint'] as int?;

Map<String, dynamic> _$ProductBatchViewModalVMToJson(
        ProductBatchViewModalVM instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'ProductBatchNoId': instance.ProductBatchNoId,
      'ProductVariantId': instance.ProductVariantId,
      'InventoryId': instance.InventoryId,
      'InventoryAdjustmentId': instance.InventoryAdjustmentId,
      'BatchNo': instance.BatchNo,
      'Variants': instance.Variants,
      'ManufacturingDate': instance.ManufacturingDate?.toIso8601String(),
      'ExpiringDate': instance.ExpiringDate?.toIso8601String(),
      'ReceivedDate': instance.ReceivedDate?.toIso8601String(),
      'Price': instance.Price,
      'Quantity': instance.Quantity,
      'ReceivedQty': instance.ReceivedQty,
      'AvailableQty': instance.AvailableQty,
      'InventoryStatus': instance.InventoryStatus,
      'ManufacturingDate1': instance.ManufacturingDate1,
      'ExpiringDate1': instance.ExpiringDate1,
      'CreatedDate1': instance.CreatedDate1,
      'UnitConversionUOM': instance.UnitConversionUOM,
      'WarehouseId': instance.WarehouseId,
      'WarehouseLocationId': instance.WarehouseLocationId,
      'IssuesTransferBatchId': instance.IssuesTransferBatchId,
      'IssueProductBatchNo': instance.IssueProductBatchNo,
      'TransferDetailId': instance.TransferDetailId,
      'UnitConversionId': instance.UnitConversionId,
      'UnitConversionQty': instance.UnitConversionQty,
      'UOMDecimalPoint': instance.UOMDecimalPoint,
    };

WarehouseViewModel _$WarehouseViewModelFromJson(Map<String, dynamic> json) =>
    WarehouseViewModel()
      ..WarehouseId = json['WarehouseId'] as String?
      ..WarehouseName = json['WarehouseName'] as String?;

Map<String, dynamic> _$WarehouseViewModelToJson(WarehouseViewModel instance) =>
    <String, dynamic>{
      'WarehouseId': instance.WarehouseId,
      'WarehouseName': instance.WarehouseName,
    };

ProductLocationStock _$ProductLocationStockFromJson(
        Map<String, dynamic> json) =>
    ProductLocationStock()
      ..CurrentStock = (json['CurrentStock'] as num?)?.toDouble()
      ..TotalBookStock = (json['TotalBookStock'] as num?)?.toDouble()
      ..TotalOrderBookStock = (json['TotalOrderBookStock'] as num?)?.toDouble()
      ..WarehouseInventoryStock =
          (json['WarehouseInventoryStock'] as num?)?.toDouble()
      ..ProductUom = json['ProductUom'] as String?
      ..WarehouseId = json['WarehouseId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..ProductId = json['ProductId'] as String?
      ..LocationId = json['LocationId'] as String?
      ..UOMDecimalPoint = json['UOMDecimalPoint'] as int?;

Map<String, dynamic> _$ProductLocationStockToJson(
        ProductLocationStock instance) =>
    <String, dynamic>{
      'CurrentStock': instance.CurrentStock,
      'TotalBookStock': instance.TotalBookStock,
      'TotalOrderBookStock': instance.TotalOrderBookStock,
      'WarehouseInventoryStock': instance.WarehouseInventoryStock,
      'ProductUom': instance.ProductUom,
      'WarehouseId': instance.WarehouseId,
      'ProductVariantId': instance.ProductVariantId,
      'ProductId': instance.ProductId,
      'LocationId': instance.LocationId,
      'UOMDecimalPoint': instance.UOMDecimalPoint,
    };

VerifyNumberForReceiveMaterials _$VerifyNumberForReceiveMaterialsFromJson(
        Map<String, dynamic> json) =>
    VerifyNumberForReceiveMaterials()
      ..ReferenceId = json['ReferenceId'] as String?
      ..BranchId = json['BranchId'] as String?
      ..Number = json['Number'] as String?
      ..Type = json['Type'] as String?
      ..InventoryStatus = json['InventoryStatus'] as int?
      ..LooseCheck = json['LooseCheck'] as bool?;

Map<String, dynamic> _$VerifyNumberForReceiveMaterialsToJson(
        VerifyNumberForReceiveMaterials instance) =>
    <String, dynamic>{
      'ReferenceId': instance.ReferenceId,
      'BranchId': instance.BranchId,
      'Number': instance.Number,
      'Type': instance.Type,
      'InventoryStatus': instance.InventoryStatus,
      'LooseCheck': instance.LooseCheck,
    };

ProductWarehouseLocationSearch _$ProductWarehouseLocationSearchFromJson(
        Map<String, dynamic> json) =>
    ProductWarehouseLocationSearch()
      ..WarehouseID = json['WarehouseID'] as String?
      ..ProductVariants = (json['ProductVariants'] as List<dynamic>?)
          ?.map((e) => ProductVariantsModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..Products = (json['Products'] as List<dynamic>?)
          ?.map((e) => ProductsModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..OrderId = json['OrderId'] as String?
      ..Type = json['Type'] as String?;

Map<String, dynamic> _$ProductWarehouseLocationSearchToJson(
        ProductWarehouseLocationSearch instance) =>
    <String, dynamic>{
      'WarehouseID': instance.WarehouseID,
      'ProductVariants': instance.ProductVariants,
      'Products': instance.Products,
      'OrderId': instance.OrderId,
      'Type': instance.Type,
    };

ProductVariantsModel _$ProductVariantsModelFromJson(
        Map<String, dynamic> json) =>
    ProductVariantsModel()
      ..ProductVariantId = json['ProductVariantId'] as String?;

Map<String, dynamic> _$ProductVariantsModelToJson(
        ProductVariantsModel instance) =>
    <String, dynamic>{
      'ProductVariantId': instance.ProductVariantId,
    };

ProductsModel _$ProductsModelFromJson(Map<String, dynamic> json) =>
    ProductsModel()..ProductId = json['ProductId'] as String?;

Map<String, dynamic> _$ProductsModelToJson(ProductsModel instance) =>
    <String, dynamic>{
      'ProductId': instance.ProductId,
    };

POOrderWarehouseWiseReceiveStockVM _$POOrderWarehouseWiseReceiveStockVMFromJson(
        Map<String, dynamic> json) =>
    POOrderWarehouseWiseReceiveStockVM()
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..TotalReceiveStock = (json['TotalReceiveStock'] as num?)?.toDouble()
      ..ReceivedPrice = (json['ReceivedPrice'] as num?)?.toDouble();

Map<String, dynamic> _$POOrderWarehouseWiseReceiveStockVMToJson(
        POOrderWarehouseWiseReceiveStockVM instance) =>
    <String, dynamic>{
      'ProductVariantId': instance.ProductVariantId,
      'TotalReceiveStock': instance.TotalReceiveStock,
      'ReceivedPrice': instance.ReceivedPrice,
    };

WarehouseLocationListModel _$WarehouseLocationListModelFromJson(
        Map<String, dynamic> json) =>
    WarehouseLocationListModel()
      ..ProductWarehouse = (json['ProductWarehouse'] as List<dynamic>?)
          ?.map((e) =>
              ProductWarehouseLocationData.fromJson(e as Map<String, dynamic>))
          .toList()
      ..LocationList = (json['LocationList'] as List<dynamic>?)
          ?.map((e) => IDValuePair.fromJson(e as Map<String, dynamic>))
          .toList()
      ..POOrderWarehouseWiseReceiveStock =
          (json['POOrderWarehouseWiseReceiveStock'] as List<dynamic>?)
              ?.map((e) => POOrderWarehouseWiseReceiveStockVM.fromJson(
                  e as Map<String, dynamic>))
              .toList();

Map<String, dynamic> _$WarehouseLocationListModelToJson(
        WarehouseLocationListModel instance) =>
    <String, dynamic>{
      'ProductWarehouse':
          instance.ProductWarehouse?.map((e) => e.toJson()).toList(),
      'LocationList': instance.LocationList?.map((e) => e.toJson()).toList(),
      'POOrderWarehouseWiseReceiveStock':
          instance.POOrderWarehouseWiseReceiveStock?.map((e) => e.toJson())
              .toList(),
    };

ProductWarehouseLocationData _$ProductWarehouseLocationDataFromJson(
        Map<String, dynamic> json) =>
    ProductWarehouseLocationData()
      ..WarehouseID = json['WarehouseID'] as String?
      ..LocationId = json['LocationId'] as String?
      ..Name = json['Name'] as String?
      ..ProductId = json['ProductId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?;

Map<String, dynamic> _$ProductWarehouseLocationDataToJson(
        ProductWarehouseLocationData instance) =>
    <String, dynamic>{
      'WarehouseID': instance.WarehouseID,
      'LocationId': instance.LocationId,
      'Name': instance.Name,
      'ProductId': instance.ProductId,
      'ProductVariantId': instance.ProductVariantId,
    };

InventoryModel _$InventoryModelFromJson(Map<String, dynamic> json) =>
    InventoryModel()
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
      ..InventoryDate = json['InventoryDate'] == null
          ? null
          : DateTime.parse(json['InventoryDate'] as String)
      ..WarehouseID = json['WarehouseID'] as String?
      ..ToWarehouseID = json['ToWarehouseID'] as String?
      ..InvoiceNo = json['InvoiceNo'] as String?
      ..InvoiceDate = json['InvoiceDate'] == null
          ? null
          : DateTime.parse(json['InvoiceDate'] as String)
      ..VendorId = json['VendorId'] as String?
      ..PONumber = json['PONumber'] as String?
      ..PODate = json['PODate'] == null
          ? null
          : DateTime.parse(json['PODate'] as String)
      ..CustomerId = json['CustomerId'] as String?
      ..DriverName = json['DriverName'] as String?
      ..VehicalNumber = json['VehicalNumber'] as String?
      ..InventoryNo = json['InventoryNo'] as int?
      ..ReceiptNumber = json['ReceiptNumber'] as String?
      ..SalesOrderID = json['SalesOrderID'] as String?
      ..ETA = json['ETA'] == null ? null : DateTime.parse(json['ETA'] as String)
      ..TrackingLink = json['TrackingLink'] as String?
      ..LRNumber = json['LRNumber'] as String?
      ..InsuranceCompany = json['InsuranceCompany'] as String?
      ..InsuranceNo = json['InsuranceNo'] as String?
      ..BookDispatchDate = json['BookDispatchDate'] == null
          ? null
          : DateTime.parse(json['BookDispatchDate'] as String)
      ..PurchaseOrderID = json['PurchaseOrderID'] as String?
      ..Reason = json['Reason'] as String?
      ..BranchId = json['BranchId'] as String?
      ..WarehouseLocationId = json['WarehouseLocationId'] as String?
      ..ReceivedDate = json['ReceivedDate'] == null
          ? null
          : DateTime.parse(json['ReceivedDate'] as String)
      ..ReceivedBy = json['ReceivedBy'] as String?
      ..ProductReasonId = json['ProductReasonId'] as String?
      ..IsTransferStock = json['IsTransferStock'] as bool?
      ..IsReturn = json['IsReturn'] as bool?
      ..IsOpenStock = json['IsOpenStock'] as bool?
      ..ReturnInvoiceReceiptNo = json['ReturnInvoiceReceiptNo'] as String?
      ..ReturnInventoryId = json['ReturnInventoryId'] as String?
      ..BillReceiptId = json['BillReceiptId'] as String?
      ..DeliveryType = json['DeliveryType'] as String?
      ..EwayBill = json['EwayBill'] as String?
      ..TransportationId = json['TransportationId'] as String?
      ..BulkDispatchId = json['BulkDispatchId'] as String?
      ..BatchNoEnable = json['BatchNoEnable'] as bool?
      ..InventoryAdjustment = (json['InventoryAdjustment'] as List<dynamic>?)
          ?.map((e) =>
              InventoryAdjustmentModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..InventoryStatus = json['InventoryStatus'] as int?
      ..ImmediateTransfer = json['ImmediateTransfer'] as bool?
      ..TransferInventoryId = json['TransferInventoryId'] as String?
      ..IsDistributedWarehouse = json['IsDistributedWarehouse'] as bool?
      ..CoIds = (json['CoIds'] as List<dynamic>?)
          ?.map((e) => POIdsVM.fromJson(e as Map<String, dynamic>))
          .toList()
      ..PalletizeIds = (json['PalletizeIds'] as List<dynamic>?)
          ?.map((e) => PalletizeIdsVM.fromJson(e as Map<String, dynamic>))
          .toList()
      ..SerialNoOrder = json['SerialNoOrder'] as String?
      ..TenantId = json['TenantId'] as String?
      ..ProductBatchNoList = (json['ProductBatchNoList'] as List<dynamic>?)
          ?.map((e) => ProductBatchNoBM.fromJson(e as Map<String, dynamic>))
          .toList()
      ..DriverNumber = json['DriverNumber'] as String?
      ..TransporterGSTNo = json['TransporterGSTNo'] as String?
      ..Freight = json['Freight'] as String?
      ..TransporterName = json['TransporterName'] as String?
      ..PackagingType = json['PackagingType'] as String?
      ..ReferenceNumber = json['ReferenceNumber'] as String?
      ..TallyInvoiceNo = json['TallyInvoiceNo'] as String?
      ..TrackingLink1 = json['TrackingLink1'] as String?
      ..TrackingLink2 = json['TrackingLink2'] as String?
      ..TrackingLink3 = json['TrackingLink3'] as String?
      ..QcStatus = json['QcStatus'] as String?
      ..AssemblingDisassemblingId = json['AssemblingDisassemblingId'] as String?
      ..InventoryReferenceId = json['InventoryReferenceId'] as String?
      ..IsFromMobileAPP = json['IsFromMobileAPP'] as bool?
      ..JobWorkManufacturing = json['JobWorkManufacturing'] as bool?
      ..ContractorId = json['ContractorId'] as String?
      ..ReferenceId = json['ReferenceId'] as String?;

Map<String, dynamic> _$InventoryModelToJson(InventoryModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'InventoryDate': instance.InventoryDate?.toIso8601String(),
      'WarehouseID': instance.WarehouseID,
      'ToWarehouseID': instance.ToWarehouseID,
      'InvoiceNo': instance.InvoiceNo,
      'InvoiceDate': instance.InvoiceDate?.toIso8601String(),
      'VendorId': instance.VendorId,
      'PONumber': instance.PONumber,
      'PODate': instance.PODate?.toIso8601String(),
      'CustomerId': instance.CustomerId,
      'DriverName': instance.DriverName,
      'VehicalNumber': instance.VehicalNumber,
      'InventoryNo': instance.InventoryNo,
      'ReceiptNumber': instance.ReceiptNumber,
      'SalesOrderID': instance.SalesOrderID,
      'ETA': instance.ETA?.toIso8601String(),
      'TrackingLink': instance.TrackingLink,
      'LRNumber': instance.LRNumber,
      'InsuranceCompany': instance.InsuranceCompany,
      'InsuranceNo': instance.InsuranceNo,
      'BookDispatchDate': instance.BookDispatchDate?.toIso8601String(),
      'PurchaseOrderID': instance.PurchaseOrderID,
      'Reason': instance.Reason,
      'BranchId': instance.BranchId,
      'WarehouseLocationId': instance.WarehouseLocationId,
      'ReceivedDate': instance.ReceivedDate?.toIso8601String(),
      'ReceivedBy': instance.ReceivedBy,
      'ProductReasonId': instance.ProductReasonId,
      'IsTransferStock': instance.IsTransferStock,
      'IsReturn': instance.IsReturn,
      'IsOpenStock': instance.IsOpenStock,
      'ReturnInvoiceReceiptNo': instance.ReturnInvoiceReceiptNo,
      'ReturnInventoryId': instance.ReturnInventoryId,
      'BillReceiptId': instance.BillReceiptId,
      'DeliveryType': instance.DeliveryType,
      'EwayBill': instance.EwayBill,
      'TransportationId': instance.TransportationId,
      'BulkDispatchId': instance.BulkDispatchId,
      'BatchNoEnable': instance.BatchNoEnable,
      'InventoryAdjustment':
          instance.InventoryAdjustment?.map((e) => e.toJson()).toList(),
      'InventoryStatus': instance.InventoryStatus,
      'ImmediateTransfer': instance.ImmediateTransfer,
      'TransferInventoryId': instance.TransferInventoryId,
      'IsDistributedWarehouse': instance.IsDistributedWarehouse,
      'CoIds': instance.CoIds?.map((e) => e.toJson()).toList(),
      'PalletizeIds': instance.PalletizeIds?.map((e) => e.toJson()).toList(),
      'SerialNoOrder': instance.SerialNoOrder,
      'TenantId': instance.TenantId,
      'ProductBatchNoList':
          instance.ProductBatchNoList?.map((e) => e.toJson()).toList(),
      'DriverNumber': instance.DriverNumber,
      'TransporterGSTNo': instance.TransporterGSTNo,
      'Freight': instance.Freight,
      'TransporterName': instance.TransporterName,
      'PackagingType': instance.PackagingType,
      'ReferenceNumber': instance.ReferenceNumber,
      'TallyInvoiceNo': instance.TallyInvoiceNo,
      'TrackingLink1': instance.TrackingLink1,
      'TrackingLink2': instance.TrackingLink2,
      'TrackingLink3': instance.TrackingLink3,
      'QcStatus': instance.QcStatus,
      'AssemblingDisassemblingId': instance.AssemblingDisassemblingId,
      'InventoryReferenceId': instance.InventoryReferenceId,
      'IsFromMobileAPP': instance.IsFromMobileAPP,
      'JobWorkManufacturing': instance.JobWorkManufacturing,
      'ContractorId': instance.ContractorId,
      'ReferenceId': instance.ReferenceId,
    };

InventoryAdjustmentModel _$InventoryAdjustmentModelFromJson(
        Map<String, dynamic> json) =>
    InventoryAdjustmentModel()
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
      ..InventoryId = json['InventoryId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..Adjustment = (json['Adjustment'] as num?)?.toDouble()
      ..InventoryStatus = json['InventoryStatus'] as int?
      ..ReceivedQuantity = (json['ReceivedQuantity'] as num?)?.toDouble()
      ..ReceivedPrice = (json['ReceivedPrice'] as num?)?.toDouble()
      ..UnitConversionQty = (json['UnitConversionQty'] as num?)?.toDouble()
      ..UnitConversionId = json['UnitConversionId'] as String?
      ..InvBookQty = (json['InvBookQty'] as num?)?.toDouble()
      ..CustomerWarranty = json['CustomerWarranty'] as String?
      ..CompanyWarranty = json['CompanyWarranty'] as String?
      ..DealerWarranty = json['DealerWarranty'] as String?
      ..ReceivePurchaseOrderId = json['ReceivePurchaseOrderId'] as String?
      ..WarehouseLocationId = json['WarehouseLocationId'] as String?
      ..BatchType = json['BatchType'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..QcRequired = json['QcRequired'] as bool?
      ..ProductionGrade = json['ProductionGrade'] as String?
      ..BookFGQuantity = (json['BookFGQuantity'] as num?)?.toDouble()
      ..BookRMQuantity = (json['BookRMQuantity'] as num?)?.toDouble()
      ..ManufacturingOrderId = json['ManufacturingOrderId'] as String?
      ..ManufacturingProductId = json['ManufacturingProductId'] as String?
      ..ManufacturingProductVariantId =
          json['ManufacturingProductVariantId'] as String?
      ..ProductBatchNoList = (json['ProductBatchNoList'] as List<dynamic>?)
          ?.map((e) => ProductBatchNoBM.fromJson(e as Map<String, dynamic>))
          .toList()
      ..KitProductBatchNoList =
          (json['KitProductBatchNoList'] as List<dynamic>?)
              ?.map((e) => ProductBatchNoBM.fromJson(e as Map<String, dynamic>))
              .toList()
      ..ProductVariantInfo = json['ProductVariantInfo'] == null
          ? null
          : ProductVariantInfoVM.fromJson(
              json['ProductVariantInfo'] as Map<String, dynamic>)
      ..ParentProductVariantId = json['ParentProductVariantId'] as String?
      ..AddProductSerial = (json['AddProductSerial'] as num?)?.toDouble()
      ..ItemDescription = json['ItemDescription'] as String?
      ..LandingCost = (json['LandingCost'] as num?)?.toDouble();

Map<String, dynamic> _$InventoryAdjustmentModelToJson(
        InventoryAdjustmentModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'InventoryId': instance.InventoryId,
      'ProductVariantId': instance.ProductVariantId,
      'Adjustment': instance.Adjustment,
      'InventoryStatus': instance.InventoryStatus,
      'ReceivedQuantity': instance.ReceivedQuantity,
      'ReceivedPrice': instance.ReceivedPrice,
      'UnitConversionQty': instance.UnitConversionQty,
      'UnitConversionId': instance.UnitConversionId,
      'InvBookQty': instance.InvBookQty,
      'CustomerWarranty': instance.CustomerWarranty,
      'CompanyWarranty': instance.CompanyWarranty,
      'DealerWarranty': instance.DealerWarranty,
      'ReceivePurchaseOrderId': instance.ReceivePurchaseOrderId,
      'WarehouseLocationId': instance.WarehouseLocationId,
      'BatchType': instance.BatchType,
      'ReferenceId': instance.ReferenceId,
      'QcRequired': instance.QcRequired,
      'ProductionGrade': instance.ProductionGrade,
      'BookFGQuantity': instance.BookFGQuantity,
      'BookRMQuantity': instance.BookRMQuantity,
      'ManufacturingOrderId': instance.ManufacturingOrderId,
      'ManufacturingProductId': instance.ManufacturingProductId,
      'ManufacturingProductVariantId': instance.ManufacturingProductVariantId,
      'ProductBatchNoList':
          instance.ProductBatchNoList?.map((e) => e.toJson()).toList(),
      'KitProductBatchNoList':
          instance.KitProductBatchNoList?.map((e) => e.toJson()).toList(),
      'ProductVariantInfo': instance.ProductVariantInfo?.toJson(),
      'ParentProductVariantId': instance.ParentProductVariantId,
      'AddProductSerial': instance.AddProductSerial,
      'ItemDescription': instance.ItemDescription,
      'LandingCost': instance.LandingCost,
    };

ProductVariantInfoVM _$ProductVariantInfoVMFromJson(
        Map<String, dynamic> json) =>
    ProductVariantInfoVM()
      ..ProductId = json['ProductId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..IsForTrackInventory = json['IsForTrackInventory'] as bool?
      ..IsForTrackSerialNo = json['IsForTrackSerialNo'] as bool?
      ..IsKitProduct = json['IsKitProduct'] as bool?
      ..IsForBatchNo = json['IsForBatchNo'] as bool?;

Map<String, dynamic> _$ProductVariantInfoVMToJson(
        ProductVariantInfoVM instance) =>
    <String, dynamic>{
      'ProductId': instance.ProductId,
      'ProductVariantId': instance.ProductVariantId,
      'IsForTrackInventory': instance.IsForTrackInventory,
      'IsForTrackSerialNo': instance.IsForTrackSerialNo,
      'IsKitProduct': instance.IsKitProduct,
      'IsForBatchNo': instance.IsForBatchNo,
    };

ProductBatchNoBM _$ProductBatchNoBMFromJson(Map<String, dynamic> json) =>
    ProductBatchNoBM()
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
      ..Status = json['Status'] as String?
      ..InventoryId = json['InventoryId'] as String?
      ..IssueProductBatchNo = json['IssueProductBatchNo'] as String?
      ..AutoBatchNo = json['AutoBatchNo'] as int?
      ..InventoryAdjustmentId = json['InventoryAdjustmentId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..BatchNo = json['BatchNo'] as String?
      ..CreatedDate1 = json['CreatedDate1'] as String?
      ..ManufacturingDate = json['ManufacturingDate'] == null
          ? null
          : DateTime.parse(json['ManufacturingDate'] as String)
      ..ExpiringDate = json['ExpiringDate'] == null
          ? null
          : DateTime.parse(json['ExpiringDate'] as String)
      ..ReceivedDate = json['ReceivedDate'] == null
          ? null
          : DateTime.parse(json['ReceivedDate'] as String)
      ..Price = (json['Price'] as num?)?.toDouble()
      ..Quantity = (json['Quantity'] as num?)?.toDouble()
      ..ReceivedQty = (json['ReceivedQty'] as num?)?.toDouble()
      ..AvailableQty = (json['AvailableQty'] as num?)?.toDouble()
      ..ProductBatchNoId = json['ProductBatchNoId'] as String?
      ..InventoryStatus = json['InventoryStatus'] as int?
      ..TenantId = json['TenantId'] as String?
      ..WarehouseId = json['WarehouseId'] as String?
      ..WarehouseLocationId = json['WarehouseLocationId'] as String?
      ..TransferDetailId = json['TransferDetailId'] as String?
      ..IssuesTransferBatchId = json['IssuesTransferBatchId'] as String?
      ..UnitConversionQty = (json['UnitConversionQty'] as num?)?.toDouble()
      ..UnitConversionId = json['UnitConversionId'] as String?
      ..selected = json['selected'] as bool?
      ..IsInstallMaterial = json['IsInstallMaterial'] as bool?
      ..LandingCost = (json['LandingCost'] as num?)?.toDouble();

Map<String, dynamic> _$ProductBatchNoBMToJson(ProductBatchNoBM instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'Status': instance.Status,
      'InventoryId': instance.InventoryId,
      'IssueProductBatchNo': instance.IssueProductBatchNo,
      'AutoBatchNo': instance.AutoBatchNo,
      'InventoryAdjustmentId': instance.InventoryAdjustmentId,
      'ProductVariantId': instance.ProductVariantId,
      'BatchNo': instance.BatchNo,
      'CreatedDate1': instance.CreatedDate1,
      'ManufacturingDate': instance.ManufacturingDate?.toIso8601String(),
      'ExpiringDate': instance.ExpiringDate?.toIso8601String(),
      'ReceivedDate': instance.ReceivedDate?.toIso8601String(),
      'Price': instance.Price,
      'Quantity': instance.Quantity,
      'ReceivedQty': instance.ReceivedQty,
      'AvailableQty': instance.AvailableQty,
      'ProductBatchNoId': instance.ProductBatchNoId,
      'InventoryStatus': instance.InventoryStatus,
      'TenantId': instance.TenantId,
      'WarehouseId': instance.WarehouseId,
      'WarehouseLocationId': instance.WarehouseLocationId,
      'TransferDetailId': instance.TransferDetailId,
      'IssuesTransferBatchId': instance.IssuesTransferBatchId,
      'UnitConversionQty': instance.UnitConversionQty,
      'UnitConversionId': instance.UnitConversionId,
      'selected': instance.selected,
      'IsInstallMaterial': instance.IsInstallMaterial,
      'LandingCost': instance.LandingCost,
    };

PalletizeIdsVM _$PalletizeIdsVMFromJson(Map<String, dynamic> json) =>
    PalletizeIdsVM()..PalletizeId = json['PalletizeId'] as String?;

Map<String, dynamic> _$PalletizeIdsVMToJson(PalletizeIdsVM instance) =>
    <String, dynamic>{
      'PalletizeId': instance.PalletizeId,
    };

POIdsVM _$POIdsVMFromJson(Map<String, dynamic> json) =>
    POIdsVM()..Id = json['Id'] as String?;

Map<String, dynamic> _$POIdsVMToJson(POIdsVM instance) => <String, dynamic>{
      'Id': instance.Id,
    };

WareHouseListVM _$WareHouseListVMFromJson(Map<String, dynamic> json) =>
    WareHouseListVM()
      ..Id = json['Id'] as String?
      ..WarehouseName = json['WarehouseName'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..IsSiteWarehouse = json['IsSiteWarehouse'] as bool?
      ..IsDisable = json['IsDisable'] as bool?;

Map<String, dynamic> _$WareHouseListVMToJson(WareHouseListVM instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'WarehouseName': instance.WarehouseName,
      'ReferenceId': instance.ReferenceId,
      'IsSiteWarehouse': instance.IsSiteWarehouse,
      'IsDisable': instance.IsDisable,
    };

InventoryStcokSearch _$InventoryStcokSearchFromJson(
        Map<String, dynamic> json) =>
    InventoryStcokSearch()
      ..PurchaseOrderID = json['PurchaseOrderID'] as String?
      ..WarehouseID = json['WarehouseID'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..OrderId = json['OrderId'] as String?
      ..BOMId = json['BOMId'] as String?;

Map<String, dynamic> _$InventoryStcokSearchToJson(
        InventoryStcokSearch instance) =>
    <String, dynamic>{
      'PurchaseOrderID': instance.PurchaseOrderID,
      'WarehouseID': instance.WarehouseID,
      'ProductVariantId': instance.ProductVariantId,
      'OrderId': instance.OrderId,
      'BOMId': instance.BOMId,
    };

StockTransferData _$StockTransferDataFromJson(Map<String, dynamic> json) =>
    StockTransferData()
      ..Name = json['Name'] as String?
      ..ProductCategory = json['ProductCategory'] as String?
      ..ProductUom = json['ProductUom'] as String?
      ..WarehouseCode = json['WarehouseCode'] as String?
      ..LocationCode = json['LocationCode'] as String?
      ..ProductCode = json['ProductCode'] as String?
      ..WarehouseId = json['WarehouseId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..ProductId = json['ProductId'] as String?
      ..UnitOfMeasurement = json['UnitOfMeasurement'] as String?
      ..CurrentStock = (json['CurrentStock'] as num?)?.toDouble()
      ..TotalBookStock = (json['TotalBookStock'] as num?)?.toDouble()
      ..TotalOrderBookStock = (json['TotalOrderBookStock'] as num?)?.toDouble()
      ..UOMDecimalPoint = json['UOMDecimalPoint'] as int?;

Map<String, dynamic> _$StockTransferDataToJson(StockTransferData instance) =>
    <String, dynamic>{
      'Name': instance.Name,
      'ProductCategory': instance.ProductCategory,
      'ProductUom': instance.ProductUom,
      'WarehouseCode': instance.WarehouseCode,
      'LocationCode': instance.LocationCode,
      'ProductCode': instance.ProductCode,
      'WarehouseId': instance.WarehouseId,
      'ProductVariantId': instance.ProductVariantId,
      'ProductId': instance.ProductId,
      'UnitOfMeasurement': instance.UnitOfMeasurement,
      'CurrentStock': instance.CurrentStock,
      'TotalBookStock': instance.TotalBookStock,
      'TotalOrderBookStock': instance.TotalOrderBookStock,
      'UOMDecimalPoint': instance.UOMDecimalPoint,
    };

ApprovalObjects _$ApprovalObjectsFromJson(Map<String, dynamic> json) =>
    ApprovalObjects()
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
      ..ObjectId = json['ObjectId'] as String?
      ..ObjectType = json['ObjectType'] as String?
      ..ApprovalStatus = json['ApprovalStatus'] as bool?
      ..ApprovalDate = json['ApprovalDate'] == null
          ? null
          : DateTime.parse(json['ApprovalDate'] as String)
      ..Comments = json['Comments'] as String?
      ..ApprovedBy = json['ApprovedBy'] as String?
      ..Status = json['Status'] as String?
      ..DocumentId = json['DocumentId'] as String?
      ..ApprovalWorkFlowId = json['ApprovalWorkFlowId'] as String?
      ..ApprovalValue = json['ApprovalValue'] as String?
      ..IsSendBack = json['IsSendBack'] as bool?
      ..IsCancelled = json['IsCancelled'] as bool?
      ..AssignTo = json['AssignTo'] as String?
      ..BranchId = json['BranchId'] as String?
      ..ReApproval = json['ReApproval'] as bool?
      ..ReSubmittedById = json['ReSubmittedById'] as String?
      ..ApprovedSource = json['ApprovedSource'] as String?;

Map<String, dynamic> _$ApprovalObjectsToJson(ApprovalObjects instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'ObjectId': instance.ObjectId,
      'ObjectType': instance.ObjectType,
      'ApprovalStatus': instance.ApprovalStatus,
      'ApprovalDate': instance.ApprovalDate?.toIso8601String(),
      'Comments': instance.Comments,
      'ApprovedBy': instance.ApprovedBy,
      'Status': instance.Status,
      'DocumentId': instance.DocumentId,
      'ApprovalWorkFlowId': instance.ApprovalWorkFlowId,
      'ApprovalValue': instance.ApprovalValue,
      'IsSendBack': instance.IsSendBack,
      'IsCancelled': instance.IsCancelled,
      'AssignTo': instance.AssignTo,
      'BranchId': instance.BranchId,
      'ReApproval': instance.ReApproval,
      'ReSubmittedById': instance.ReSubmittedById,
      'ApprovedSource': instance.ApprovedSource,
    };

PaymentRequestDataTableViewModel _$PaymentRequestDataTableViewModelFromJson(
        Map<String, dynamic> json) =>
    PaymentRequestDataTableViewModel()
      ..RowCount = json['RowCount'] as int?
      ..Id = json['Id'] as String?
      ..CreatedDate = json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String)
      ..PaymentRequestPrifix = json['PaymentRequestPrifix'] as String?
      ..PaymentRequestNo = json['PaymentRequestNo'] as int?
      ..RequestedAmount = (json['RequestedAmount'] as num?)?.toDouble()
      ..RequestedPercentage = (json['RequestedPercentage'] as num?)?.toDouble()
      ..ApprovedAmount = (json['ApprovedAmount'] as num?)?.toDouble()
      ..ApprovedPercentage = (json['ApprovedPercentage'] as num?)?.toDouble()
      ..RequestType = json['RequestType'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..ApprovedByName = json['ApprovedByName'] as String?
      ..ApprovedDate = json['ApprovedDate'] == null
          ? null
          : DateTime.parse(json['ApprovedDate'] as String)
      ..Description = json['Description'] as String?
      ..StatusName = json['StatusName'] as String?
      ..StatusId = json['StatusId'] as String?
      ..BranchId = json['BranchId'] as String?
      ..ApprovedBy = json['ApprovedBy'] as String?
      ..TotalOrderAmount = (json['TotalOrderAmount'] as num?)?.toDouble()
      ..OrderType = json['OrderType'] as String?
      ..ReferenceOrderNo = json['ReferenceOrderNo'] as String?
      ..IsAuthorized = json['IsAuthorized'] as bool?
      ..WorkFlowId = json['WorkFlowId'] as String?
      ..PaymentEntryId = json['PaymentEntryId'] as String?
      ..ApprovedStatusId = json['ApprovedStatusId'] as String?
      ..PendingStatusId = json['PendingStatusId'] as String?
      ..EntityName = json['EntityName'] as String?
      ..ContactName = json['ContactName'] as String?
      ..ContactNo = json['ContactNo'] as String?
      ..FullAddress = json['FullAddress'] as String?
      ..OrderDueAmount = (json['OrderDueAmount'] as num?)?.toDouble()
      ..PartyAccountName = json['PartyAccountName'] as String?
      ..PartyAccountId = json['PartyAccountId'] as String?
      ..ProjectName = json['ProjectName'] as String?
      ..ActualOrderType = json['ActualOrderType'] as String?
      ..ActualRemainingAmount =
          (json['ActualRemainingAmount'] as num?)?.toDouble()
      ..IsPaid = json['IsPaid'] as bool?
      ..ConvertedReferenceNo = json['ConvertedReferenceNo'] as String?
      ..ConvertedEntityName = json['ConvertedEntityName'] as String?
      ..ConvertedContactName = json['ConvertedContactName'] as String?
      ..ConvertedContactNo = json['ConvertedContactNo'] as String?
      ..ProjectId = json['ProjectId'] as String?
      ..ApprovedSystemMsg = json['ApprovedSystemMsg'] as String?
      ..EmailId = json['EmailId'] as String?;

Map<String, dynamic> _$PaymentRequestDataTableViewModelToJson(
        PaymentRequestDataTableViewModel instance) =>
    <String, dynamic>{
      'RowCount': instance.RowCount,
      'Id': instance.Id,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'PaymentRequestPrifix': instance.PaymentRequestPrifix,
      'PaymentRequestNo': instance.PaymentRequestNo,
      'RequestedAmount': instance.RequestedAmount,
      'RequestedPercentage': instance.RequestedPercentage,
      'ApprovedAmount': instance.ApprovedAmount,
      'ApprovedPercentage': instance.ApprovedPercentage,
      'RequestType': instance.RequestType,
      'ReferenceId': instance.ReferenceId,
      'ApprovedByName': instance.ApprovedByName,
      'ApprovedDate': instance.ApprovedDate?.toIso8601String(),
      'Description': instance.Description,
      'StatusName': instance.StatusName,
      'StatusId': instance.StatusId,
      'BranchId': instance.BranchId,
      'ApprovedBy': instance.ApprovedBy,
      'TotalOrderAmount': instance.TotalOrderAmount,
      'OrderType': instance.OrderType,
      'ReferenceOrderNo': instance.ReferenceOrderNo,
      'IsAuthorized': instance.IsAuthorized,
      'WorkFlowId': instance.WorkFlowId,
      'PaymentEntryId': instance.PaymentEntryId,
      'ApprovedStatusId': instance.ApprovedStatusId,
      'PendingStatusId': instance.PendingStatusId,
      'EntityName': instance.EntityName,
      'ContactName': instance.ContactName,
      'ContactNo': instance.ContactNo,
      'FullAddress': instance.FullAddress,
      'OrderDueAmount': instance.OrderDueAmount,
      'PartyAccountName': instance.PartyAccountName,
      'PartyAccountId': instance.PartyAccountId,
      'ProjectName': instance.ProjectName,
      'ActualOrderType': instance.ActualOrderType,
      'ActualRemainingAmount': instance.ActualRemainingAmount,
      'IsPaid': instance.IsPaid,
      'ConvertedReferenceNo': instance.ConvertedReferenceNo,
      'ConvertedEntityName': instance.ConvertedEntityName,
      'ConvertedContactName': instance.ConvertedContactName,
      'ConvertedContactNo': instance.ConvertedContactNo,
      'ProjectId': instance.ProjectId,
      'ApprovedSystemMsg': instance.ApprovedSystemMsg,
      'EmailId': instance.EmailId,
    };

Product_Variant_Data_MP _$Product_Variant_Data_MPFromJson(
        Map<String, dynamic> json) =>
    Product_Variant_Data_MP()
      ..ProductId = json['ProductId'] as String?
      ..ProductCategoryId = json['ProductCategoryId'] as String?
      ..ProductAttributeVariantId = json['ProductAttributeVariantId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..ProductName = json['ProductName'] as String?
      ..Name = json['Name'] as String?
      ..ProductCategoryName = json['ProductCategoryName'] as String?;

Map<String, dynamic> _$Product_Variant_Data_MPToJson(
        Product_Variant_Data_MP instance) =>
    <String, dynamic>{
      'ProductId': instance.ProductId,
      'ProductCategoryId': instance.ProductCategoryId,
      'ProductAttributeVariantId': instance.ProductAttributeVariantId,
      'ProductVariantId': instance.ProductVariantId,
      'ProductName': instance.ProductName,
      'Name': instance.Name,
      'ProductCategoryName': instance.ProductCategoryName,
    };

LeavesRequestt _$LeavesRequesttFromJson(Map<String, dynamic> json) =>
    LeavesRequestt()
      ..BranchId = json['BranchId'] as String?
      ..FromDate = json['FromDate'] == null
          ? null
          : DateTime.parse(json['FromDate'] as String)
      ..ToDate = json['ToDate'] == null
          ? null
          : DateTime.parse(json['ToDate'] as String)
      ..LeaveID = json['LeaveID'] as String?
      ..EmployeeId = json['EmployeeId'] as String?
      ..LeaveType = json['LeaveType'] as String?
      ..LeavePeriod = json['LeavePeriod'] as String?
      ..EmpGender = json['EmpGender'] as String?
      ..LeaveTypeName = json['LeaveTypeName'] as String?
      ..endOfDate = json['endOfDate'] == null
          ? null
          : DateTime.parse(json['endOfDate'] as String);

Map<String, dynamic> _$LeavesRequesttToJson(LeavesRequestt instance) =>
    <String, dynamic>{
      'BranchId': instance.BranchId,
      'FromDate': instance.FromDate?.toIso8601String(),
      'ToDate': instance.ToDate?.toIso8601String(),
      'LeaveID': instance.LeaveID,
      'EmployeeId': instance.EmployeeId,
      'LeaveType': instance.LeaveType,
      'LeavePeriod': instance.LeavePeriod,
      'EmpGender': instance.EmpGender,
      'LeaveTypeName': instance.LeaveTypeName,
      'endOfDate': instance.endOfDate?.toIso8601String(),
    };

LeavesBalanceVM _$LeavesBalanceVMFromJson(Map<String, dynamic> json) =>
    LeavesBalanceVM()
      ..ID = json['ID'] as String?
      ..Name = json['Name'] as String?
      ..Value = json['Value'] as String?
      ..ActualLeaves = json['ActualLeaves'] as String?
      ..EmployeeId = json['EmployeeId'] as String?;

Map<String, dynamic> _$LeavesBalanceVMToJson(LeavesBalanceVM instance) =>
    <String, dynamic>{
      'ID': instance.ID,
      'Name': instance.Name,
      'Value': instance.Value,
      'ActualLeaves': instance.ActualLeaves,
      'EmployeeId': instance.EmployeeId,
    };

LeavesSearch _$LeavesSearchFromJson(Map<String, dynamic> json) => LeavesSearch()
  ..draw = json['draw'] as String
  ..length = json['length'] as int
  ..start = json['start'] as int
  ..Search = json['Search'] as String?
  ..PlId = json['PlId'] as String?
  ..EmployeeId = json['EmployeeId'] as String?
  ..Designation = json['Designation'] as String?
  ..Department = json['Department'] as String?
  ..FromDate = json['FromDate'] == null
      ? null
      : DateTime.parse(json['FromDate'] as String)
  ..ToDate =
      json['ToDate'] == null ? null : DateTime.parse(json['ToDate'] as String)
  ..BranchId = json['BranchId'] as String?
  ..IsFromMobileAPP = json['IsFromMobileAPP'] as bool?
  ..CommonSearch = json['CommonSearch'] as String?
  ..userrole =
      (json['userrole'] as List<dynamic>?)?.map((e) => e as String).toList()
  ..SearchStatus = json['SearchStatus'] as String?
  ..LeaveType = json['LeaveType'] as String?
  ..LeaveTypeName = json['LeaveTypeName'] as String?
  ..LeavePeriod = json['LeavePeriod'] as String?
  ..LeavePeriodName = json['LeavePeriodName'] as String?
  ..LeaveDW = json['LeaveDW'] as String?
  ..LeaveDate = json['LeaveDate'] == null
      ? null
      : DateTime.parse(json['LeaveDate'] as String)
  ..EmployeeName = json['EmployeeName'] as String?;

Map<String, dynamic> _$LeavesSearchToJson(LeavesSearch instance) =>
    <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'EmployeeId': instance.EmployeeId,
      'Designation': instance.Designation,
      'Department': instance.Department,
      'FromDate': instance.FromDate?.toIso8601String(),
      'ToDate': instance.ToDate?.toIso8601String(),
      'BranchId': instance.BranchId,
      'IsFromMobileAPP': instance.IsFromMobileAPP,
      'CommonSearch': instance.CommonSearch,
      'userrole': instance.userrole,
      'SearchStatus': instance.SearchStatus,
      'LeaveType': instance.LeaveType,
      'LeaveTypeName': instance.LeaveTypeName,
      'LeavePeriod': instance.LeavePeriod,
      'LeavePeriodName': instance.LeavePeriodName,
      'LeaveDW': instance.LeaveDW,
      'LeaveDate': instance.LeaveDate?.toIso8601String(),
      'EmployeeName': instance.EmployeeName,
    };

LeavesList _$LeavesListFromJson(Map<String, dynamic> json) => LeavesList()
  ..RowCount = json['RowCount'] as int?
  ..BranchId = json['BranchId'] as String?
  ..Id = json['Id'] as String?
  ..FullName = json['FullName'] as String?
  ..FirstName = json['FirstName'] as String?
  ..LastName = json['LastName'] as String?
  ..FromDate = json['FromDate'] == null
      ? null
      : DateTime.parse(json['FromDate'] as String)
  ..ToDate =
      json['ToDate'] == null ? null : DateTime.parse(json['ToDate'] as String)
  ..Designation = json['Designation'] as String?
  ..Department = json['Department'] as String?
  ..ActualLeaves = (json['ActualLeaves'] as num?)?.toDouble()
  ..LeaveType = json['LeaveType'] as String?
  ..LeaveTypeName = json['LeaveTypeName'] as String?
  ..ApprovedBy = json['ApprovedBy'] as String?
  ..ApprovedByName = json['ApprovedByName'] as String?
  ..LeavePeriodId = json['LeavePeriodId'] as String?
  ..LeavePeriod = json['LeavePeriod'] as String?
  ..Comments = json['Comments'] as String?
  ..EmployeeId = json['EmployeeId'] as String?
  ..StatusName = json['StatusName'] as String?
  ..StatusId = json['StatusId'] as String?
  ..CreatedDate = json['CreatedDate'] as String?
  ..UpdatedDate = json['UpdatedDate'] as String?
  ..Order = json['Order'] as int?
  ..FromdateString = json['FromdateString'] as String?
  ..TodateString = json['TodateString'] as String?
  ..LeaveApprovedBy = json['LeaveApprovedBy'] as String?
  ..IsAuthorized = json['IsAuthorized'] as bool?
  ..WorkFlowId = json['WorkFlowId'] as String?
  ..isLeaveStatusChange = json['isLeaveStatusChange'] as String?
  ..LeaveStatus = json['LeaveStatus'] as String?
  ..IsApprovedByParent = json['IsApprovedByParent'] as String?
  ..History =
      (json['History'] as List<dynamic>?)?.map((e) => e as int?).toList()
  ..ReportingManagerId = json['ReportingManagerId'] as String?
  ..NoofHoliDays = (json['NoofHoliDays'] as num?)?.toDouble()
  ..NoofOffDays = (json['NoofOffDays'] as num?)?.toDouble()
  ..IsSandwichLeave = json['IsSandwichLeave'] as bool?
  ..LookupItemId = json['LookupItemId'] as String?
  ..UserId = json['UserId'] as String?
  ..IsCancelLeave = json['IsCancelLeave'] as bool?
  ..ApprovalStatus = json['ApprovalStatus'] as int?
  ..ApprovalStatusHistory = json['ApprovalStatusHistory'] as String?
  ..ApprovedByHistory = json['ApprovedByHistory'] as String?;

Map<String, dynamic> _$LeavesListToJson(LeavesList instance) =>
    <String, dynamic>{
      'RowCount': instance.RowCount,
      'BranchId': instance.BranchId,
      'Id': instance.Id,
      'FullName': instance.FullName,
      'FirstName': instance.FirstName,
      'LastName': instance.LastName,
      'FromDate': instance.FromDate?.toIso8601String(),
      'ToDate': instance.ToDate?.toIso8601String(),
      'Designation': instance.Designation,
      'Department': instance.Department,
      'ActualLeaves': instance.ActualLeaves,
      'LeaveType': instance.LeaveType,
      'LeaveTypeName': instance.LeaveTypeName,
      'ApprovedBy': instance.ApprovedBy,
      'ApprovedByName': instance.ApprovedByName,
      'LeavePeriodId': instance.LeavePeriodId,
      'LeavePeriod': instance.LeavePeriod,
      'Comments': instance.Comments,
      'EmployeeId': instance.EmployeeId,
      'StatusName': instance.StatusName,
      'StatusId': instance.StatusId,
      'CreatedDate': instance.CreatedDate,
      'UpdatedDate': instance.UpdatedDate,
      'Order': instance.Order,
      'FromdateString': instance.FromdateString,
      'TodateString': instance.TodateString,
      'LeaveApprovedBy': instance.LeaveApprovedBy,
      'IsAuthorized': instance.IsAuthorized,
      'WorkFlowId': instance.WorkFlowId,
      'isLeaveStatusChange': instance.isLeaveStatusChange,
      'LeaveStatus': instance.LeaveStatus,
      'IsApprovedByParent': instance.IsApprovedByParent,
      'History': instance.History,
      'ReportingManagerId': instance.ReportingManagerId,
      'NoofHoliDays': instance.NoofHoliDays,
      'NoofOffDays': instance.NoofOffDays,
      'IsSandwichLeave': instance.IsSandwichLeave,
      'LookupItemId': instance.LookupItemId,
      'UserId': instance.UserId,
      'IsCancelLeave': instance.IsCancelLeave,
      'ApprovalStatus': instance.ApprovalStatus,
      'ApprovalStatusHistory': instance.ApprovalStatusHistory,
      'ApprovedByHistory': instance.ApprovedByHistory,
    };

Leaves _$LeavesFromJson(Map<String, dynamic> json) => Leaves()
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
  ..FromDate = json['FromDate'] == null
      ? null
      : DateTime.parse(json['FromDate'] as String)
  ..ToDate =
      json['ToDate'] == null ? null : DateTime.parse(json['ToDate'] as String)
  ..ActualLeaves = (json['ActualLeaves'] as num?)?.toDouble()
  ..LeaveType = json['LeaveType'] as String?
  ..ApprovedBy = json['ApprovedBy'] as String?
  ..Comments = json['Comments'] as String?
  ..StatusId = json['StatusId'] as String?
  ..EmployeeId = json['EmployeeId'] as String?
  ..LeavePeriodId = json['LeavePeriodId'] as String?
  ..NoofOffDays = (json['NoofOffDays'] as num?)?.toDouble()
  ..NoofHoliDays = (json['NoofHoliDays'] as num?)?.toDouble()
  ..IsSandwichLeave = json['IsSandwichLeave'] as bool?
  ..TenantId = json['TenantId'] as String?;

Map<String, dynamic> _$LeavesToJson(Leaves instance) => <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'FromDate': instance.FromDate?.toIso8601String(),
      'ToDate': instance.ToDate?.toIso8601String(),
      'ActualLeaves': instance.ActualLeaves,
      'LeaveType': instance.LeaveType,
      'ApprovedBy': instance.ApprovedBy,
      'Comments': instance.Comments,
      'StatusId': instance.StatusId,
      'EmployeeId': instance.EmployeeId,
      'LeavePeriodId': instance.LeavePeriodId,
      'NoofOffDays': instance.NoofOffDays,
      'NoofHoliDays': instance.NoofHoliDays,
      'IsSandwichLeave': instance.IsSandwichLeave,
      'TenantId': instance.TenantId,
    };

StatusRoleRights _$StatusRoleRightsFromJson(Map<String, dynamic> json) =>
    StatusRoleRights()
      ..Status = json['Status'] as String?
      ..ProcessForId = json['ProcessForId'] as int?
      ..ProductLineId = json['ProductLineId'] as String?
      ..RightCode = json['RightCode'] as String?
      ..StatusRightId = json['StatusRightId'] as String?
      ..RoleRightsId = json['RoleRightsId'] as String?
      ..RoleId = json['RoleId'] as String?
      ..StatusName = json['StatusName'] as String?;

Map<String, dynamic> _$StatusRoleRightsToJson(StatusRoleRights instance) =>
    <String, dynamic>{
      'Status': instance.Status,
      'ProcessForId': instance.ProcessForId,
      'ProductLineId': instance.ProductLineId,
      'RightCode': instance.RightCode,
      'StatusRightId': instance.StatusRightId,
      'RoleRightsId': instance.RoleRightsId,
      'RoleId': instance.RoleId,
      'StatusName': instance.StatusName,
    };

PaymentRequest _$PaymentRequestFromJson(Map<String, dynamic> json) =>
    PaymentRequest()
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
      ..PaymentRequestPrifix = json['PaymentRequestPrifix'] as String?
      ..PaymentRequestNo = json['PaymentRequestNo'] as int?
      ..RequestedAmount = (json['RequestedAmount'] as num?)?.toDouble()
      ..RequestedPercentage = (json['RequestedPercentage'] as num?)?.toDouble()
      ..ApprovedAmount = (json['ApprovedAmount'] as num?)?.toDouble()
      ..ApprovedPercentage = (json['ApprovedPercentage'] as num?)?.toDouble()
      ..RequestType = json['RequestType'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..ApprovedBy = json['ApprovedBy'] as String?
      ..ApprovedDate = json['ApprovedDate'] == null
          ? null
          : DateTime.parse(json['ApprovedDate'] as String)
      ..Description = json['Description'] as String?
      ..StatusId = json['StatusId'] as String?
      ..BranchId = json['BranchId'] as String?
      ..OrderType = json['OrderType'] as String?
      ..PartyAccountId = json['PartyAccountId'] as String?;

Map<String, dynamic> _$PaymentRequestToJson(PaymentRequest instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'PaymentRequestPrifix': instance.PaymentRequestPrifix,
      'PaymentRequestNo': instance.PaymentRequestNo,
      'RequestedAmount': instance.RequestedAmount,
      'RequestedPercentage': instance.RequestedPercentage,
      'ApprovedAmount': instance.ApprovedAmount,
      'ApprovedPercentage': instance.ApprovedPercentage,
      'RequestType': instance.RequestType,
      'ReferenceId': instance.ReferenceId,
      'ApprovedBy': instance.ApprovedBy,
      'ApprovedDate': instance.ApprovedDate?.toIso8601String(),
      'Description': instance.Description,
      'StatusId': instance.StatusId,
      'BranchId': instance.BranchId,
      'OrderType': instance.OrderType,
      'PartyAccountId': instance.PartyAccountId,
    };

Expense _$ExpenseFromJson(Map<String, dynamic> json) => Expense()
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
  ..ExpenseName = json['ExpenseName'] as String?
  ..Description = json['Description'] as String?
  ..ExpenseDate = json['ExpenseDate'] == null
      ? null
      : DateTime.parse(json['ExpenseDate'] as String)
  ..AccountsHead = json['AccountsHead'] as String?
  ..Amount = (json['Amount'] as num?)?.toDouble()
  ..Km = (json['Km'] as num?)?.toDouble()
  ..RatePerKm = (json['RatePerKm'] as num?)?.toDouble()
  ..Status = json['Status'] as bool?
  ..ApprovedBy = json['ApprovedBy'] as String?
  ..ApprovedAmount = (json['ApprovedAmount'] as num?)?.toDouble()
  ..ApprovedDate = json['ApprovedDate'] == null
      ? null
      : DateTime.parse(json['ApprovedDate'] as String)
  ..ApprovedComment = json['ApprovedComment'] as String?
  ..BillDate = json['BillDate'] == null
      ? null
      : DateTime.parse(json['BillDate'] as String)
  ..FileName = json['FileName'] as String?
  ..OriginalFileName = json['OriginalFileName'] as String?
  ..BranchId = json['BranchId'] as String?
  ..BusinessId = json['BusinessId'] as String?
  ..PaymentTypeID = json['PaymentTypeID'] as String?
  ..Quantity = (json['Quantity'] as num?)?.toDouble()
  ..Reference = json['Reference'] as String?
  ..ExpenseLookupId = json['ExpenseLookupId'] as String?
  ..ExpenseCategoryId = json['ExpenseCategoryId'] as String?
  ..ParentCategoryId = json['ParentCategoryId'] as String?
  ..IsSubmitted = json['IsSubmitted'] as bool?
  ..strExpenseDate = json['strExpenseDate'] as String?
  ..AccountHeadName = json['AccountHeadName'] as String?
  ..EDate = json['EDate'] as String?
  ..BDate = json['BDate'] as String?
  ..OrderId = json['OrderId'] as String?
  ..Balance = (json['Balance'] as num?)?.toDouble()
  ..TripId = json['TripId'] as String?
  ..ExpenseAccountId = json['ExpenseAccountId'] as String?
  ..PaymentAccountId = json['PaymentAccountId'] as String?
  ..PaymentEntryId = json['PaymentEntryId'] as String?
  ..SettledAmount = (json['SettledAmount'] as num?)?.toDouble()
  ..PaymentStatus = json['PaymentStatus'] as bool?
  ..EmployeeId = json['EmployeeId'] as String?
  ..AllowSave = json['AllowSave'] as bool?
  ..ExpensePrefix = json['ExpensePrefix'] as String?
  ..ExpenseNo = json['ExpenseNo'] as int?;

Map<String, dynamic> _$ExpenseToJson(Expense instance) => <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'ExpenseName': instance.ExpenseName,
      'Description': instance.Description,
      'ExpenseDate': instance.ExpenseDate?.toIso8601String(),
      'AccountsHead': instance.AccountsHead,
      'Amount': instance.Amount,
      'Km': instance.Km,
      'RatePerKm': instance.RatePerKm,
      'Status': instance.Status,
      'ApprovedBy': instance.ApprovedBy,
      'ApprovedAmount': instance.ApprovedAmount,
      'ApprovedDate': instance.ApprovedDate?.toIso8601String(),
      'ApprovedComment': instance.ApprovedComment,
      'BillDate': instance.BillDate?.toIso8601String(),
      'FileName': instance.FileName,
      'OriginalFileName': instance.OriginalFileName,
      'BranchId': instance.BranchId,
      'BusinessId': instance.BusinessId,
      'PaymentTypeID': instance.PaymentTypeID,
      'Quantity': instance.Quantity,
      'Reference': instance.Reference,
      'ExpenseLookupId': instance.ExpenseLookupId,
      'ExpenseCategoryId': instance.ExpenseCategoryId,
      'ParentCategoryId': instance.ParentCategoryId,
      'IsSubmitted': instance.IsSubmitted,
      'strExpenseDate': instance.strExpenseDate,
      'AccountHeadName': instance.AccountHeadName,
      'EDate': instance.EDate,
      'BDate': instance.BDate,
      'OrderId': instance.OrderId,
      'Balance': instance.Balance,
      'TripId': instance.TripId,
      'ExpenseAccountId': instance.ExpenseAccountId,
      'PaymentAccountId': instance.PaymentAccountId,
      'PaymentEntryId': instance.PaymentEntryId,
      'SettledAmount': instance.SettledAmount,
      'PaymentStatus': instance.PaymentStatus,
      'EmployeeId': instance.EmployeeId,
      'AllowSave': instance.AllowSave,
      'ExpensePrefix': instance.ExpensePrefix,
      'ExpenseNo': instance.ExpenseNo,
    };

HistoryDetails _$HistoryDetailsFromJson(Map<String, dynamic> json) =>
    HistoryDetails()
      ..Name = json['Name'] as String?
      ..StatusName = json['StatusName'] as String?
      ..UpdatedDate = json['UpdatedDate'] as String?
      ..Comments = json['Comments'] as String?
      ..ApprovalStatus = json['ApprovalStatus'] as bool?
      ..ApprovalValue = json['ApprovalValue'] as String?
      ..PaidStatusName = json['PaidStatusName'] as String?
      ..IsSendBack = json['IsSendBack'] as bool?
      ..FieldName = json['FieldName'] as String?
      ..ExpenseIsSubmited = json['ExpenseIsSubmited'] as String?;

Map<String, dynamic> _$HistoryDetailsToJson(HistoryDetails instance) =>
    <String, dynamic>{
      'Name': instance.Name,
      'StatusName': instance.StatusName,
      'UpdatedDate': instance.UpdatedDate,
      'Comments': instance.Comments,
      'ApprovalStatus': instance.ApprovalStatus,
      'ApprovalValue': instance.ApprovalValue,
      'PaidStatusName': instance.PaidStatusName,
      'IsSendBack': instance.IsSendBack,
      'FieldName': instance.FieldName,
      'ExpenseIsSubmited': instance.ExpenseIsSubmited,
    };

LeavesCount _$LeavesCountFromJson(Map<String, dynamic> json) => LeavesCount()
  ..NDaysRequest = (json['NDaysRequest'] as num?)?.toDouble()
  ..NOffDays = (json['NOffDays'] as num?)?.toDouble()
  ..NOfHolidays = (json['NOfHolidays'] as num?)?.toDouble()
  ..ActualDayRequest = (json['ActualDayRequest'] as num?)?.toDouble()
  ..dataAviabilityFlag = json['dataAviabilityFlag'] as bool?
  ..BalanceFlag = json['BalanceFlag'] as bool?
  ..IsSandwichLeaveApply = json['IsSandwichLeaveApply'] as bool?
  ..EmpGender = json['EmpGender'] as String?
  ..LeaveTypeName = json['LeaveTypeName'] as String?
  ..LeavesBalance = (json['LeavesBalance'] as List<dynamic>?)
      ?.map((e) => LeavesBalanceVM.fromJson(e as Map<String, dynamic>))
      .toList()
  ..AvailableBalance = (json['AvailableBalance'] as num?)?.toDouble();

Map<String, dynamic> _$LeavesCountToJson(LeavesCount instance) =>
    <String, dynamic>{
      'NDaysRequest': instance.NDaysRequest,
      'NOffDays': instance.NOffDays,
      'NOfHolidays': instance.NOfHolidays,
      'ActualDayRequest': instance.ActualDayRequest,
      'dataAviabilityFlag': instance.dataAviabilityFlag,
      'BalanceFlag': instance.BalanceFlag,
      'IsSandwichLeaveApply': instance.IsSandwichLeaveApply,
      'EmpGender': instance.EmpGender,
      'LeaveTypeName': instance.LeaveTypeName,
      'LeavesBalance': instance.LeavesBalance,
      'AvailableBalance': instance.AvailableBalance,
    };

GMR _$GMRFromJson(Map<String, dynamic> json) => GMR()
  ..Gender = json['Gender'] as String?
  ..MaritalStatus = json['MaritalStatus'] as String?
  ..Roles = json['Roles'] as String?;

Map<String, dynamic> _$GMRToJson(GMR instance) => <String, dynamic>{
      'Gender': instance.Gender,
      'MaritalStatus': instance.MaritalStatus,
      'Roles': instance.Roles,
    };

PurchaseRequisitionList _$PurchaseRequisitionListFromJson(
        Map<String, dynamic> json) =>
    PurchaseRequisitionList()
      ..RowCount = json['RowCount'] as int?
      ..AssignTo = json['AssignTo'] as String?
      ..VendorId = json['VendorId'] as String?
      ..PurchaseRequisitionNo = json['PurchaseRequisitionNo'] as int?
      ..PurchaseRequisitionPrefix = json['PurchaseRequisitionPrefix'] as String?
      ..PurchaseRequisitionPrefixNo =
          json['PurchaseRequisitionPrefixNo'] as String?
      ..BranchId = json['BranchId'] as String?
      ..EmailId = json['EmailId'] as String?
      ..VendorName = json['VendorName'] as String?
      ..RequestedDate = json['RequestedDate'] == null
          ? null
          : DateTime.parse(json['RequestedDate'] as String)
      ..Type = json['Type'] as String?
      ..Id = json['Id'] as String?
      ..Status = json['Status'] as String?
      ..StatusName = json['StatusName'] as String?
      ..FullAddress = json['FullAddress'] as String?
      ..ColorCode = json['ColorCode'] as String?
      ..CreatedBy = json['CreatedBy'] as String?
      ..ApprovedBy = json['ApprovedBy'] as String?
      ..AssignToName = json['AssignToName'] as String?
      ..OrderPrefix = json['OrderPrefix'] as String?
      ..Note = json['Note'] as String?
      ..PrPOCreated = json['PrPOCreated'] as int?
      ..RequiredOn = json['RequiredOn'] == null
          ? null
          : DateTime.parse(json['RequiredOn'] as String)
      ..OrderId = json['OrderId'] as String?
      ..OrderType = json['OrderType'] as String?
      ..CustomerName = json['CustomerName'] as String?
      ..ConvertOrderType = json['ConvertOrderType'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..CategoryId = json['CategoryId'] as String?
      ..ProjectBillingAddress = json['ProjectBillingAddress'] as String?
      ..ProjectShippingAddress = json['ProjectShippingAddress'] as String?
      ..CustomerEmailId = json['CustomerEmailId'] as String?
      ..CustomerContactNo = json['CustomerContactNo'] as String?
      ..OrderNumber = json['OrderNumber'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..IsPrRFQCreated = json['IsPrRFQCreated'] as bool?
      ..ShippingContactNo = json['ShippingContactNo'] as String?
      ..ShippingConsigneeName = json['ShippingConsigneeName'] as String?
      ..ProjectId = json['ProjectId'] as String?
      ..EntityLocationId = json['EntityLocationId'] as String?
      ..IsProjectExists = json['IsProjectExists'] as bool?
      ..IsApprovalExists = json['IsApprovalExists'] as bool?
      ..SubCategoryId = json['SubCategoryId'] as String?;

Map<String, dynamic> _$PurchaseRequisitionListToJson(
        PurchaseRequisitionList instance) =>
    <String, dynamic>{
      'RowCount': instance.RowCount,
      'AssignTo': instance.AssignTo,
      'VendorId': instance.VendorId,
      'PurchaseRequisitionNo': instance.PurchaseRequisitionNo,
      'PurchaseRequisitionPrefix': instance.PurchaseRequisitionPrefix,
      'PurchaseRequisitionPrefixNo': instance.PurchaseRequisitionPrefixNo,
      'BranchId': instance.BranchId,
      'EmailId': instance.EmailId,
      'VendorName': instance.VendorName,
      'RequestedDate': instance.RequestedDate?.toIso8601String(),
      'Type': instance.Type,
      'Id': instance.Id,
      'Status': instance.Status,
      'StatusName': instance.StatusName,
      'FullAddress': instance.FullAddress,
      'ColorCode': instance.ColorCode,
      'CreatedBy': instance.CreatedBy,
      'ApprovedBy': instance.ApprovedBy,
      'AssignToName': instance.AssignToName,
      'OrderPrefix': instance.OrderPrefix,
      'Note': instance.Note,
      'PrPOCreated': instance.PrPOCreated,
      'RequiredOn': instance.RequiredOn?.toIso8601String(),
      'OrderId': instance.OrderId,
      'OrderType': instance.OrderType,
      'CustomerName': instance.CustomerName,
      'ConvertOrderType': instance.ConvertOrderType,
      'ProductLineId': instance.ProductLineId,
      'CategoryId': instance.CategoryId,
      'ProjectBillingAddress': instance.ProjectBillingAddress,
      'ProjectShippingAddress': instance.ProjectShippingAddress,
      'CustomerEmailId': instance.CustomerEmailId,
      'CustomerContactNo': instance.CustomerContactNo,
      'OrderNumber': instance.OrderNumber,
      'ReferenceId': instance.ReferenceId,
      'IsPrRFQCreated': instance.IsPrRFQCreated,
      'ShippingContactNo': instance.ShippingContactNo,
      'ShippingConsigneeName': instance.ShippingConsigneeName,
      'ProjectId': instance.ProjectId,
      'EntityLocationId': instance.EntityLocationId,
      'IsProjectExists': instance.IsProjectExists,
      'IsApprovalExists': instance.IsApprovalExists,
      'SubCategoryId': instance.SubCategoryId,
    };

RequestedProductList _$RequestedProductListFromJson(
        Map<String, dynamic> json) =>
    RequestedProductList()
      ..ManufacturingOrderId = json['ManufacturingOrderId'] as String?
      ..ManufacturingProductId = json['ManufacturingProductId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..MaterialRequisitionId = json['MaterialRequisitionId'] as String?
      ..Id = json['Id'] as String?
      ..Rate = (json['Rate'] as num?)?.toDouble()
      ..AssignTo = json['AssignTo'] as String?
      ..UnitConversionId = json['UnitConversionId'] as String?
      ..Quantity = (json['Quantity'] as num?)?.toDouble()
      ..UnitConversionUOM = json['UnitConversionUOM'] as String?
      ..ProductName = json['ProductName'] as String?
      ..MaterialRequisitionPrefixNo =
          json['MaterialRequisitionPrefixNo'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..WarehouseId = json['WarehouseId'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..ProductCategory = json['ProductCategory'] as String?
      ..ProductCategoryId = json['ProductCategoryId'] as String?
      ..Status = json['Status'] as String?
      ..ProductId = json['ProductId'] as String?
      ..ApprovedMOQuantity = (json['ApprovedMOQuantity'] as num?)?.toDouble()
      ..ApprovedPRQuantity = (json['ApprovedPRQuantity'] as num?)?.toDouble()
      ..ApprovedQuantity = (json['ApprovedQuantity'] as num?)?.toDouble()
      ..RequiredQty = (json['RequiredQty'] as num?)?.toDouble()
      ..DispatchedQty = (json['DispatchedQty'] as num?)?.toDouble()
      ..IsForTrackInventory = json['IsForTrackInventory'] as bool?
      ..IsForProduction = json['IsForProduction'] as bool?
      ..UnitConversionQty = (json['UnitConversionQty'] as num?)?.toDouble()
      ..BookedQty = (json['BookedQty'] as num?)?.toDouble()
      ..TotalOrderBookStock = (json['TotalOrderBookStock'] as num?)?.toDouble()
      ..IsShowMake = json['IsShowMake'] as bool?
      ..AvailableQty = (json['AvailableQty'] as num?)?.toDouble()
      ..UnitOfMeasurement = json['UnitOfMeasurement'] as String?
      ..Specification = json['Specification'] as String?
      ..VendorId = json['VendorId'] as String?
      ..EntityName = json['EntityName'] as String?
      ..AssignToName = json['AssignToName'] as String?
      ..Remarks = json['Remarks'] as String?
      ..PRExist = json['PRExist'] as bool?
      ..TotalAvailableQuantity =
          (json['TotalAvailableQuantity'] as num?)?.toDouble()
      ..TotalPurchaseQuantity =
          (json['TotalPurchaseQuantity'] as num?)?.toDouble()
      ..WarehouseLocationId = json['WarehouseLocationId'] as String?
      ..BiReferenceId = json['BiReferenceId'] as String?
      ..PRQty = (json['PRQty'] as num?)?.toDouble()
      ..MoQuantity = (json['MoQuantity'] as num?)?.toDouble()
      ..RFQQty = (json['RFQQty'] as num?)?.toDouble()
      ..POQty = (json['POQty'] as num?)?.toDouble()
      ..CopyQuantity = (json['CopyQuantity'] as num?)?.toDouble()
      ..CopyApprovedPRQuantity =
          (json['CopyApprovedPRQuantity'] as num?)?.toDouble()
      ..CopyApprovedMOQuantity =
          (json['CopyApprovedMOQuantity'] as num?)?.toDouble()
      ..UOMDecimalPoint = json['UOMDecimalPoint'] as int?
      ..ProductUOMId = json['ProductUOMId'] as String?
      ..ConvertedUOM = json['ConvertedUOM'] as String?
      ..ItemDescription = json['ItemDescription'] as String?
      ..ContactName = json['ContactName'] as String?
      ..TaxPercentage = json['TaxPercentage'] as String?
      ..RequiredOn = json['RequiredOn'] == null
          ? null
          : DateTime.parse(json['RequiredOn'] as String)
      ..OrderNo = json['OrderNo'] as String?
      ..TotalPRPurchaseQuantity =
          (json['TotalPRPurchaseQuantity'] as num?)?.toDouble()
      ..TotalPRAvailableQuantity =
          (json['TotalPRAvailableQuantity'] as num?)?.toDouble()
      ..DocCount = json['DocCount'] as int?
      ..ContactNo = json['ContactNo'] as String?
      ..ProjectQty = (json['ProjectQty'] as num?)?.toDouble()
      ..CategoryId = json['CategoryId'] as String?
      ..SubCategoryId = json['SubCategoryId'] as String?
      ..EntityLocationId = json['EntityLocationId'] as String?;

Map<String, dynamic> _$RequestedProductListToJson(
        RequestedProductList instance) =>
    <String, dynamic>{
      'ManufacturingOrderId': instance.ManufacturingOrderId,
      'ManufacturingProductId': instance.ManufacturingProductId,
      'ProductVariantId': instance.ProductVariantId,
      'MaterialRequisitionId': instance.MaterialRequisitionId,
      'Id': instance.Id,
      'Rate': instance.Rate,
      'AssignTo': instance.AssignTo,
      'UnitConversionId': instance.UnitConversionId,
      'Quantity': instance.Quantity,
      'UnitConversionUOM': instance.UnitConversionUOM,
      'ProductName': instance.ProductName,
      'MaterialRequisitionPrefixNo': instance.MaterialRequisitionPrefixNo,
      'ReferenceId': instance.ReferenceId,
      'WarehouseId': instance.WarehouseId,
      'ProductLineId': instance.ProductLineId,
      'ProductCategory': instance.ProductCategory,
      'ProductCategoryId': instance.ProductCategoryId,
      'Status': instance.Status,
      'ProductId': instance.ProductId,
      'ApprovedMOQuantity': instance.ApprovedMOQuantity,
      'ApprovedPRQuantity': instance.ApprovedPRQuantity,
      'ApprovedQuantity': instance.ApprovedQuantity,
      'RequiredQty': instance.RequiredQty,
      'DispatchedQty': instance.DispatchedQty,
      'IsForTrackInventory': instance.IsForTrackInventory,
      'IsForProduction': instance.IsForProduction,
      'UnitConversionQty': instance.UnitConversionQty,
      'BookedQty': instance.BookedQty,
      'TotalOrderBookStock': instance.TotalOrderBookStock,
      'IsShowMake': instance.IsShowMake,
      'AvailableQty': instance.AvailableQty,
      'UnitOfMeasurement': instance.UnitOfMeasurement,
      'Specification': instance.Specification,
      'VendorId': instance.VendorId,
      'EntityName': instance.EntityName,
      'AssignToName': instance.AssignToName,
      'Remarks': instance.Remarks,
      'PRExist': instance.PRExist,
      'TotalAvailableQuantity': instance.TotalAvailableQuantity,
      'TotalPurchaseQuantity': instance.TotalPurchaseQuantity,
      'WarehouseLocationId': instance.WarehouseLocationId,
      'BiReferenceId': instance.BiReferenceId,
      'PRQty': instance.PRQty,
      'MoQuantity': instance.MoQuantity,
      'RFQQty': instance.RFQQty,
      'POQty': instance.POQty,
      'CopyQuantity': instance.CopyQuantity,
      'CopyApprovedPRQuantity': instance.CopyApprovedPRQuantity,
      'CopyApprovedMOQuantity': instance.CopyApprovedMOQuantity,
      'UOMDecimalPoint': instance.UOMDecimalPoint,
      'ProductUOMId': instance.ProductUOMId,
      'ConvertedUOM': instance.ConvertedUOM,
      'ItemDescription': instance.ItemDescription,
      'ContactName': instance.ContactName,
      'TaxPercentage': instance.TaxPercentage,
      'RequiredOn': instance.RequiredOn?.toIso8601String(),
      'OrderNo': instance.OrderNo,
      'TotalPRPurchaseQuantity': instance.TotalPRPurchaseQuantity,
      'TotalPRAvailableQuantity': instance.TotalPRAvailableQuantity,
      'DocCount': instance.DocCount,
      'ContactNo': instance.ContactNo,
      'ProjectQty': instance.ProjectQty,
      'CategoryId': instance.CategoryId,
      'SubCategoryId': instance.SubCategoryId,
      'EntityLocationId': instance.EntityLocationId,
    };

MakeData _$MakeDataFromJson(Map<String, dynamic> json) => MakeData()
  ..ManufacturingOrderId = json['ManufacturingOrderId'] as String?
  ..ManufacturingProductId = json['ManufacturingProductId'] as String?
  ..ManufacturingProductVariantId =
      json['ManufacturingProductVariantId'] as String?
  ..ProductAttributeVariantId = json['ProductAttributeVariantId'] as String?
  ..Specification = json['Specification'] as String?
  ..ProductId = json['ProductId'] as String?
  ..MakeId = json['MakeId'] as String?
  ..MakeName = json['MakeName'] as String?
  ..VariantName = json['VariantName'] as String?
  ..DefaultMake = json['DefaultMake'] as int?
  ..CurrentStock = (json['CurrentStock'] as num?)?.toDouble()
  ..AvailableQty = (json['AvailableQty'] as num?)?.toDouble()
  ..TotalOrderBookStock = (json['TotalOrderBookStock'] as num?)?.toDouble()
  ..BookedQty = (json['BookedQty'] as num?)?.toDouble()
  ..UnitOfMeasurement = json['UnitOfMeasurement'] as String?
  ..Qty = (json['Qty'] as num?)?.toDouble()
  ..IsShowMake = json['IsShowMake'] as bool?;

Map<String, dynamic> _$MakeDataToJson(MakeData instance) => <String, dynamic>{
      'ManufacturingOrderId': instance.ManufacturingOrderId,
      'ManufacturingProductId': instance.ManufacturingProductId,
      'ManufacturingProductVariantId': instance.ManufacturingProductVariantId,
      'ProductAttributeVariantId': instance.ProductAttributeVariantId,
      'Specification': instance.Specification,
      'ProductId': instance.ProductId,
      'MakeId': instance.MakeId,
      'MakeName': instance.MakeName,
      'VariantName': instance.VariantName,
      'DefaultMake': instance.DefaultMake,
      'CurrentStock': instance.CurrentStock,
      'AvailableQty': instance.AvailableQty,
      'TotalOrderBookStock': instance.TotalOrderBookStock,
      'BookedQty': instance.BookedQty,
      'UnitOfMeasurement': instance.UnitOfMeasurement,
      'Qty': instance.Qty,
      'IsShowMake': instance.IsShowMake,
    };

PurchaseRequested _$PurchaseRequestedFromJson(Map<String, dynamic> json) =>
    PurchaseRequested()
      ..RequestedProduct = (json['RequestedProduct'] as List<dynamic>?)
          ?.map((e) => RequestedProductList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..PurchaseRequisition = json['PurchaseRequisition'] == null
          ? null
          : PurchaseRequisitionList.fromJson(
              json['PurchaseRequisition'] as Map<String, dynamic>);

Map<String, dynamic> _$PurchaseRequestedToJson(PurchaseRequested instance) =>
    <String, dynamic>{
      'RequestedProduct': instance.RequestedProduct,
      'PurchaseRequisition': instance.PurchaseRequisition,
    };

GroupList _$GroupListFromJson(Map<String, dynamic> json) => GroupList()
  ..DataGroupId = json['DataGroupId'] as int?
  ..GroupName = json['GroupName'] as String?;

Map<String, dynamic> _$GroupListToJson(GroupList instance) => <String, dynamic>{
      'DataGroupId': instance.DataGroupId,
      'GroupName': instance.GroupName,
    };

ReportList _$ReportListFromJson(Map<String, dynamic> json) => ReportList()
  ..RowCount = json['RowCount'] as int?
  ..DataReportId = json['DataReportId'] as int?
  ..ReportUrl = json['ReportUrl'] as String?
  ..ReportName = json['ReportName'] as String?
  ..Description = json['Description'] as String?
  ..IsFavourite = json['IsFavourite'] as bool?;

Map<String, dynamic> _$ReportListToJson(ReportList instance) =>
    <String, dynamic>{
      'RowCount': instance.RowCount,
      'DataReportId': instance.DataReportId,
      'ReportUrl': instance.ReportUrl,
      'ReportName': instance.ReportName,
      'Description': instance.Description,
      'IsFavourite': instance.IsFavourite,
    };

ReportGroupSearch _$ReportGroupSearchFromJson(Map<String, dynamic> json) =>
    ReportGroupSearch()
      ..draw = json['draw'] as String
      ..length = json['length'] as int
      ..start = json['start'] as int
      ..Search = json['Search'] as String?
      ..PlId = json['PlId'] as String?
      ..IsFavourite = json['IsFavourite'] as bool?
      ..ReportName = json['ReportName'] as String?
      ..DataReportGroupId = json['DataReportGroupId'] as int?
      ..TenantId = json['TenantId'] as String?;

Map<String, dynamic> _$ReportGroupSearchToJson(ReportGroupSearch instance) =>
    <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'IsFavourite': instance.IsFavourite,
      'ReportName': instance.ReportName,
      'DataReportGroupId': instance.DataReportGroupId,
      'TenantId': instance.TenantId,
    };

ManufacturingOrderViewModel _$ManufacturingOrderViewModelFromJson(
        Map<String, dynamic> json) =>
    ManufacturingOrderViewModel()
      ..RowCount = json['RowCount'] as int?
      ..Id = json['Id'] as String?
      ..ManufacturingOrderNumber = json['ManufacturingOrderNumber'] as String?
      ..CustomerOrderNo = json['CustomerOrderNo'] as String?
      ..Quantity = (json['Quantity'] as num?)?.toDouble()
      ..ProductName = json['ProductName'] as String?
      ..Status = json['Status'] as String?
      ..ColorCode = json['ColorCode'] as String?
      ..ProductionStatus = json['ProductionStatus'] as String?
      ..Total = json['Total'] as String?
      ..TotalQuantity = json['TotalQuantity'] as int?
      ..produced = json['produced'] as int?
      ..InProgress = json['InProgress'] as int?
      ..PendingQty = json['PendingQty'] as int?
      ..TotalInProgress = json['TotalInProgress'] as int?
      ..TotalPendingQuantity = json['TotalPendingQuantity'] as int?
      ..UnitConversionId = json['UnitConversionId'] as String?
      ..CONumber = json['CONumber'] as String?
      ..ProducedQty = (json['ProducedQty'] as num?)?.toDouble()
      ..InProgressQty = (json['InProgressQty'] as num?)?.toDouble()
      ..CreatedDate = json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String)
      ..CreatedByName = json['CreatedByName'] as String?
      ..ScheduledDate = json['ScheduledDate'] == null
          ? null
          : DateTime.parse(json['ScheduledDate'] as String)
      ..EndDate = json['EndDate'] == null
          ? null
          : DateTime.parse(json['EndDate'] as String)
      ..ProductionStartDate = json['ProductionStartDate'] == null
          ? null
          : DateTime.parse(json['ProductionStartDate'] as String)
      ..ProductionEndDate = json['ProductionEndDate'] == null
          ? null
          : DateTime.parse(json['ProductionEndDate'] as String)
      ..MOUOM = json['MOUOM'] as String?
      ..StartBarcode = json['StartBarcode'] as String?
      ..EndBarcode = json['EndBarcode'] as String?
      ..IsForTrackSerialNo = json['IsForTrackSerialNo'] as bool?
      ..IsFollowingAssemblyLine = json['IsFollowingAssemblyLine'] as bool?
      ..IsProductionStarted = json['IsProductionStarted'] as bool?
      ..IsLooseMaterial = json['IsLooseMaterial'] as bool?
      ..RGQuantity = (json['RGQuantity'] as num?)?.toDouble()
      ..NotesCount = json['NotesCount'] as int?
      ..AdditionalFieldAns = json['AdditionalFieldAns'] as String?;

Map<String, dynamic> _$ManufacturingOrderViewModelToJson(
        ManufacturingOrderViewModel instance) =>
    <String, dynamic>{
      'RowCount': instance.RowCount,
      'Id': instance.Id,
      'ManufacturingOrderNumber': instance.ManufacturingOrderNumber,
      'CustomerOrderNo': instance.CustomerOrderNo,
      'Quantity': instance.Quantity,
      'ProductName': instance.ProductName,
      'Status': instance.Status,
      'ColorCode': instance.ColorCode,
      'ProductionStatus': instance.ProductionStatus,
      'Total': instance.Total,
      'TotalQuantity': instance.TotalQuantity,
      'produced': instance.produced,
      'InProgress': instance.InProgress,
      'PendingQty': instance.PendingQty,
      'TotalInProgress': instance.TotalInProgress,
      'TotalPendingQuantity': instance.TotalPendingQuantity,
      'UnitConversionId': instance.UnitConversionId,
      'CONumber': instance.CONumber,
      'ProducedQty': instance.ProducedQty,
      'InProgressQty': instance.InProgressQty,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'CreatedByName': instance.CreatedByName,
      'ScheduledDate': instance.ScheduledDate?.toIso8601String(),
      'EndDate': instance.EndDate?.toIso8601String(),
      'ProductionStartDate': instance.ProductionStartDate?.toIso8601String(),
      'ProductionEndDate': instance.ProductionEndDate?.toIso8601String(),
      'MOUOM': instance.MOUOM,
      'StartBarcode': instance.StartBarcode,
      'EndBarcode': instance.EndBarcode,
      'IsForTrackSerialNo': instance.IsForTrackSerialNo,
      'IsFollowingAssemblyLine': instance.IsFollowingAssemblyLine,
      'IsProductionStarted': instance.IsProductionStarted,
      'IsLooseMaterial': instance.IsLooseMaterial,
      'RGQuantity': instance.RGQuantity,
      'NotesCount': instance.NotesCount,
      'AdditionalFieldAns': instance.AdditionalFieldAns,
    };

ManufacturingOrderSearch _$ManufacturingOrderSearchFromJson(
        Map<String, dynamic> json) =>
    ManufacturingOrderSearch()
      ..draw = json['draw'] as String
      ..length = json['length'] as int
      ..start = json['start'] as int
      ..Search = json['Search'] as String?
      ..PlId = json['PlId'] as String?
      ..BranchId = json['BranchId'] as String?
      ..OrderNo = json['OrderNo'] as String?
      ..ProcessStatus = json['ProcessStatus'] as String?
      ..AdditionalField = (json['AdditionalField'] as List<dynamic>?)
          ?.map((e) =>
              ViewAdditinalFieldDetails.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$ManufacturingOrderSearchToJson(
        ManufacturingOrderSearch instance) =>
    <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'BranchId': instance.BranchId,
      'OrderNo': instance.OrderNo,
      'ProcessStatus': instance.ProcessStatus,
      'AdditionalField':
          instance.AdditionalField?.map((e) => e.toJson()).toList(),
    };

ManufacturingDataGetAll _$ManufacturingDataGetAllFromJson(
        Map<String, dynamic> json) =>
    ManufacturingDataGetAll()
      ..ManufacturingOrderData = json['ManufacturingOrderData'] == null
          ? null
          : ManufacturingOrderDataVM.fromJson(
              json['ManufacturingOrderData'] as Map<String, dynamic>)
      ..lstRequestProduct = (json['lstRequestProduct'] as List<dynamic>?)
          ?.map((e) => ManufacturingReuestProductData.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..AdditionalFields = (json['AdditionalFields'] as List<dynamic>?)
          ?.map((e) =>
              AdditionalFieldAnswerList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ProductionRecord = (json['ProductionRecord'] as List<dynamic>?)
          ?.map((e) => WorkCenterInfo.fromJson(e as Map<String, dynamic>))
          .toList()
      ..BarcodeList = (json['BarcodeList'] as List<dynamic>?)
          ?.map((e) =>
              ManufacturingBarcodeList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..MRTransactionList = (json['MRTransactionList'] as List<dynamic>?)
          ?.map((e) => MRTransactionListVM.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ManufacturingProductUOM =
          (json['ManufacturingProductUOM'] as List<dynamic>?)
              ?.map((e) => ApplicableUom.fromJson(e as Map<String, dynamic>))
              .toList()
      ..BarcodeFormat = json['BarcodeFormat'] == null
          ? null
          : ManufacturingBarcodeFormat.fromJson(
              json['BarcodeFormat'] as Map<String, dynamic>)
      ..ProductionGrades = (json['ProductionGrades'] as List<dynamic>?)
          ?.map((e) => IDValuePair.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ReWorkCentersList = (json['ReWorkCentersList'] as List<dynamic>?)
          ?.map((e) => IDValuePair.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$ManufacturingDataGetAllToJson(
        ManufacturingDataGetAll instance) =>
    <String, dynamic>{
      'ManufacturingOrderData': instance.ManufacturingOrderData,
      'lstRequestProduct': instance.lstRequestProduct,
      'AdditionalFields': instance.AdditionalFields,
      'ProductionRecord': instance.ProductionRecord,
      'BarcodeList': instance.BarcodeList,
      'MRTransactionList': instance.MRTransactionList,
      'ManufacturingProductUOM': instance.ManufacturingProductUOM,
      'BarcodeFormat': instance.BarcodeFormat,
      'ProductionGrades': instance.ProductionGrades,
      'ReWorkCentersList': instance.ReWorkCentersList,
    };

ManufacturingOrderDataVM _$ManufacturingOrderDataVMFromJson(
        Map<String, dynamic> json) =>
    ManufacturingOrderDataVM()
      ..Id = json['Id'] as String?
      ..ProductId = json['ProductId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..BOMId = json['BOMId'] as String?
      ..BranchId = json['BranchId'] as String?
      ..OrderId = json['OrderId'] as String?
      ..ManufacturingOrderPrefix = json['ManufacturingOrderPrefix'] as String?
      ..ManufacturingOrderNo = json['ManufacturingOrderNo'] as int?
      ..ManufacturingOrderNumber = json['ManufacturingOrderNumber'] as String?
      ..Warehouse = json['Warehouse'] as String?
      ..WarehouseLocationId = json['WarehouseLocationId'] as String?
      ..CustomerOrderNo = json['CustomerOrderNo'] as String?
      ..Quantity = (json['Quantity'] as num?)?.toDouble()
      ..IsAutoTransfer = json['IsAutoTransfer'] as bool?
      ..ProductName = json['ProductName'] as String?
      ..Status = json['Status'] as String?
      ..ScheduledDateString = json['ScheduledDateString'] == null
          ? null
          : DateTime.parse(json['ScheduledDateString'] as String)
      ..RawMaterialLocation = json['RawMaterialLocation'] as String?
      ..FinishedMaterialLocation = json['FinishedMaterialLocation'] as String?
      ..RoutingId = json['RoutingId'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..ColorCode = json['ColorCode'] as String?
      ..ManufacturingOrderStatus = json['ManufacturingOrderStatus'] as String?
      ..UnitConversionId = json['UnitConversionId'] as String?
      ..RoutingName = json['RoutingName'] as String?
      ..IsProductionStarted = json['IsProductionStarted'] as bool?
      ..IsParallelize = json['IsParallelize'] as bool?
      ..ParallelCount = json['ParallelCount'] as int?
      ..EndDate = json['EndDate'] == null
          ? null
          : DateTime.parse(json['EndDate'] as String)
      ..ProductionStartDate = json['ProductionStartDate'] == null
          ? null
          : DateTime.parse(json['ProductionStartDate'] as String)
      ..RequestedQty = json['RequestedQty'] as int?
      ..BookedQuantity = (json['BookedQuantity'] as num?)?.toDouble()
      ..IsSerialNoAssigned = json['IsSerialNoAssigned'] as bool?
      ..ProductionEndDate = json['ProductionEndDate'] == null
          ? null
          : DateTime.parse(json['ProductionEndDate'] as String)
      ..BarcodePrintId = json['BarcodePrintId'] as String?
      ..IsForTrackSerialNo = json['IsForTrackSerialNo'] as bool?
      ..ProducedQty = (json['ProducedQty'] as num?)?.toDouble()
      ..InProgressQty = (json['InProgressQty'] as num?)?.toDouble()
      ..IsFollowingAssemblyLine = json['IsFollowingAssemblyLine'] as bool?
      ..ScheduledDate = json['ScheduledDate'] as String?
      ..MoUomId = json['MoUomId'] as String?
      ..MOUOM = json['MOUOM'] as String?
      ..TotalScrapQuantity = (json['TotalScrapQuantity'] as num?)?.toDouble()
      ..ScrapWarehouseLocationId = json['ScrapWarehouseLocationId'] as String?
      ..QCFormId = json['QCFormId'] as String?
      ..WorkCenterId = json['WorkCenterId'] as String?
      ..GradeProduction = json['GradeProduction'] as bool?
      ..MoSerialNoQty = json['MoSerialNoQty'] as int?
      ..JobSequence = json['JobSequence'] as bool?
      ..FgSendForApproval = json['FgSendForApproval'] as bool?
      ..IsLooseMaterial = json['IsLooseMaterial'] as bool?
      ..MOSerialNoLabel = json['MOSerialNoLabel'] as String?
      ..BarcodeSeriesId = json['BarcodeSeriesId'] as String?
      ..IsAutoPalletizing = json['IsAutoPalletizing'] as bool?
      ..PalletSeriesId = json['PalletSeriesId'] as String?
      ..PalletCapacity = (json['PalletCapacity'] as num?)?.toDouble()
      ..TotalRGQuantity = (json['TotalRGQuantity'] as num?)?.toDouble()
      ..ItemDescription = json['ItemDescription'] as String?;

Map<String, dynamic> _$ManufacturingOrderDataVMToJson(
        ManufacturingOrderDataVM instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'ProductId': instance.ProductId,
      'ProductVariantId': instance.ProductVariantId,
      'BOMId': instance.BOMId,
      'BranchId': instance.BranchId,
      'OrderId': instance.OrderId,
      'ManufacturingOrderPrefix': instance.ManufacturingOrderPrefix,
      'ManufacturingOrderNo': instance.ManufacturingOrderNo,
      'ManufacturingOrderNumber': instance.ManufacturingOrderNumber,
      'Warehouse': instance.Warehouse,
      'WarehouseLocationId': instance.WarehouseLocationId,
      'CustomerOrderNo': instance.CustomerOrderNo,
      'Quantity': instance.Quantity,
      'IsAutoTransfer': instance.IsAutoTransfer,
      'ProductName': instance.ProductName,
      'Status': instance.Status,
      'ScheduledDateString': instance.ScheduledDateString?.toIso8601String(),
      'RawMaterialLocation': instance.RawMaterialLocation,
      'FinishedMaterialLocation': instance.FinishedMaterialLocation,
      'RoutingId': instance.RoutingId,
      'ProductLineId': instance.ProductLineId,
      'ColorCode': instance.ColorCode,
      'ManufacturingOrderStatus': instance.ManufacturingOrderStatus,
      'UnitConversionId': instance.UnitConversionId,
      'RoutingName': instance.RoutingName,
      'IsProductionStarted': instance.IsProductionStarted,
      'IsParallelize': instance.IsParallelize,
      'ParallelCount': instance.ParallelCount,
      'EndDate': instance.EndDate?.toIso8601String(),
      'ProductionStartDate': instance.ProductionStartDate?.toIso8601String(),
      'RequestedQty': instance.RequestedQty,
      'BookedQuantity': instance.BookedQuantity,
      'IsSerialNoAssigned': instance.IsSerialNoAssigned,
      'ProductionEndDate': instance.ProductionEndDate?.toIso8601String(),
      'BarcodePrintId': instance.BarcodePrintId,
      'IsForTrackSerialNo': instance.IsForTrackSerialNo,
      'ProducedQty': instance.ProducedQty,
      'InProgressQty': instance.InProgressQty,
      'IsFollowingAssemblyLine': instance.IsFollowingAssemblyLine,
      'ScheduledDate': instance.ScheduledDate,
      'MoUomId': instance.MoUomId,
      'MOUOM': instance.MOUOM,
      'TotalScrapQuantity': instance.TotalScrapQuantity,
      'ScrapWarehouseLocationId': instance.ScrapWarehouseLocationId,
      'QCFormId': instance.QCFormId,
      'WorkCenterId': instance.WorkCenterId,
      'GradeProduction': instance.GradeProduction,
      'MoSerialNoQty': instance.MoSerialNoQty,
      'JobSequence': instance.JobSequence,
      'FgSendForApproval': instance.FgSendForApproval,
      'IsLooseMaterial': instance.IsLooseMaterial,
      'MOSerialNoLabel': instance.MOSerialNoLabel,
      'BarcodeSeriesId': instance.BarcodeSeriesId,
      'IsAutoPalletizing': instance.IsAutoPalletizing,
      'PalletSeriesId': instance.PalletSeriesId,
      'PalletCapacity': instance.PalletCapacity,
      'TotalRGQuantity': instance.TotalRGQuantity,
      'ItemDescription': instance.ItemDescription,
    };

ManufacturingReuestProductData _$ManufacturingReuestProductDataFromJson(
        Map<String, dynamic> json) =>
    ManufacturingReuestProductData()
      ..Id = json['Id'] as String?
      ..GroupVariantProductId = json['GroupVariantProductId'] as String?
      ..RequiredQuantity = (json['RequiredQuantity'] as num?)?.toDouble()
      ..PendingQuantity = (json['PendingQuantity'] as num?)?.toDouble()
      ..RequestedQuantity = (json['RequestedQuantity'] as num?)?.toDouble()
      ..ReceiveQuantity = (json['ReceiveQuantity'] as num?)?.toDouble()
      ..ReturnQuantity = (json['ReturnQuantity'] as num?)?.toDouble()
      ..ScrapQuantity = (json['ScrapQuantity'] as num?)?.toDouble()
      ..ConsumedQuantity = (json['ConsumedQuantity'] as num?)?.toDouble()
      ..AvailableQuantity = (json['AvailableQuantity'] as num?)?.toDouble()
      ..BookedQuantity = (json['BookedQuantity'] as num?)?.toDouble()
      ..ProductName = json['ProductName'] as String?
      ..UnitOfMeasurementstring = json['UnitOfMeasurementstring'] as String?
      ..UnitConversionUOM = json['UnitConversionUOM'] as String?
      ..UnitConversionId = json['UnitConversionId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..Quantity = (json['Quantity'] as num?)?.toDouble()
      ..RequestedQty = (json['RequestedQty'] as num?)?.toDouble()
      ..Approved = json['Approved'] as bool?
      ..ApprovedQty = (json['ApprovedQty'] as num?)?.toDouble()
      ..IsForProduction = json['IsForProduction'] as bool?
      ..ProductId = json['ProductId'] as String?
      ..PerProductRequiredQty =
          (json['PerProductRequiredQty'] as num?)?.toDouble()
      ..UnitConversionQty = (json['UnitConversionQty'] as num?)?.toDouble()
      ..ManufacturingOrderId = json['ManufacturingOrderId'] as String?
      ..MakeId = json['MakeId'] as String?
      ..IsShowMake = json['IsShowMake'] as bool?
      ..Specification = json['Specification'] as String?
      ..ReturnWCQuantity = (json['ReturnWCQuantity'] as num?)?.toDouble()
      ..UOMDecimalPoint = json['UOMDecimalPoint'] as int?;

Map<String, dynamic> _$ManufacturingReuestProductDataToJson(
        ManufacturingReuestProductData instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'GroupVariantProductId': instance.GroupVariantProductId,
      'RequiredQuantity': instance.RequiredQuantity,
      'PendingQuantity': instance.PendingQuantity,
      'RequestedQuantity': instance.RequestedQuantity,
      'ReceiveQuantity': instance.ReceiveQuantity,
      'ReturnQuantity': instance.ReturnQuantity,
      'ScrapQuantity': instance.ScrapQuantity,
      'ConsumedQuantity': instance.ConsumedQuantity,
      'AvailableQuantity': instance.AvailableQuantity,
      'BookedQuantity': instance.BookedQuantity,
      'ProductName': instance.ProductName,
      'UnitOfMeasurementstring': instance.UnitOfMeasurementstring,
      'UnitConversionUOM': instance.UnitConversionUOM,
      'UnitConversionId': instance.UnitConversionId,
      'ProductVariantId': instance.ProductVariantId,
      'Quantity': instance.Quantity,
      'RequestedQty': instance.RequestedQty,
      'Approved': instance.Approved,
      'ApprovedQty': instance.ApprovedQty,
      'IsForProduction': instance.IsForProduction,
      'ProductId': instance.ProductId,
      'PerProductRequiredQty': instance.PerProductRequiredQty,
      'UnitConversionQty': instance.UnitConversionQty,
      'ManufacturingOrderId': instance.ManufacturingOrderId,
      'MakeId': instance.MakeId,
      'IsShowMake': instance.IsShowMake,
      'Specification': instance.Specification,
      'ReturnWCQuantity': instance.ReturnWCQuantity,
      'UOMDecimalPoint': instance.UOMDecimalPoint,
    };

WorkCenterInfo _$WorkCenterInfoFromJson(Map<String, dynamic> json) =>
    WorkCenterInfo()
      ..Id = json['Id'] as String?
      ..Name = json['Name'] as String?
      ..TodaysQuantity = (json['TodaysQuantity'] as num?)?.toDouble()
      ..YesterdayQuantity = (json['YesterdayQuantity'] as num?)?.toDouble()
      ..CompletedQty = (json['CompletedQty'] as num?)?.toDouble()
      ..QCForm = json['QCForm'] as String?
      ..Description = json['Description'] as String?
      ..QCFormId = json['QCFormId'] as String?
      ..CheckListFormId = json['CheckListFormId'] as String?
      ..TemplateId = json['TemplateId'] as String?
      ..Pass = (json['Pass'] as num?)?.toDouble()
      ..Fail = (json['Fail'] as num?)?.toDouble()
      ..ManufacturingAssignees = json['ManufacturingAssignees'] as String?
      ..RoutingNo = json['RoutingNo'] as int?
      ..RoutingId = json['RoutingId'] as String?
      ..SequenceNo = json['SequenceNo'] as int?
      ..ProducedQty = (json['ProducedQty'] as num?)?.toDouble()
      ..InProgressQty = (json['InProgressQty'] as num?)?.toDouble()
      ..IsForTrackSerialNo = json['IsForTrackSerialNo'] as bool?
      ..ApprovedCompletedQty =
          (json['ApprovedCompletedQty'] as num?)?.toDouble()
      ..AllowOverdueProduction = json['AllowOverdueProduction'] as bool?
      ..EnclosureQCFormId = json['EnclosureQCFormId'] as String?
      ..AutoComplete = json['AutoComplete'] as bool?
      ..ProductionType = json['ProductionType'] as String?
      ..GradeProduction = json['GradeProduction'] as bool?
      ..IsReWorkCenter = json['IsReWorkCenter'] as bool?
      ..IsJobWork = json['IsJobWork'] as bool?
      ..JobSequence = json['JobSequence'] as bool?
      ..FgSendForApproval = json['FgSendForApproval'] as bool?
      ..NextWorkCenterId = json['NextWorkCenterId'] as String?
      ..MaxSequenceNo = json['MaxSequenceNo'] as int?
      ..IsLooseMaterial = json['IsLooseMaterial'] as bool?
      ..IsReWorkRouting = json['IsReWorkRouting'] as bool?
      ..IsRoutingAutoPalletizing = json['IsRoutingAutoPalletizing'] as bool?
      ..IsDefaultBarcodeFiling = json['IsDefaultBarcodeFiling'] as bool?
      ..TotalRGQuantity = (json['TotalRGQuantity'] as num?)?.toDouble();

Map<String, dynamic> _$WorkCenterInfoToJson(WorkCenterInfo instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'Name': instance.Name,
      'TodaysQuantity': instance.TodaysQuantity,
      'YesterdayQuantity': instance.YesterdayQuantity,
      'CompletedQty': instance.CompletedQty,
      'QCForm': instance.QCForm,
      'Description': instance.Description,
      'QCFormId': instance.QCFormId,
      'CheckListFormId': instance.CheckListFormId,
      'TemplateId': instance.TemplateId,
      'Pass': instance.Pass,
      'Fail': instance.Fail,
      'ManufacturingAssignees': instance.ManufacturingAssignees,
      'RoutingNo': instance.RoutingNo,
      'RoutingId': instance.RoutingId,
      'SequenceNo': instance.SequenceNo,
      'ProducedQty': instance.ProducedQty,
      'InProgressQty': instance.InProgressQty,
      'IsForTrackSerialNo': instance.IsForTrackSerialNo,
      'ApprovedCompletedQty': instance.ApprovedCompletedQty,
      'AllowOverdueProduction': instance.AllowOverdueProduction,
      'EnclosureQCFormId': instance.EnclosureQCFormId,
      'AutoComplete': instance.AutoComplete,
      'ProductionType': instance.ProductionType,
      'GradeProduction': instance.GradeProduction,
      'IsReWorkCenter': instance.IsReWorkCenter,
      'IsJobWork': instance.IsJobWork,
      'JobSequence': instance.JobSequence,
      'FgSendForApproval': instance.FgSendForApproval,
      'NextWorkCenterId': instance.NextWorkCenterId,
      'MaxSequenceNo': instance.MaxSequenceNo,
      'IsLooseMaterial': instance.IsLooseMaterial,
      'IsReWorkRouting': instance.IsReWorkRouting,
      'IsRoutingAutoPalletizing': instance.IsRoutingAutoPalletizing,
      'IsDefaultBarcodeFiling': instance.IsDefaultBarcodeFiling,
      'TotalRGQuantity': instance.TotalRGQuantity,
    };

ManufacturingBarcodeList _$ManufacturingBarcodeListFromJson(
        Map<String, dynamic> json) =>
    ManufacturingBarcodeList()
      ..Id = json['Id'] as String?
      ..Barcode = json['Barcode'] as String?;

Map<String, dynamic> _$ManufacturingBarcodeListToJson(
        ManufacturingBarcodeList instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'Barcode': instance.Barcode,
    };

ManufacturingBarcodeFormat _$ManufacturingBarcodeFormatFromJson(
        Map<String, dynamic> json) =>
    ManufacturingBarcodeFormat()
      ..Format = json['Format'] as String?
      ..Start = json['Start'] as int?
      ..End = json['End'] as int?;

Map<String, dynamic> _$ManufacturingBarcodeFormatToJson(
        ManufacturingBarcodeFormat instance) =>
    <String, dynamic>{
      'Format': instance.Format,
      'Start': instance.Start,
      'End': instance.End,
    };

MakeManufacturingData _$MakeManufacturingDataFromJson(
        Map<String, dynamic> json) =>
    MakeManufacturingData()
      ..Specification = json['Specification'] as String?
      ..TotalAdjustment = (json['TotalAdjustment'] as num?)?.toDouble()
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..ProductId = json['ProductId'] as String?
      ..VariantName = json['VariantName'] as String?
      ..ManufacturingProductId = json['ManufacturingProductId'] as String?
      ..ManufacturingMakeProductId =
          json['ManufacturingMakeProductId'] as String?
      ..RequestedQuantity = (json['RequestedQuantity'] as num?)?.toDouble()
      ..ApprovedQty = (json['ApprovedQty'] as num?)?.toDouble()
      ..ReturnQuantity = (json['ReturnQuantity'] as num?)?.toDouble()
      ..ConsumedQuantity = (json['ConsumedQuantity'] as num?)?.toDouble()
      ..ScrapQuantity = (json['ScrapQuantity'] as num?)?.toDouble()
      ..AvailableQuantity = (json['AvailableQuantity'] as num?)?.toDouble()
      ..ReceiveQuantity = (json['ReceiveQuantity'] as num?)?.toDouble();

Map<String, dynamic> _$MakeManufacturingDataToJson(
        MakeManufacturingData instance) =>
    <String, dynamic>{
      'Specification': instance.Specification,
      'TotalAdjustment': instance.TotalAdjustment,
      'ProductVariantId': instance.ProductVariantId,
      'ProductId': instance.ProductId,
      'VariantName': instance.VariantName,
      'ManufacturingProductId': instance.ManufacturingProductId,
      'ManufacturingMakeProductId': instance.ManufacturingMakeProductId,
      'RequestedQuantity': instance.RequestedQuantity,
      'ApprovedQty': instance.ApprovedQty,
      'ReturnQuantity': instance.ReturnQuantity,
      'ConsumedQuantity': instance.ConsumedQuantity,
      'ScrapQuantity': instance.ScrapQuantity,
      'AvailableQuantity': instance.AvailableQuantity,
      'ReceiveQuantity': instance.ReceiveQuantity,
    };

MODRP _$MODRPFromJson(Map<String, dynamic> json) => MODRP()
  ..RoutingData = (json['RoutingData'] as List<dynamic>?)
      ?.map((e) => RoutingDRPViewModel.fromJson(e as Map<String, dynamic>))
      .toList()
  ..NextBarcodeSequence = (json['NextBarcodeSequence'] as List<dynamic>?)
      ?.map((e) => IDValuePair.fromJson(e as Map<String, dynamic>))
      .toList()
  ..PalletizeSequence = (json['PalletizeSequence'] as List<dynamic>?)
      ?.map((e) => IDValuePair.fromJson(e as Map<String, dynamic>))
      .toList();

Map<String, dynamic> _$MODRPToJson(MODRP instance) => <String, dynamic>{
      'RoutingData': instance.RoutingData,
      'NextBarcodeSequence': instance.NextBarcodeSequence,
      'PalletizeSequence': instance.PalletizeSequence,
    };

RoutingDRPViewModel _$RoutingDRPViewModelFromJson(Map<String, dynamic> json) =>
    RoutingDRPViewModel()
      ..ID = json['ID'] as String?
      ..Name = json['Name'] as String?
      ..IsRoutingAutoPalletizing = json['IsRoutingAutoPalletizing'] as bool?
      ..AllowOverdueProduction = json['AllowOverdueProduction'] as bool?;

Map<String, dynamic> _$RoutingDRPViewModelToJson(
        RoutingDRPViewModel instance) =>
    <String, dynamic>{
      'ID': instance.ID,
      'Name': instance.Name,
      'IsRoutingAutoPalletizing': instance.IsRoutingAutoPalletizing,
      'AllowOverdueProduction': instance.AllowOverdueProduction,
    };

PRTransactionList _$PRTransactionListFromJson(Map<String, dynamic> json) =>
    PRTransactionList()
      ..Id = json['Id'] as String?
      ..PRPrefixNo = json['PRPrefixNo'] as String?
      ..StatusName = json['StatusName'] as String?
      ..ColorCode = json['ColorCode'] as String?
      ..RequestedBy = json['RequestedBy'] as String?
      ..RequestedDate = json['RequestedDate'] as String?
      ..ApprovedBy = json['ApprovedBy'] as String?;

Map<String, dynamic> _$PRTransactionListToJson(PRTransactionList instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'PRPrefixNo': instance.PRPrefixNo,
      'StatusName': instance.StatusName,
      'ColorCode': instance.ColorCode,
      'RequestedBy': instance.RequestedBy,
      'RequestedDate': instance.RequestedDate,
      'ApprovedBy': instance.ApprovedBy,
    };

ProductSerialListViewModal _$ProductSerialListViewModalFromJson(
        Map<String, dynamic> json) =>
    ProductSerialListViewModal()
      ..ProductInventoryList = (json['ProductInventoryList'] as List<dynamic>?)
          ?.map(
              (e) => ProductInventoryListVM.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ProductBatchNoList = (json['ProductBatchNoList'] as List<dynamic>?)
          ?.map((e) => ProductBatchNoListVM.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$ProductSerialListViewModalToJson(
        ProductSerialListViewModal instance) =>
    <String, dynamic>{
      'ProductInventoryList': instance.ProductInventoryList,
      'ProductBatchNoList': instance.ProductBatchNoList,
    };

ProductInventoryListVM _$ProductInventoryListVMFromJson(
        Map<String, dynamic> json) =>
    ProductInventoryListVM()
      ..Id = json['Id'] as String?
      ..ProductId = json['ProductId'] as String?
      ..ProductCategoryId = json['ProductCategoryId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..variantno = json['variantno'] as int?
      ..ProductCode = json['ProductCode'] as String?
      ..ProductName = json['ProductName'] as String?
      ..InventoryId = json['InventoryId'] as String?
      ..ProductSerialNo = json['ProductSerialNo'] as String?
      ..ProductCategory = json['ProductCategory'] as String?
      ..BatchNo = json['BatchNo'] as String?
      ..Pallet = json['Pallet'] as String?
      ..ExpiryDate = json['ExpiryDate'] == null
          ? null
          : DateTime.parse(json['ExpiryDate'] as String)
      ..Adjustment = json['Adjustment'] as int?
      ..ProductSerialCount = json['ProductSerialCount'] as int?
      ..ExpiryDateString = json['ExpiryDateString'] as String?
      ..isForTrackInventory = json['isForTrackInventory'] as bool?
      ..PalletCount = json['PalletCount'] as int?
      ..PendingProductSerial = json['PendingProductSerial'] as int?
      ..InventoryAdjustment = json['InventoryAdjustment'] as int?
      ..Quantity = (json['Quantity'] as num?)?.toDouble()
      ..Order = json['Order'] as int?
      ..IsKitProduct = json['IsKitProduct'] as bool?
      ..GroupVariantId = json['GroupVariantId'] as String?
      ..ProductSerialCheck = json['ProductSerialCheck'] as bool?
      ..MOTransferStock = json['MOTransferStock'] as int?
      ..IsDocumentExist = json['IsDocumentExist'] as bool?
      ..Status = json['Status'] as String?
      ..AssestAssigned = json['AssestAssigned'] as bool?
      ..ProductBatchNoId = json['ProductBatchNoId'] as String?;

Map<String, dynamic> _$ProductInventoryListVMToJson(
        ProductInventoryListVM instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'ProductId': instance.ProductId,
      'ProductCategoryId': instance.ProductCategoryId,
      'ProductVariantId': instance.ProductVariantId,
      'variantno': instance.variantno,
      'ProductCode': instance.ProductCode,
      'ProductName': instance.ProductName,
      'InventoryId': instance.InventoryId,
      'ProductSerialNo': instance.ProductSerialNo,
      'ProductCategory': instance.ProductCategory,
      'BatchNo': instance.BatchNo,
      'Pallet': instance.Pallet,
      'ExpiryDate': instance.ExpiryDate?.toIso8601String(),
      'Adjustment': instance.Adjustment,
      'ProductSerialCount': instance.ProductSerialCount,
      'ExpiryDateString': instance.ExpiryDateString,
      'isForTrackInventory': instance.isForTrackInventory,
      'PalletCount': instance.PalletCount,
      'PendingProductSerial': instance.PendingProductSerial,
      'InventoryAdjustment': instance.InventoryAdjustment,
      'Quantity': instance.Quantity,
      'Order': instance.Order,
      'IsKitProduct': instance.IsKitProduct,
      'GroupVariantId': instance.GroupVariantId,
      'ProductSerialCheck': instance.ProductSerialCheck,
      'MOTransferStock': instance.MOTransferStock,
      'IsDocumentExist': instance.IsDocumentExist,
      'Status': instance.Status,
      'AssestAssigned': instance.AssestAssigned,
      'ProductBatchNoId': instance.ProductBatchNoId,
    };

ProductBatchNoListVM _$ProductBatchNoListVMFromJson(
        Map<String, dynamic> json) =>
    ProductBatchNoListVM()
      ..ProductName = json['ProductName'] as String?
      ..ProductCategory = json['ProductCategory'] as String?;

Map<String, dynamic> _$ProductBatchNoListVMToJson(
        ProductBatchNoListVM instance) =>
    <String, dynamic>{
      'ProductName': instance.ProductName,
      'ProductCategory': instance.ProductCategory,
    };

ProductSerial _$ProductSerialFromJson(Map<String, dynamic> json) =>
    ProductSerial()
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
      ..ProductSerialNo = json['ProductSerialNo'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..BatchNo = json['BatchNo'] as String?
      ..ExpiryDate = json['ExpiryDate'] == null
          ? null
          : DateTime.parse(json['ExpiryDate'] as String)
      ..InventoryId = json['InventoryId'] as String?
      ..Pallet = json['Pallet'] as String?
      ..Order = json['Order'] as int?
      ..ParentVariantId = json['ParentVariantId'] as String?
      ..IsReplaced = json['IsReplaced'] as bool?
      ..ProductBatchNoId = json['ProductBatchNoId'] as String?
      ..QcInwardId = json['QcInwardId'] as String?
      ..ProductSerialCheck = json['ProductSerialCheck'] as bool?
      ..Status = json['Status'] as String?
      ..AddProductBatchNo = json['AddProductBatchNo'] as bool?
      ..InventoryAdjustmentId = json['InventoryAdjustmentId'] as String?;

Map<String, dynamic> _$ProductSerialToJson(ProductSerial instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'ProductSerialNo': instance.ProductSerialNo,
      'ProductVariantId': instance.ProductVariantId,
      'BatchNo': instance.BatchNo,
      'ExpiryDate': instance.ExpiryDate?.toIso8601String(),
      'InventoryId': instance.InventoryId,
      'Pallet': instance.Pallet,
      'Order': instance.Order,
      'ParentVariantId': instance.ParentVariantId,
      'IsReplaced': instance.IsReplaced,
      'ProductBatchNoId': instance.ProductBatchNoId,
      'QcInwardId': instance.QcInwardId,
      'ProductSerialCheck': instance.ProductSerialCheck,
      'Status': instance.Status,
      'AddProductBatchNo': instance.AddProductBatchNo,
      'InventoryAdjustmentId': instance.InventoryAdjustmentId,
    };

SearchSubProject _$SearchSubProjectFromJson(Map<String, dynamic> json) =>
    SearchSubProject()
      ..draw = json['draw'] as String
      ..length = json['length'] as int
      ..start = json['start'] as int
      ..Search = json['Search'] as String?
      ..PlId = json['PlId'] as String?
      ..OrderId = json['OrderId'] as String?
      ..OrderNumber = json['OrderNumber'] as String?
      ..Name = json['Name'] as String?
      ..ContactNo = json['ContactNo'] as String?
      ..ProjectTitle = json['ProjectTitle'] as String?
      ..SubCategory = json['SubCategory'] as String?;

Map<String, dynamic> _$SearchSubProjectToJson(SearchSubProject instance) =>
    <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'OrderId': instance.OrderId,
      'OrderNumber': instance.OrderNumber,
      'Name': instance.Name,
      'ContactNo': instance.ContactNo,
      'ProjectTitle': instance.ProjectTitle,
      'SubCategory': instance.SubCategory,
    };

SubProjectList _$SubProjectListFromJson(Map<String, dynamic> json) =>
    SubProjectList()
      ..OrderNumber = json['OrderNumber'] as String?
      ..ContactName = json['ContactName'] as String?
      ..ContactNumber = json['ContactNumber'] as String?
      ..BusinessName = json['BusinessName'] as String?
      ..FullAddress = json['FullAddress'] as String?
      ..CreatedByName = json['CreatedByName'] as String?
      ..AdditionalFieldAns = json['AdditionalFieldAns'] as String?
      ..CreatedDate = json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String)
      ..OrderDate = json['OrderDate'] == null
          ? null
          : DateTime.parse(json['OrderDate'] as String)
      ..Id = json['Id'] as String?
      ..IsApprovalPending = json['IsApprovalPending'] as int?
      ..SubCategoryId = json['SubCategoryId'] as String?
      ..CategoryId = json['CategoryId'] as String?
      ..Process = json['Process'] as String?
      ..StatusName = json['StatusName'] as String?
      ..ProjectTitle = json['ProjectTitle'] as String?
      ..ColorCode = json['ColorCode'] as String?
      ..Category = json['Category'] as String?
      ..SubCategory = json['SubCategory'] as String?;

Map<String, dynamic> _$SubProjectListToJson(SubProjectList instance) =>
    <String, dynamic>{
      'OrderNumber': instance.OrderNumber,
      'ContactName': instance.ContactName,
      'ContactNumber': instance.ContactNumber,
      'BusinessName': instance.BusinessName,
      'FullAddress': instance.FullAddress,
      'CreatedByName': instance.CreatedByName,
      'AdditionalFieldAns': instance.AdditionalFieldAns,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'OrderDate': instance.OrderDate?.toIso8601String(),
      'Id': instance.Id,
      'IsApprovalPending': instance.IsApprovalPending,
      'SubCategoryId': instance.SubCategoryId,
      'CategoryId': instance.CategoryId,
      'Process': instance.Process,
      'StatusName': instance.StatusName,
      'ProjectTitle': instance.ProjectTitle,
      'ColorCode': instance.ColorCode,
      'Category': instance.Category,
      'SubCategory': instance.SubCategory,
    };

UserTrackingViewModel _$UserTrackingViewModelFromJson(
        Map<String, dynamic> json) =>
    UserTrackingViewModel()
      ..Id = json['Id'] as String?
      ..UserId = json['UserId'] as String?
      ..Latitude = (json['Latitude'] as num?)?.toDouble()
      ..Longitude = (json['Longitude'] as num?)?.toDouble()
      ..Type = json['Type'] as int?
      ..Date =
          json['Date'] == null ? null : DateTime.parse(json['Date'] as String)
      ..TotalSpendMinutes = (json['TotalSpendMinutes'] as num?)?.toDouble()
      ..UserName = json['UserName'] as String?
      ..Address = json['Address'] as String?
      ..DeviceInfo = json['DeviceInfo'] as String?
      ..EmployeeCode = json['EmployeeCode'] as String?
      ..EmployeeName = json['EmployeeName'] as String?;

Map<String, dynamic> _$UserTrackingViewModelToJson(
        UserTrackingViewModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'UserId': instance.UserId,
      'Latitude': instance.Latitude,
      'Longitude': instance.Longitude,
      'Type': instance.Type,
      'Date': instance.Date?.toIso8601String(),
      'TotalSpendMinutes': instance.TotalSpendMinutes,
      'UserName': instance.UserName,
      'Address': instance.Address,
      'DeviceInfo': instance.DeviceInfo,
      'EmployeeCode': instance.EmployeeCode,
      'EmployeeName': instance.EmployeeName,
    };

AddressComponent _$AddressComponentFromJson(Map<String, dynamic> json) =>
    AddressComponent()
      ..long_name = json['long_name'] as String?
      ..short_name = json['short_name'] as String?
      ..types = json['types'] as List<dynamic>?;

Map<String, dynamic> _$AddressComponentToJson(AddressComponent instance) =>
    <String, dynamic>{
      'long_name': instance.long_name,
      'short_name': instance.short_name,
      'types': instance.types,
    };

EntityDetails _$EntityDetailsFromJson(Map<String, dynamic> json) =>
    EntityDetails()
      ..Id = json['Id'] as String?
      ..EntityName = json['EntityName'] as String?
      ..SearchCompanyName = json['SearchCompanyName'] as String?
      ..EntityCode = json['EntityCode'] as String?
      ..RegistrationNo = json['RegistrationNo'] as String?
      ..ContactName = json['ContactName'] as String?
      ..ContactNo = json['ContactNo'] as String?
      ..AlternateNo = json['AlternateNo'] as String?
      ..TaxNo = json['TaxNo'] as String?
      ..Email = json['Email'] as String?
      ..CompAddress = json['CompAddress'] as String?
      ..FullAddress = json['FullAddress'] as String?
      ..CustomerName = json['CustomerName'] as String?
      ..BankName = json['BankName'] as String?
      ..BranchName = json['BranchName'] as String?
      ..AccountType = json['AccountType'] as String?
      ..AccountNo = json['AccountNo'] as String?
      ..Leads = json['Leads'] as int?
      ..Orders = json['Orders'] as int?
      ..CustomerOrder = json['CustomerOrder'] as int?
      ..LostRevenue = (json['LostRevenue'] as num?)?.toDouble()
      ..Opportunities = json['Opportunities'] as int?
      ..Revenue = (json['Revenue'] as num?)?.toDouble()
      ..DueAmt = (json['DueAmt'] as num?)?.toDouble()
      ..LastOrderDate = json['LastOrderDate'] == null
          ? null
          : DateTime.parse(json['LastOrderDate'] as String)
      ..TotalAmount = (json['TotalAmount'] as num?)?.toDouble()
      ..PendingComplaints = json['PendingComplaints'] as int?
      ..InprogressComplaints = json['InprogressComplaints'] as int?
      ..ResolveComplaints = json['ResolveComplaints'] as int?
      ..MSMENo = json['MSMENo'] as String?;

Map<String, dynamic> _$EntityDetailsToJson(EntityDetails instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'EntityName': instance.EntityName,
      'SearchCompanyName': instance.SearchCompanyName,
      'EntityCode': instance.EntityCode,
      'RegistrationNo': instance.RegistrationNo,
      'ContactName': instance.ContactName,
      'ContactNo': instance.ContactNo,
      'AlternateNo': instance.AlternateNo,
      'TaxNo': instance.TaxNo,
      'Email': instance.Email,
      'CompAddress': instance.CompAddress,
      'FullAddress': instance.FullAddress,
      'CustomerName': instance.CustomerName,
      'BankName': instance.BankName,
      'BranchName': instance.BranchName,
      'AccountType': instance.AccountType,
      'AccountNo': instance.AccountNo,
      'Leads': instance.Leads,
      'Orders': instance.Orders,
      'CustomerOrder': instance.CustomerOrder,
      'LostRevenue': instance.LostRevenue,
      'Opportunities': instance.Opportunities,
      'Revenue': instance.Revenue,
      'DueAmt': instance.DueAmt,
      'LastOrderDate': instance.LastOrderDate?.toIso8601String(),
      'TotalAmount': instance.TotalAmount,
      'PendingComplaints': instance.PendingComplaints,
      'InprogressComplaints': instance.InprogressComplaints,
      'ResolveComplaints': instance.ResolveComplaints,
      'MSMENo': instance.MSMENo,
    };

EntitySearch _$EntitySearchFromJson(Map<String, dynamic> json) => EntitySearch()
  ..draw = json['draw'] as String
  ..length = json['length'] as int
  ..start = json['start'] as int
  ..Search = json['Search'] as String?
  ..PlId = json['PlId'] as String?
  ..EntityId = json['EntityId'] as String?
  ..BusinessNo = json['BusinessNo'] as String?
  ..EntityName = json['EntityName'] as String?
  ..BusinessName = json['BusinessName'] as String?
  ..ContactName = json['ContactName'] as String?
  ..CityId = json['CityId'] as String?
  ..StateId = json['StateId'] as String?
  ..RegistrationNo = json['RegistrationNo'] as String?
  ..EntityCode = json['EntityCode'] as String?
  ..BranchId = json['BranchId'] as String?
  ..EntityType = json['EntityType'] as String?
  ..ContactNo = json['ContactNo'] as String?
  ..ProductCategoryId = json['ProductCategoryId'] as String?
  ..ProductLineId = json['ProductLineId'] as String?
  ..SourceBy = json['SourceBy'] as String?
  ..ISKEYCustomer = json['ISKEYCustomer'] as bool?
  ..ISKEYCustomerString = json['ISKEYCustomerString'] as String?
  ..CustomerCategoryId = json['CustomerCategoryId'] as String?
  ..CustomerSubCategoryId = json['CustomerSubCategoryId'] as String?
  ..ProductId = json['ProductId'] as String?
  ..ProductVariantId = json['ProductVariantId'] as String?
  ..CustomerType = json['CustomerType'] as String?
  ..QuickSearch = json['QuickSearch'] as String?
  ..Role = json['Role'] as String?
  ..SortBy = json['SortBy'] as String?
  ..SortOrder = json['SortOrder'] as String?
  ..IsGST = json['IsGST'] as bool?
  ..IsCustomerRegistration = json['IsCustomerRegistration'] as bool?
  ..TerritoryId = json['TerritoryId'] as String?
  ..SearchByLocation = json['SearchByLocation'] as String?
  ..ApprovalStatus = json['ApprovalStatus'] as int?
  ..AccountManagerId = json['AccountManagerId'] as String?
  ..AdditionalField = (json['AdditionalField'] as List<dynamic>?)
      ?.map(
          (e) => ViewAdditinalFieldDetails.fromJson(e as Map<String, dynamic>))
      .toList()
  ..ZoneId = json['ZoneId'] as String?
  ..VendorType =
      (json['VendorType'] as List<dynamic>?)?.map((e) => e as String).toList()
  ..TaxNo = json['TaxNo'] as String?;

Map<String, dynamic> _$EntitySearchToJson(EntitySearch instance) =>
    <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'EntityId': instance.EntityId,
      'BusinessNo': instance.BusinessNo,
      'EntityName': instance.EntityName,
      'BusinessName': instance.BusinessName,
      'ContactName': instance.ContactName,
      'CityId': instance.CityId,
      'StateId': instance.StateId,
      'RegistrationNo': instance.RegistrationNo,
      'EntityCode': instance.EntityCode,
      'BranchId': instance.BranchId,
      'EntityType': instance.EntityType,
      'ContactNo': instance.ContactNo,
      'ProductCategoryId': instance.ProductCategoryId,
      'ProductLineId': instance.ProductLineId,
      'SourceBy': instance.SourceBy,
      'ISKEYCustomer': instance.ISKEYCustomer,
      'ISKEYCustomerString': instance.ISKEYCustomerString,
      'CustomerCategoryId': instance.CustomerCategoryId,
      'CustomerSubCategoryId': instance.CustomerSubCategoryId,
      'ProductId': instance.ProductId,
      'ProductVariantId': instance.ProductVariantId,
      'CustomerType': instance.CustomerType,
      'QuickSearch': instance.QuickSearch,
      'Role': instance.Role,
      'SortBy': instance.SortBy,
      'SortOrder': instance.SortOrder,
      'IsGST': instance.IsGST,
      'IsCustomerRegistration': instance.IsCustomerRegistration,
      'TerritoryId': instance.TerritoryId,
      'SearchByLocation': instance.SearchByLocation,
      'ApprovalStatus': instance.ApprovalStatus,
      'AccountManagerId': instance.AccountManagerId,
      'AdditionalField': instance.AdditionalField,
      'ZoneId': instance.ZoneId,
      'VendorType': instance.VendorType,
      'TaxNo': instance.TaxNo,
    };

EntityList _$EntityListFromJson(Map<String, dynamic> json) => EntityList()
  ..RowCount = json['RowCount'] as int?
  ..Id = json['Id'] as String?
  ..EntityName = json['EntityName'] as String?
  ..EntityCode = json['EntityCode'] as String?
  ..RegistrationNo = json['RegistrationNo'] as String?
  ..Address1 = json['Address1'] as String?
  ..Address2 = json['Address2'] as String?
  ..Zipcode = json['Zipcode'] as String?
  ..City = json['City'] as String?
  ..CityId = json['CityId'] as String?
  ..CityName = json['CityName'] as String?
  ..StateID = json['StateID'] as String?
  ..State = json['State'] as String?
  ..District = json['District'] as String?
  ..Taluka = json['Taluka'] as String?
  ..SDistrict = json['SDistrict'] as String?
  ..STaluka = json['STaluka'] as String?
  ..Country = json['Country'] as String?
  ..ContactName = json['ContactName'] as String?
  ..ContactNo = json['ContactNo'] as String?
  ..AlternateNo = json['AlternateNo'] as String?
  ..Salutation = json['Salutation'] as int?
  ..TaxNo = json['TaxNo'] as String?
  ..EmailId = json['EmailId'] as String?
  ..CompAddress = json['CompAddress'] as String?
  ..FullAddress = json['FullAddress'] as String?
  ..EntityType = json['EntityType'] as String?
  ..ProductCategories = json['ProductCategories'] as String?
  ..ProductName = json['ProductName'] as String?
  ..ProductCategoryId = json['ProductCategoryId'] as String?
  ..EntityId = json['EntityId'] as String?
  ..ProductCategory = json['ProductCategory'] as String?
  ..ReferenceId = json['ReferenceId'] as String?
  ..IsManufacture = json['IsManufacture'] as bool?
  ..EntityNo = json['EntityNo'] as int?
  ..CustomerName = json['CustomerName'] as String?
  ..Description = json['Description'] as String?
  ..MSME = json['MSME'] as bool?
  ..Rating = json['Rating'] as int?
  ..CompanyName = json['CompanyName'] as String?
  ..DistrictName = json['DistrictName'] as String?
  ..TalukaName = json['TalukaName'] as String?
  ..SourceBy = json['SourceBy'] as String?
  ..SalesCommissionId = json['SalesCommissionId'] as String?
  ..CommissionName = json['CommissionName'] as String?
  ..ProductLineName = json['ProductLineName'] as String?
  ..CustomerSubCategoryName = json['CustomerSubCategoryName'] as String?
  ..CustomerCategoryName = json['CustomerCategoryName'] as String?
  ..EntityPrefixNo = json['EntityPrefixNo'] as String?
  ..UserId = json['UserId'] as String?
  ..InvoiceDue = json['InvoiceDue'] as String?
  ..CreditLimit = (json['CreditLimit'] as num?)?.toDouble()
  ..ShortName = json['ShortName'] as String?
  ..ParentAccountId = json['ParentAccountId'] as String?
  ..ProductLineId = json['ProductLineId'] as String?
  ..CustomerCategoryId = json['CustomerCategoryId'] as String?
  ..CustomerSubCategoryId = json['CustomerSubCategoryId'] as String?
  ..AccountManagerId = json['AccountManagerId'] as String?
  ..AccountManagerName = json['AccountManagerName'] as String?
  ..ProductVariantId = json['ProductVariantId'] as String?
  ..CustomerType = json['CustomerType'] as String?
  ..IsActive = json['IsActive'] as bool?
  ..ISKEYCustomer = json['ISKEYCustomer'] as bool?
  ..CreatedBy = json['CreatedBy'] as String?
  ..CreatedDate = json['CreatedDate'] == null
      ? null
      : DateTime.parse(json['CreatedDate'] as String)
  ..MappedUser = json['MappedUser'] as String?
  ..IsAuthorized = json['IsAuthorized'] as bool?
  ..ApprovalStatus = json['ApprovalStatus'] as bool?
  ..WorkFlowId = json['WorkFlowId'] as String?
  ..StatusName = json['StatusName'] as String?
  ..ParentId = json['ParentId'] as String?
  ..VendorType =
      (json['VendorType'] as List<dynamic>?)?.map((e) => e as String).toList()
  ..VendorTypeName = json['VendorTypeName'] as String?
  ..LocationId = json['LocationId'] as String?
  ..IsCompany = json['IsCompany'] as bool?
  ..DealerCompanyId = json['DealerCompanyId'] as String?
  ..GroupNameId = json['GroupNameId'] as String?
  ..IsJobWork = json['IsJobWork'] as bool?
  ..DeactivateReason = json['DeactivateReason'] as String?
  ..SearchCompanyName = json['SearchCompanyName'] as String?
  ..Name = json['Name'] as String?
  ..Phone1 = json['Phone1'] as String?
  ..Phone2 = json['Phone2'] as String?
  ..Email = json['Email'] as String?
  ..GSTNumber = json['GSTNumber'] as String?
  ..EntityLocationId = json['EntityLocationId'] as String?;

Map<String, dynamic> _$EntityListToJson(EntityList instance) =>
    <String, dynamic>{
      'RowCount': instance.RowCount,
      'Id': instance.Id,
      'EntityName': instance.EntityName,
      'EntityCode': instance.EntityCode,
      'RegistrationNo': instance.RegistrationNo,
      'Address1': instance.Address1,
      'Address2': instance.Address2,
      'Zipcode': instance.Zipcode,
      'City': instance.City,
      'CityId': instance.CityId,
      'CityName': instance.CityName,
      'StateID': instance.StateID,
      'State': instance.State,
      'District': instance.District,
      'Taluka': instance.Taluka,
      'SDistrict': instance.SDistrict,
      'STaluka': instance.STaluka,
      'Country': instance.Country,
      'ContactName': instance.ContactName,
      'ContactNo': instance.ContactNo,
      'AlternateNo': instance.AlternateNo,
      'Salutation': instance.Salutation,
      'TaxNo': instance.TaxNo,
      'EmailId': instance.EmailId,
      'CompAddress': instance.CompAddress,
      'FullAddress': instance.FullAddress,
      'EntityType': instance.EntityType,
      'ProductCategories': instance.ProductCategories,
      'ProductName': instance.ProductName,
      'ProductCategoryId': instance.ProductCategoryId,
      'EntityId': instance.EntityId,
      'ProductCategory': instance.ProductCategory,
      'ReferenceId': instance.ReferenceId,
      'IsManufacture': instance.IsManufacture,
      'EntityNo': instance.EntityNo,
      'CustomerName': instance.CustomerName,
      'Description': instance.Description,
      'MSME': instance.MSME,
      'Rating': instance.Rating,
      'CompanyName': instance.CompanyName,
      'DistrictName': instance.DistrictName,
      'TalukaName': instance.TalukaName,
      'SourceBy': instance.SourceBy,
      'SalesCommissionId': instance.SalesCommissionId,
      'CommissionName': instance.CommissionName,
      'ProductLineName': instance.ProductLineName,
      'CustomerSubCategoryName': instance.CustomerSubCategoryName,
      'CustomerCategoryName': instance.CustomerCategoryName,
      'EntityPrefixNo': instance.EntityPrefixNo,
      'UserId': instance.UserId,
      'InvoiceDue': instance.InvoiceDue,
      'CreditLimit': instance.CreditLimit,
      'ShortName': instance.ShortName,
      'ParentAccountId': instance.ParentAccountId,
      'ProductLineId': instance.ProductLineId,
      'CustomerCategoryId': instance.CustomerCategoryId,
      'CustomerSubCategoryId': instance.CustomerSubCategoryId,
      'AccountManagerId': instance.AccountManagerId,
      'AccountManagerName': instance.AccountManagerName,
      'ProductVariantId': instance.ProductVariantId,
      'CustomerType': instance.CustomerType,
      'IsActive': instance.IsActive,
      'ISKEYCustomer': instance.ISKEYCustomer,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'MappedUser': instance.MappedUser,
      'IsAuthorized': instance.IsAuthorized,
      'ApprovalStatus': instance.ApprovalStatus,
      'WorkFlowId': instance.WorkFlowId,
      'StatusName': instance.StatusName,
      'ParentId': instance.ParentId,
      'VendorType': instance.VendorType,
      'VendorTypeName': instance.VendorTypeName,
      'LocationId': instance.LocationId,
      'IsCompany': instance.IsCompany,
      'DealerCompanyId': instance.DealerCompanyId,
      'GroupNameId': instance.GroupNameId,
      'IsJobWork': instance.IsJobWork,
      'DeactivateReason': instance.DeactivateReason,
      'SearchCompanyName': instance.SearchCompanyName,
      'Name': instance.Name,
      'Phone1': instance.Phone1,
      'Phone2': instance.Phone2,
      'Email': instance.Email,
      'GSTNumber': instance.GSTNumber,
      'EntityLocationId': instance.EntityLocationId,
    };

ProductSerialTrackSearch _$ProductSerialTrackSearchFromJson(
        Map<String, dynamic> json) =>
    ProductSerialTrackSearch()
      ..draw = json['draw'] as String
      ..length = json['length'] as int
      ..start = json['start'] as int
      ..Search = json['Search'] as String?
      ..PlId = json['PlId'] as String?
      ..InventoryDate = json['InventoryDate'] == null
          ? null
          : DateTime.parse(json['InventoryDate'] as String)
      ..SerialNo = json['SerialNo'] as String?
      ..CustomerName = json['CustomerName'] as String?
      ..OrderNo = json['OrderNo'] as String?
      ..ProductName = json['ProductName'] as String?
      ..IsSearch = json['IsSearch'] as bool?
      ..InvoiceNo = json['InvoiceNo'] as String?
      ..CustomerId = json['CustomerId'] as String?;

Map<String, dynamic> _$ProductSerialTrackSearchToJson(
        ProductSerialTrackSearch instance) =>
    <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'InventoryDate': instance.InventoryDate?.toIso8601String(),
      'SerialNo': instance.SerialNo,
      'CustomerName': instance.CustomerName,
      'OrderNo': instance.OrderNo,
      'ProductName': instance.ProductName,
      'IsSearch': instance.IsSearch,
      'InvoiceNo': instance.InvoiceNo,
      'CustomerId': instance.CustomerId,
    };

ProductSerialTrackList _$ProductSerialTrackListFromJson(
        Map<String, dynamic> json) =>
    ProductSerialTrackList()
      ..RowCount = json['RowCount'] as int?
      ..Id = json['Id'] as String?
      ..ProductName = json['ProductName'] as String?
      ..OrderNo = json['OrderNo'] as String?
      ..Qty = json['Qty'] as int?
      ..OrderDate = json['OrderDate'] == null
          ? null
          : DateTime.parse(json['OrderDate'] as String)
      ..CustomerName = json['CustomerName'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..ProductSerialNo = json['ProductSerialNo'] as String?
      ..Status = json['Status'] as String?
      ..OrderDateString = json['OrderDateString'] as String?
      ..CompanyWarrantyDue = json['CompanyWarrantyDue'] as String?
      ..CustomerWarrantyDue = json['CustomerWarrantyDue'] as String?
      ..InvoiceNo = json['InvoiceNo'] as String?
      ..PONumber = json['PONumber'] as String?
      ..IsDispatch = json['IsDispatch'] as bool?
      ..IsReplaced = json['IsReplaced'] as bool?
      ..InventoryStatus = json['InventoryStatus'] as int?
      ..WarehouseName = json['WarehouseName'] as String?
      ..IsTransferStock = json['IsTransferStock'] as bool?
      ..IsReturn = json['IsReturn'] as bool?
      ..IsOpenStock = json['IsOpenStock'] as bool?
      ..AssemblingDisassemblingId = json['AssemblingDisassemblingId'] as String?
      ..ManufacturingOrder = json['ManufacturingOrder'] as String?
      ..SalesOrderID = json['SalesOrderID'] as String?
      ..PurchaseOrderID = json['PurchaseOrderID'] as String?
      ..WareHouseLocation = json['WareHouseLocation'] as String?
      ..ReplacementType = json['ReplacementType'] as int?
      ..WareHouseLocationFullName = json['WareHouseLocationFullName'] as String?
      ..statusName = json['statusName'] as String?
      ..statusColor = json['statusColor'] as String?
      ..QcStatus = json['QcStatus'] as String?
      ..DCNReceiveId = json['DCNReceiveId'] as String?
      ..InventoryReferenceId = json['InventoryReferenceId'] as String?;

Map<String, dynamic> _$ProductSerialTrackListToJson(
        ProductSerialTrackList instance) =>
    <String, dynamic>{
      'RowCount': instance.RowCount,
      'Id': instance.Id,
      'ProductName': instance.ProductName,
      'OrderNo': instance.OrderNo,
      'Qty': instance.Qty,
      'OrderDate': instance.OrderDate?.toIso8601String(),
      'CustomerName': instance.CustomerName,
      'ProductVariantId': instance.ProductVariantId,
      'ProductSerialNo': instance.ProductSerialNo,
      'Status': instance.Status,
      'OrderDateString': instance.OrderDateString,
      'CompanyWarrantyDue': instance.CompanyWarrantyDue,
      'CustomerWarrantyDue': instance.CustomerWarrantyDue,
      'InvoiceNo': instance.InvoiceNo,
      'PONumber': instance.PONumber,
      'IsDispatch': instance.IsDispatch,
      'IsReplaced': instance.IsReplaced,
      'InventoryStatus': instance.InventoryStatus,
      'WarehouseName': instance.WarehouseName,
      'IsTransferStock': instance.IsTransferStock,
      'IsReturn': instance.IsReturn,
      'IsOpenStock': instance.IsOpenStock,
      'AssemblingDisassemblingId': instance.AssemblingDisassemblingId,
      'ManufacturingOrder': instance.ManufacturingOrder,
      'SalesOrderID': instance.SalesOrderID,
      'PurchaseOrderID': instance.PurchaseOrderID,
      'WareHouseLocation': instance.WareHouseLocation,
      'ReplacementType': instance.ReplacementType,
      'WareHouseLocationFullName': instance.WareHouseLocationFullName,
      'statusName': instance.statusName,
      'statusColor': instance.statusColor,
      'QcStatus': instance.QcStatus,
      'DCNReceiveId': instance.DCNReceiveId,
      'InventoryReferenceId': instance.InventoryReferenceId,
    };

WorkOrderNumber _$WorkOrderNumberFromJson(Map<String, dynamic> json) =>
    WorkOrderNumber()
      ..OrderId = json['OrderId'] as String?
      ..Id = json['Id'] as String?
      ..WorkOrderId = json['WorkOrderId'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..WorkOrderNo = json['WorkOrderNo'] as String?
      ..WorkOrderDate = json['WorkOrderDate'] == null
          ? null
          : DateTime.parse(json['WorkOrderDate'] as String)
      ..CompletionDate = json['CompletionDate'] == null
          ? null
          : DateTime.parse(json['CompletionDate'] as String)
      ..CategoryId = json['CategoryId'] as String?
      ..SubCategoryId = json['SubCategoryId'] as String?
      ..CircleName = json['CircleName'] as String?
      ..TotalBeneficiary = json['TotalBeneficiary'] as int?
      ..TotalNewBeneficiary = json['TotalNewBeneficiary'] as int?
      ..TotalContractorAssigned = json['TotalContractorAssigned'] as int?
      ..TotalInstallerAssigned = json['TotalInstallerAssigned'] as int?;

Map<String, dynamic> _$WorkOrderNumberToJson(WorkOrderNumber instance) =>
    <String, dynamic>{
      'OrderId': instance.OrderId,
      'Id': instance.Id,
      'WorkOrderId': instance.WorkOrderId,
      'ProductLineId': instance.ProductLineId,
      'WorkOrderNo': instance.WorkOrderNo,
      'WorkOrderDate': instance.WorkOrderDate?.toIso8601String(),
      'CompletionDate': instance.CompletionDate?.toIso8601String(),
      'CategoryId': instance.CategoryId,
      'SubCategoryId': instance.SubCategoryId,
      'CircleName': instance.CircleName,
      'TotalBeneficiary': instance.TotalBeneficiary,
      'TotalNewBeneficiary': instance.TotalNewBeneficiary,
      'TotalContractorAssigned': instance.TotalContractorAssigned,
      'TotalInstallerAssigned': instance.TotalInstallerAssigned,
    };

GenerateSerialNoModel _$GenerateSerialNoModelFromJson(
        Map<String, dynamic> json) =>
    GenerateSerialNoModel()
      ..Pallet = json['Pallet'] as String?
      ..Prefix = json['Prefix'] as String?
      ..Start = json['Start'] as int?
      ..End = json['End'] as int?
      ..Padding = json['Padding'] as int?;

Map<String, dynamic> _$GenerateSerialNoModelToJson(
        GenerateSerialNoModel instance) =>
    <String, dynamic>{
      'Pallet': instance.Pallet,
      'Prefix': instance.Prefix,
      'Start': instance.Start,
      'End': instance.End,
      'Padding': instance.Padding,
    };

PalletWiseGroup _$PalletWiseGroupFromJson(Map<String, dynamic> json) =>
    PalletWiseGroup()
      ..GroupName = json['GroupName'] as String?
      ..GroupQuantity = json['GroupQuantity'] as int
      ..Index = json['Index'] as int
      ..SerialNoList = (json['SerialNoList'] as List<dynamic>)
          .map((e) => e as String)
          .toList();

Map<String, dynamic> _$PalletWiseGroupToJson(PalletWiseGroup instance) =>
    <String, dynamic>{
      'GroupName': instance.GroupName,
      'GroupQuantity': instance.GroupQuantity,
      'Index': instance.Index,
      'SerialNoList': instance.SerialNoList,
    };

BreakTime _$BreakTimeFromJson(Map<String, dynamic> json) => BreakTime()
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
  ..UserId = json['UserId'] as String?
  ..StartTime = json['StartTime'] == null
      ? null
      : DateTime.parse(json['StartTime'] as String)
  ..EndTime =
      json['EndTime'] == null ? null : DateTime.parse(json['EndTime'] as String)
  ..TimeSheetId = json['TimeSheetId'] as String?;

Map<String, dynamic> _$BreakTimeToJson(BreakTime instance) => <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'UserId': instance.UserId,
      'StartTime': instance.StartTime?.toIso8601String(),
      'EndTime': instance.EndTime?.toIso8601String(),
      'TimeSheetId': instance.TimeSheetId,
    };

TimeSheetViewModel _$TimeSheetViewModelFromJson(Map<String, dynamic> json) =>
    TimeSheetViewModel()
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
      ..UserId = json['UserId'] as String?
      ..CheckIn = json['CheckIn'] == null
          ? null
          : DateTime.parse(json['CheckIn'] as String)
      ..CheckOut = json['CheckOut'] == null
          ? null
          : DateTime.parse(json['CheckOut'] as String)
      ..CheckInLocation = json['CheckInLocation'] as String?
      ..CheckOutLocation = json['CheckOutLocation'] as String?
      ..LateComing = json['LateComing'] as String?
      ..OverTimeStatus = json['OverTimeStatus'] as String?
      ..OverTimeHours = json['OverTimeHours'] as String?
      ..OverTimeComments = json['OverTimeComments'] as String?
      ..EmployeeId = json['EmployeeId'] as String?
      ..Date =
          json['Date'] == null ? null : DateTime.parse(json['Date'] as String)
      ..DateString = json['DateString'] as String?
      ..CheckinLatitude = (json['CheckinLatitude'] as num?)?.toDouble()
      ..CheckinLongitude = (json['CheckinLongitude'] as num?)?.toDouble()
      ..CheckoutLatitude = (json['CheckoutLatitude'] as num?)?.toDouble()
      ..CheckoutLongitude = (json['CheckoutLongitude'] as num?)?.toDouble()
      ..Comments = json['Comments'] as String?
      ..ShiftId = json['ShiftId'] as String?
      ..BiometricId = json['BiometricId'] as String?
      ..AttendanceDate = json['AttendanceDate'] == null
          ? null
          : DateTime.parse(json['AttendanceDate'] as String)
      ..CommentsDate = json['CommentsDate'] == null
          ? null
          : DateTime.parse(json['CommentsDate'] as String)
      ..TotalWorkingHours = json['TotalWorkingHours'] as String?
      ..TotalBreakHours = json['TotalBreakHours'] as String?
      ..TaskList = (json['TaskList'] as List<dynamic>?)
          ?.map((e) => TaskListModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..ListOfBreaks = (json['ListOfBreaks'] as List<dynamic>?)
          ?.map((e) => TaskListModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..UserShiftList = (json['UserShiftList'] as List<dynamic>?)
          ?.map((e) => UserShiftViewModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..AllTimeSheetList = (json['AllTimeSheetList'] as List<dynamic>?)
          ?.map((e) => TimeSheetViewModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$TimeSheetViewModelToJson(TimeSheetViewModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'UserId': instance.UserId,
      'CheckIn': instance.CheckIn?.toIso8601String(),
      'CheckOut': instance.CheckOut?.toIso8601String(),
      'CheckInLocation': instance.CheckInLocation,
      'CheckOutLocation': instance.CheckOutLocation,
      'LateComing': instance.LateComing,
      'OverTimeStatus': instance.OverTimeStatus,
      'OverTimeHours': instance.OverTimeHours,
      'OverTimeComments': instance.OverTimeComments,
      'EmployeeId': instance.EmployeeId,
      'Date': instance.Date?.toIso8601String(),
      'DateString': instance.DateString,
      'CheckinLatitude': instance.CheckinLatitude,
      'CheckinLongitude': instance.CheckinLongitude,
      'CheckoutLatitude': instance.CheckoutLatitude,
      'CheckoutLongitude': instance.CheckoutLongitude,
      'Comments': instance.Comments,
      'ShiftId': instance.ShiftId,
      'BiometricId': instance.BiometricId,
      'AttendanceDate': instance.AttendanceDate?.toIso8601String(),
      'CommentsDate': instance.CommentsDate?.toIso8601String(),
      'TotalWorkingHours': instance.TotalWorkingHours,
      'TotalBreakHours': instance.TotalBreakHours,
      'TaskList': instance.TaskList?.map((e) => e.toJson()).toList(),
      'ListOfBreaks': instance.ListOfBreaks?.map((e) => e.toJson()).toList(),
      'UserShiftList': instance.UserShiftList?.map((e) => e.toJson()).toList(),
      'AllTimeSheetList':
          instance.AllTimeSheetList?.map((e) => e.toJson()).toList(),
    };

UserShiftViewModel _$UserShiftViewModelFromJson(Map<String, dynamic> json) =>
    UserShiftViewModel()
      ..Id = json['Id'] as String?
      ..EmployeeId = json['EmployeeId'] as String?
      ..UserId = json['UserId'] as String?
      ..StartTime = json['StartTime'] as String?
      ..EndTime = json['EndTime'] as String?
      ..StartDateTime = json['StartDateTime'] == null
          ? null
          : DateTime.parse(json['StartDateTime'] as String)
      ..EndDateTime = json['EndDateTime'] == null
          ? null
          : DateTime.parse(json['EndDateTime'] as String)
      ..ShiftCode = json['ShiftCode'] as String?
      ..ShiftName = json['ShiftName'] as String?;

Map<String, dynamic> _$UserShiftViewModelToJson(UserShiftViewModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'EmployeeId': instance.EmployeeId,
      'UserId': instance.UserId,
      'StartTime': instance.StartTime,
      'EndTime': instance.EndTime,
      'StartDateTime': instance.StartDateTime?.toIso8601String(),
      'EndDateTime': instance.EndDateTime?.toIso8601String(),
      'ShiftCode': instance.ShiftCode,
      'ShiftName': instance.ShiftName,
    };

QcInwardSearch _$QcInwardSearchFromJson(Map<String, dynamic> json) =>
    QcInwardSearch()
      ..draw = json['draw'] as String
      ..length = json['length'] as int
      ..start = json['start'] as int
      ..Search = json['Search'] as String?
      ..PlId = json['PlId'] as String?
      ..BranchId = json['BranchId'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..OrderNo = json['OrderNo'] as String?
      ..EntityName = json['EntityName'] as String?
      ..GRN = json['GRN'] as String?
      ..Product = json['Product'] as String?
      ..Status = json['Status'] as String?;

Map<String, dynamic> _$QcInwardSearchToJson(QcInwardSearch instance) =>
    <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'BranchId': instance.BranchId,
      'ReferenceId': instance.ReferenceId,
      'OrderNo': instance.OrderNo,
      'EntityName': instance.EntityName,
      'GRN': instance.GRN,
      'Product': instance.Product,
      'Status': instance.Status,
    };

QcInwardDatatableList _$QcInwardDatatableListFromJson(
        Map<String, dynamic> json) =>
    QcInwardDatatableList()
      ..RowCount = json['RowCount'] as int?
      ..Id = json['Id'] as String?
      ..QcFormId = json['QcFormId'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..InventoryId = json['InventoryId'] as String?
      ..InventoryAdjustmentId = json['InventoryAdjustmentId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..WarehouseName = json['WarehouseName'] as String?
      ..Vendor = json['Vendor'] as String?
      ..OrderNumber = json['OrderNumber'] as String?
      ..OrderDate = json['OrderDate'] as String?
      ..ProductVariantName = json['ProductVariantName'] as String?
      ..InvoiceNumber = json['InvoiceNumber'] as String?
      ..Uom = json['Uom'] as String?
      ..Status = json['Status'] as String?
      ..QcType = json['QcType'] as String?
      ..UOMDecimalPoint = json['UOMDecimalPoint'] as int?
      ..Qty = (json['Qty'] as num?)?.toDouble()
      ..PassedQty = (json['PassedQty'] as num?)?.toDouble()
      ..FailedQty = (json['FailedQty'] as num?)?.toDouble()
      ..GRNQty = (json['GRNQty'] as num?)?.toDouble()
      ..ReturnQty = (json['ReturnQty'] as num?)?.toDouble()
      ..StatusLabel = json['StatusLabel'] as String?
      ..TemplateId = json['TemplateId'] as String?;

Map<String, dynamic> _$QcInwardDatatableListToJson(
        QcInwardDatatableList instance) =>
    <String, dynamic>{
      'RowCount': instance.RowCount,
      'Id': instance.Id,
      'QcFormId': instance.QcFormId,
      'ReferenceId': instance.ReferenceId,
      'InventoryId': instance.InventoryId,
      'InventoryAdjustmentId': instance.InventoryAdjustmentId,
      'ProductVariantId': instance.ProductVariantId,
      'WarehouseName': instance.WarehouseName,
      'Vendor': instance.Vendor,
      'OrderNumber': instance.OrderNumber,
      'OrderDate': instance.OrderDate,
      'ProductVariantName': instance.ProductVariantName,
      'InvoiceNumber': instance.InvoiceNumber,
      'Uom': instance.Uom,
      'Status': instance.Status,
      'QcType': instance.QcType,
      'UOMDecimalPoint': instance.UOMDecimalPoint,
      'Qty': instance.Qty,
      'PassedQty': instance.PassedQty,
      'FailedQty': instance.FailedQty,
      'GRNQty': instance.GRNQty,
      'ReturnQty': instance.ReturnQty,
      'StatusLabel': instance.StatusLabel,
      'TemplateId': instance.TemplateId,
    };

QCHistoryDetails _$QCHistoryDetailsFromJson(Map<String, dynamic> json) =>
    QCHistoryDetails()
      ..QCBy = json['QCBy'] as String?
      ..Status = json['Status'] as String?
      ..QcQty = (json['QcQty'] as num?)?.toDouble()
      ..PassedQty = (json['PassedQty'] as num?)?.toDouble()
      ..FailedQty = (json['FailedQty'] as num?)?.toDouble()
      ..UpdatedDate = json['UpdatedDate'] as String?;

Map<String, dynamic> _$QCHistoryDetailsToJson(QCHistoryDetails instance) =>
    <String, dynamic>{
      'QCBy': instance.QCBy,
      'Status': instance.Status,
      'QcQty': instance.QcQty,
      'PassedQty': instance.PassedQty,
      'FailedQty': instance.FailedQty,
      'UpdatedDate': instance.UpdatedDate,
    };

MaterialRequisitionModel _$MaterialRequisitionModelFromJson(
        Map<String, dynamic> json) =>
    MaterialRequisitionModel()
      ..MaterialRequisition = json['MaterialRequisition'] == null
          ? null
          : MaterialRequisitionBM.fromJson(
              json['MaterialRequisition'] as Map<String, dynamic>)
      ..CopyMr = json['CopyMr'] as bool?
      ..IsExistingMR = json['IsExistingMR'] as bool?
      ..ExistingMRId = json['ExistingMRId'] as String?
      ..RequestedProduct = (json['RequestedProduct'] as List<dynamic>?)
          ?.map((e) => RequestedProductBM.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$MaterialRequisitionModelToJson(
        MaterialRequisitionModel instance) =>
    <String, dynamic>{
      'MaterialRequisition': instance.MaterialRequisition?.toJson(),
      'CopyMr': instance.CopyMr,
      'IsExistingMR': instance.IsExistingMR,
      'ExistingMRId': instance.ExistingMRId,
      'RequestedProduct':
          instance.RequestedProduct?.map((e) => e.toJson()).toList(),
    };

MaterialRequisitionBM _$MaterialRequisitionBMFromJson(
        Map<String, dynamic> json) =>
    MaterialRequisitionBM()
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
      ..ReferenceId = json['ReferenceId'] as String?
      ..WarehouseId = json['WarehouseId'] as String?
      ..MaterialRequisitionNo = json['MaterialRequisitionNo'] as int?
      ..MaterialRequisitionPrefix = json['MaterialRequisitionPrefix'] as String?
      ..BranchId = json['BranchId'] as String?
      ..Status = json['Status'] as String?
      ..DispatchDate = json['DispatchDate'] == null
          ? null
          : DateTime.parse(json['DispatchDate'] as String)
      ..RequiredOn = json['RequiredOn'] == null
          ? null
          : DateTime.parse(json['RequiredOn'] as String)
      ..MRType = json['MRType'] as String?
      ..Remark = json['Remark'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..CategoryId = json['CategoryId'] as String?
      ..SubCategoryId = json['SubCategoryId'] as String?
      ..MrStatus = json['MrStatus'] as bool?;

Map<String, dynamic> _$MaterialRequisitionBMToJson(
        MaterialRequisitionBM instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'ReferenceId': instance.ReferenceId,
      'WarehouseId': instance.WarehouseId,
      'MaterialRequisitionNo': instance.MaterialRequisitionNo,
      'MaterialRequisitionPrefix': instance.MaterialRequisitionPrefix,
      'BranchId': instance.BranchId,
      'Status': instance.Status,
      'DispatchDate': instance.DispatchDate?.toIso8601String(),
      'RequiredOn': instance.RequiredOn?.toIso8601String(),
      'MRType': instance.MRType,
      'Remark': instance.Remark,
      'ProductLineId': instance.ProductLineId,
      'CategoryId': instance.CategoryId,
      'SubCategoryId': instance.SubCategoryId,
      'MrStatus': instance.MrStatus,
    };

RequestedProductBM _$RequestedProductBMFromJson(Map<String, dynamic> json) =>
    RequestedProductBM()
      ..MaterialRequisitionId = json['MaterialRequisitionId'] as String?
      ..ProductVariantId = json['ProductVariantId'] as String?
      ..UnitConversionId = json['UnitConversionId'] as String?
      ..Quantity = (json['Quantity'] as num?)?.toDouble()
      ..ApprovedQuantity = (json['ApprovedQuantity'] as num?)?.toDouble()
      ..Rate = (json['Rate'] as num?)?.toDouble()
      ..ProductName = json['ProductName'] as String?
      ..Remarks = json['Remarks'] as String?
      ..ApprovedPRQuantity = (json['ApprovedPRQuantity'] as num?)?.toDouble()
      ..ApprovedMOQuantity = (json['ApprovedMOQuantity'] as num?)?.toDouble()
      ..IsShowMake = json['IsShowMake'] as bool?
      ..Assignto = json['Assignto'] as String?
      ..POIndentId = json['POIndentId'] as String?
      ..RFQIndentId = json['RFQIndentId'] as String?
      ..IsPOCancelled = json['IsPOCancelled'] as bool?
      ..RemoveProductVariantId = json['RemoveProductVariantId'] as String?
      ..ItemDescription = json['ItemDescription'] as String?;

Map<String, dynamic> _$RequestedProductBMToJson(RequestedProductBM instance) =>
    <String, dynamic>{
      'MaterialRequisitionId': instance.MaterialRequisitionId,
      'ProductVariantId': instance.ProductVariantId,
      'UnitConversionId': instance.UnitConversionId,
      'Quantity': instance.Quantity,
      'ApprovedQuantity': instance.ApprovedQuantity,
      'Rate': instance.Rate,
      'ProductName': instance.ProductName,
      'Remarks': instance.Remarks,
      'ApprovedPRQuantity': instance.ApprovedPRQuantity,
      'ApprovedMOQuantity': instance.ApprovedMOQuantity,
      'IsShowMake': instance.IsShowMake,
      'Assignto': instance.Assignto,
      'POIndentId': instance.POIndentId,
      'RFQIndentId': instance.RFQIndentId,
      'IsPOCancelled': instance.IsPOCancelled,
      'RemoveProductVariantId': instance.RemoveProductVariantId,
      'ItemDescription': instance.ItemDescription,
    };

MRTransactionList _$MRTransactionListFromJson(Map<String, dynamic> json) =>
    MRTransactionList()
      ..Id = json['Id'] as String?
      ..MaterialRequisitionPrefixNo =
          json['MaterialRequisitionPrefixNo'] as String?
      ..WarehouseName = json['WarehouseName'] as String?
      ..StatusName = json['StatusName'] as String?
      ..ColorCode = json['ColorCode'] as String?
      ..RequestedBy = json['RequestedBy'] as String?
      ..RequestedDate = json['RequestedDate'] as String?
      ..ApprovedBy = json['ApprovedBy'] as String?;

Map<String, dynamic> _$MRTransactionListToJson(MRTransactionList instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'MaterialRequisitionPrefixNo': instance.MaterialRequisitionPrefixNo,
      'WarehouseName': instance.WarehouseName,
      'StatusName': instance.StatusName,
      'ColorCode': instance.ColorCode,
      'RequestedBy': instance.RequestedBy,
      'RequestedDate': instance.RequestedDate,
      'ApprovedBy': instance.ApprovedBy,
    };

MaterialRequisitionList _$MaterialRequisitionListFromJson(
        Map<String, dynamic> json) =>
    MaterialRequisitionList()
      ..RowCount = json['RowCount'] as int?
      ..ReferenceId = json['ReferenceId'] as String?
      ..ManufacturingOrderId = json['ManufacturingOrderId'] as String?
      ..WarehouseId = json['WarehouseId'] as String?
      ..MaterialRequisitionNo = json['MaterialRequisitionNo'] as int?
      ..MaterialRequisitionPrefix = json['MaterialRequisitionPrefix'] as String?
      ..MaterialRequisitionPrefixNo =
          json['MaterialRequisitionPrefixNo'] as String?
      ..BranchId = json['BranchId'] as String?
      ..OrderName = json['OrderName'] as String?
      ..BoldOrderName = json['BoldOrderName'] as String?
      ..WarehouseName = json['WarehouseName'] as String?
      ..WarehouseCode = json['WarehouseCode'] as String?
      ..CustomerOrderNo = json['CustomerOrderNo'] as String?
      ..ManufacturingOrderNo = json['ManufacturingOrderNo'] as String?
      ..BranchName = json['BranchName'] as String?
      ..EntityId = json['EntityId'] as String?
      ..ApprovalDate = json['ApprovalDate'] == null
          ? null
          : DateTime.parse(json['ApprovalDate'] as String)
      ..ApprovalStatus = json['ApprovalStatus'] as bool?
      ..CustomerOrderId = json['CustomerOrderId'] as String?
      ..RequestedDate = json['RequestedDate'] == null
          ? null
          : DateTime.parse(json['RequestedDate'] as String)
      ..Type = json['Type'] as String?
      ..Id = json['Id'] as String?
      ..Status = json['Status'] as String?
      ..StatusName = json['StatusName'] as String?
      ..ProductName = json['ProductName'] as String?
      ..ColorCode = json['ColorCode'] as String?
      ..CreatedBy = json['CreatedBy'] as String?
      ..ApprovedBy = json['ApprovedBy'] as String?
      ..RequiredOn = json['RequiredOn'] == null
          ? null
          : DateTime.parse(json['RequiredOn'] as String)
      ..CurrencySign = json['CurrencySign'] as String?
      ..CoOrderID = json['CoOrderID'] as String?
      ..TotalAmount = (json['TotalAmount'] as num?)?.toDouble()
      ..PaidAmount = (json['PaidAmount'] as num?)?.toDouble()
      ..DueAmount = (json['DueAmount'] as num?)?.toDouble()
      ..PaymentTermsName = json['PaymentTermsName'] as String?
      ..OrderType = json['OrderType'] as String?
      ..ManufacturingProductName = json['ManufacturingProductName'] as String?
      ..IsPOCreated = json['IsPOCreated'] as bool?
      ..DisableMRDelete = json['DisableMRDelete'] as bool?
      ..IsMrMO = json['IsMrMO'] as bool?
      ..MRType = json['MRType'] as String?
      ..Remark = json['Remark'] as String?
      ..AllowOverdueProduction = json['AllowOverdueProduction'] as bool?
      ..ProjectBillingAddress = json['ProjectBillingAddress'] as String?
      ..ProjectShippingAddress = json['ProjectShippingAddress'] as String?
      ..LogoUrl = json['LogoUrl'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..CategoryId = json['CategoryId'] as String?
      ..SubCategoryId = json['SubCategoryId'] as String?
      ..ProductLineName = json['ProductLineName'] as String?
      ..CategoryName = json['CategoryName'] as String?
      ..IsApprovalPending = json['IsApprovalPending'] as int?
      ..ApprovalLevel = json['ApprovalLevel'] as int?
      ..ApprovalRole = json['ApprovalRole'] as String?
      ..ApprovalUser = json['ApprovalUser'] as String?
      ..SubCategoryName = json['SubCategoryName'] as String?
      ..WarehouseLocationId = json['WarehouseLocationId'] as String?;

Map<String, dynamic> _$MaterialRequisitionListToJson(
        MaterialRequisitionList instance) =>
    <String, dynamic>{
      'RowCount': instance.RowCount,
      'ReferenceId': instance.ReferenceId,
      'ManufacturingOrderId': instance.ManufacturingOrderId,
      'WarehouseId': instance.WarehouseId,
      'MaterialRequisitionNo': instance.MaterialRequisitionNo,
      'MaterialRequisitionPrefix': instance.MaterialRequisitionPrefix,
      'MaterialRequisitionPrefixNo': instance.MaterialRequisitionPrefixNo,
      'BranchId': instance.BranchId,
      'OrderName': instance.OrderName,
      'BoldOrderName': instance.BoldOrderName,
      'WarehouseName': instance.WarehouseName,
      'WarehouseCode': instance.WarehouseCode,
      'CustomerOrderNo': instance.CustomerOrderNo,
      'ManufacturingOrderNo': instance.ManufacturingOrderNo,
      'BranchName': instance.BranchName,
      'EntityId': instance.EntityId,
      'ApprovalDate': instance.ApprovalDate?.toIso8601String(),
      'ApprovalStatus': instance.ApprovalStatus,
      'CustomerOrderId': instance.CustomerOrderId,
      'RequestedDate': instance.RequestedDate?.toIso8601String(),
      'Type': instance.Type,
      'Id': instance.Id,
      'Status': instance.Status,
      'StatusName': instance.StatusName,
      'ProductName': instance.ProductName,
      'ColorCode': instance.ColorCode,
      'CreatedBy': instance.CreatedBy,
      'ApprovedBy': instance.ApprovedBy,
      'RequiredOn': instance.RequiredOn?.toIso8601String(),
      'CurrencySign': instance.CurrencySign,
      'CoOrderID': instance.CoOrderID,
      'TotalAmount': instance.TotalAmount,
      'PaidAmount': instance.PaidAmount,
      'DueAmount': instance.DueAmount,
      'PaymentTermsName': instance.PaymentTermsName,
      'OrderType': instance.OrderType,
      'ManufacturingProductName': instance.ManufacturingProductName,
      'IsPOCreated': instance.IsPOCreated,
      'DisableMRDelete': instance.DisableMRDelete,
      'IsMrMO': instance.IsMrMO,
      'MRType': instance.MRType,
      'Remark': instance.Remark,
      'AllowOverdueProduction': instance.AllowOverdueProduction,
      'ProjectBillingAddress': instance.ProjectBillingAddress,
      'ProjectShippingAddress': instance.ProjectShippingAddress,
      'LogoUrl': instance.LogoUrl,
      'ProductLineId': instance.ProductLineId,
      'CategoryId': instance.CategoryId,
      'SubCategoryId': instance.SubCategoryId,
      'ProductLineName': instance.ProductLineName,
      'CategoryName': instance.CategoryName,
      'IsApprovalPending': instance.IsApprovalPending,
      'ApprovalLevel': instance.ApprovalLevel,
      'ApprovalRole': instance.ApprovalRole,
      'ApprovalUser': instance.ApprovalUser,
      'SubCategoryName': instance.SubCategoryName,
      'WarehouseLocationId': instance.WarehouseLocationId,
    };

GetRequestedProducts _$GetRequestedProductsFromJson(
        Map<String, dynamic> json) =>
    GetRequestedProducts()
      ..MaterialRequest = json['MaterialRequest'] == null
          ? null
          : MaterialRequisitionList.fromJson(
              json['MaterialRequest'] as Map<String, dynamic>)
      ..RequestedProduct = (json['RequestedProduct'] as List<dynamic>?)
          ?.map((e) => RequestedProductList.fromJson(e as Map<String, dynamic>))
          .toList()
      ..LastApprovalDetails = json['LastApprovalDetails'] == null
          ? null
          : LastApprovalDetailsModel.fromJson(
              json['LastApprovalDetails'] as Map<String, dynamic>)
      ..SelectedCheckBox = json['SelectedCheckBox'] as String?;

Map<String, dynamic> _$GetRequestedProductsToJson(
        GetRequestedProducts instance) =>
    <String, dynamic>{
      'MaterialRequest': instance.MaterialRequest,
      'RequestedProduct': instance.RequestedProduct,
      'LastApprovalDetails': instance.LastApprovalDetails,
      'SelectedCheckBox': instance.SelectedCheckBox,
    };

MaterialReqSearch _$MaterialReqSearchFromJson(Map<String, dynamic> json) =>
    MaterialReqSearch()
      ..draw = json['draw'] as String
      ..length = json['length'] as int
      ..start = json['start'] as int
      ..Search = json['Search'] as String?
      ..PlId = json['PlId'] as String?
      ..MaterialReqNo = json['MaterialReqNo'] as String?
      ..OrderNo = json['OrderNo'] as String?
      ..FromDate = json['FromDate'] == null
          ? null
          : DateTime.parse(json['FromDate'] as String)
      ..ToDate = json['ToDate'] == null
          ? null
          : DateTime.parse(json['ToDate'] as String)
      ..BranchId = json['BranchId'] as String?
      ..Status = json['Status'] as String?
      ..Requestedby = json['Requestedby'] as String?
      ..ProductLineId = json['ProductLineId'] as String?
      ..CategoryId = json['CategoryId'] as String?
      ..SubCategoryId = json['SubCategoryId'] as String?;

Map<String, dynamic> _$MaterialReqSearchToJson(MaterialReqSearch instance) =>
    <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'MaterialReqNo': instance.MaterialReqNo,
      'OrderNo': instance.OrderNo,
      'FromDate': instance.FromDate?.toIso8601String(),
      'ToDate': instance.ToDate?.toIso8601String(),
      'BranchId': instance.BranchId,
      'Status': instance.Status,
      'Requestedby': instance.Requestedby,
      'ProductLineId': instance.ProductLineId,
      'CategoryId': instance.CategoryId,
      'SubCategoryId': instance.SubCategoryId,
    };

UserCategories _$UserCategoriesFromJson(Map<String, dynamic> json) =>
    UserCategories()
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
      ..UserId = json['UserId'] as String?
      ..CategoryId = json['CategoryId'] as String?;

Map<String, dynamic> _$UserCategoriesToJson(UserCategories instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'UserId': instance.UserId,
      'CategoryId': instance.CategoryId,
    };

WareHouseList _$WareHouseListFromJson(Map<String, dynamic> json) =>
    WareHouseList()
      ..Id = json['Id'] as String?
      ..WarehouseName = json['WarehouseName'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..IsSiteWarehouse = json['IsSiteWarehouse'] as bool?
      ..IsDisable = json['IsDisable'] as bool?;

Map<String, dynamic> _$WareHouseListToJson(WareHouseList instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'WarehouseName': instance.WarehouseName,
      'ReferenceId': instance.ReferenceId,
      'IsSiteWarehouse': instance.IsSiteWarehouse,
      'IsDisable': instance.IsDisable,
    };

QcFormDetails _$QcFormDetailsFromJson(Map<String, dynamic> json) =>
    QcFormDetails()
      ..QcFormData = json['QcFormData'] == null
          ? null
          : SurveyInformation.fromJson(
              json['QcFormData'] as Map<String, dynamic>)
      ..QcProductDetails = json['QcProductDetails'] == null
          ? null
          : QcProductDetailsVM.fromJson(
              json['QcProductDetails'] as Map<String, dynamic>);

Map<String, dynamic> _$QcFormDetailsToJson(QcFormDetails instance) =>
    <String, dynamic>{
      'QcFormData': instance.QcFormData,
      'QcProductDetails': instance.QcProductDetails,
    };

QcProductDetailsVM _$QcProductDetailsVMFromJson(Map<String, dynamic> json) =>
    QcProductDetailsVM()
      ..QcInwardId = json['QcInwardId'] as String?
      ..PassedQty = (json['PassedQty'] as num?)?.toDouble()
      ..FailedQty = (json['FailedQty'] as num?)?.toDouble()
      ..QcCheck = json['QcCheck'] as bool?
      ..QcCheckBy = json['QcCheckBy'] as String?
      ..QcCheckDate = json['QcCheckDate'] == null
          ? null
          : DateTime.parse(json['QcCheckDate'] as String);

Map<String, dynamic> _$QcProductDetailsVMToJson(QcProductDetailsVM instance) =>
    <String, dynamic>{
      'QcInwardId': instance.QcInwardId,
      'PassedQty': instance.PassedQty,
      'FailedQty': instance.FailedQty,
      'QcCheck': instance.QcCheck,
      'QcCheckBy': instance.QcCheckBy,
      'QcCheckDate': instance.QcCheckDate?.toIso8601String(),
    };

QcFormData _$QcFormDataFromJson(Map<String, dynamic> json) => QcFormData()
  ..QuestList = (json['QuestList'] as List<dynamic>?)
      ?.map((e) => SurveyAnswer.fromJson(e as Map<String, dynamic>))
      .toList()
  ..QcProductDetails = json['QcProductDetails'] == null
      ? null
      : QcProductDetailsVM.fromJson(
          json['QcProductDetails'] as Map<String, dynamic>)
  ..QcInwardType = json['QcInwardType'] as int?;

Map<String, dynamic> _$QcFormDataToJson(QcFormData instance) =>
    <String, dynamic>{
      'QuestList': instance.QuestList,
      'QcProductDetails': instance.QcProductDetails,
      'QcInwardType': instance.QcInwardType,
    };

SurveyDocumentViewModel _$SurveyDocumentViewModelFromJson(
        Map<String, dynamic> json) =>
    SurveyDocumentViewModel()
      ..JobId = json['JobId'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..QuestionId = json['QuestionId'] as String?;

Map<String, dynamic> _$SurveyDocumentViewModelToJson(
        SurveyDocumentViewModel instance) =>
    <String, dynamic>{
      'JobId': instance.JobId,
      'ReferenceId': instance.ReferenceId,
      'QuestionId': instance.QuestionId,
    };

ExpenseBookingMappedPOViewModel _$ExpenseBookingMappedPOViewModelFromJson(
        Map<String, dynamic> json) =>
    ExpenseBookingMappedPOViewModel()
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
      ..POId = json['POId'] as String?
      ..ExpenseBookingId = json['ExpenseBookingId'] as String?
      ..Percentage = (json['Percentage'] as num?)?.toDouble()
      ..AllocatedAmount = (json['AllocatedAmount'] as num?)?.toDouble()
      ..OrderNo = json['OrderNo'] as String?
      ..OrderAmount = (json['OrderAmount'] as num?)?.toDouble();

Map<String, dynamic> _$ExpenseBookingMappedPOViewModelToJson(
        ExpenseBookingMappedPOViewModel instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'POId': instance.POId,
      'ExpenseBookingId': instance.ExpenseBookingId,
      'Percentage': instance.Percentage,
      'AllocatedAmount': instance.AllocatedAmount,
      'OrderNo': instance.OrderNo,
      'OrderAmount': instance.OrderAmount,
    };

AddConsumerNoDataVM _$AddConsumerNoDataVMFromJson(Map<String, dynamic> json) =>
    AddConsumerNoDataVM()
      ..FieldName = json['FieldName'] as String?
      ..Answer = json['Answer'] as String?
      ..AnswerCount = json['AnswerCount'] as int?;

Map<String, dynamic> _$AddConsumerNoDataVMToJson(
        AddConsumerNoDataVM instance) =>
    <String, dynamic>{
      'FieldName': instance.FieldName,
      'Answer': instance.Answer,
      'AnswerCount': instance.AnswerCount,
    };

GetEntityListVM _$GetEntityListVMFromJson(Map<String, dynamic> json) =>
    GetEntityListVM()
      ..EntityId = json['EntityId'] as String?
      ..Email = json['Email'] as String?
      ..Address1 = json['Address1'] as String?
      ..Address2 = json['Address2'] as String?
      ..City = json['City'] as String?
      ..ContactName = json['ContactName'] as String?
      ..ContactNo = json['ContactNo'] as String?
      ..Country = json['Country'] as String?
      ..State = json['State'] as String?
      ..District = json['District'] as String?
      ..Taluka = json['Taluka'] as String?
      ..Zipcode = json['Zipcode'] as String?
      ..RegistrationNo = json['RegistrationNo'] as String?
      ..EntityCode = json['EntityCode'] as String?
      ..EntityName = json['EntityName'] as String?
      ..TaxNo = json['TaxNo'] as String?
      ..SearchCompanyName = json['SearchCompanyName'] as String?
      ..EntityType = json['EntityType'] as String?;

Map<String, dynamic> _$GetEntityListVMToJson(GetEntityListVM instance) =>
    <String, dynamic>{
      'EntityId': instance.EntityId,
      'Email': instance.Email,
      'Address1': instance.Address1,
      'Address2': instance.Address2,
      'City': instance.City,
      'ContactName': instance.ContactName,
      'ContactNo': instance.ContactNo,
      'Country': instance.Country,
      'State': instance.State,
      'District': instance.District,
      'Taluka': instance.Taluka,
      'Zipcode': instance.Zipcode,
      'RegistrationNo': instance.RegistrationNo,
      'EntityCode': instance.EntityCode,
      'EntityName': instance.EntityName,
      'TaxNo': instance.TaxNo,
      'SearchCompanyName': instance.SearchCompanyName,
      'EntityType': instance.EntityType,
    };

getFlagValue _$getFlagValueFromJson(Map<String, dynamic> json) => getFlagValue()
  ..ProductLine = json['ProductLine'] as String?
  ..Category = json['Category'] as String?
  ..SubCategory = json['SubCategory'] as String?;

Map<String, dynamic> _$getFlagValueToJson(getFlagValue instance) =>
    <String, dynamic>{
      'ProductLine': instance.ProductLine,
      'Category': instance.Category,
      'SubCategory': instance.SubCategory,
    };

MainDocumentLibrary _$MainDocumentLibraryFromJson(Map<String, dynamic> json) =>
    MainDocumentLibrary()
      ..RowCount = json['RowCount'] as int?
      ..Id = json['Id'] as String?
      ..Type = json['Type'] as String?
      ..TenantId = json['TenantId'] as String?
      ..ParentId = json['ParentId'] as String?
      ..Name = json['Name'] as String?
      ..Src = json['Src'] as String?
      ..UniqueDocumentName = json['UniqueDocumentName'] as String?
      ..CreatedBy = json['CreatedBy'] as String?
      ..CreatedDate = json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String)
      ..FileInsideFolder = json['FileInsideFolder'] as int?;

Map<String, dynamic> _$MainDocumentLibraryToJson(
        MainDocumentLibrary instance) =>
    <String, dynamic>{
      'RowCount': instance.RowCount,
      'Id': instance.Id,
      'Type': instance.Type,
      'TenantId': instance.TenantId,
      'ParentId': instance.ParentId,
      'Name': instance.Name,
      'Src': instance.Src,
      'UniqueDocumentName': instance.UniqueDocumentName,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'FileInsideFolder': instance.FileInsideFolder,
    };

SearchDocumentLibrary _$SearchDocumentLibraryFromJson(
        Map<String, dynamic> json) =>
    SearchDocumentLibrary()
      ..draw = json['draw'] as String
      ..length = json['length'] as int
      ..start = json['start'] as int
      ..Search = json['Search'] as String?
      ..PlId = json['PlId'] as String?
      ..Type = json['Type'] as String?
      ..TenantId = json['TenantId'] as String?
      ..ParentId = json['ParentId'] as String?;

Map<String, dynamic> _$SearchDocumentLibraryToJson(
        SearchDocumentLibrary instance) =>
    <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'Type': instance.Type,
      'TenantId': instance.TenantId,
      'ParentId': instance.ParentId,
    };

DownloadFiles _$DownloadFilesFromJson(Map<String, dynamic> json) =>
    DownloadFiles()
      ..name = json['name'] as String?
      ..type = json['type'] as String?;

Map<String, dynamic> _$DownloadFilesToJson(DownloadFiles instance) =>
    <String, dynamic>{
      'name': instance.name,
      'type': instance.type,
    };

CallLogList _$CallLogListFromJson(Map<String, dynamic> json) => CallLogList()
  ..RowCount = json['RowCount'] as int?
  ..Id = json['Id'] as String?
  ..CallDateTime = json['CallDateTime'] == null
      ? null
      : DateTime.parse(json['CallDateTime'] as String)
  ..NextCallDateTime = json['NextCallDateTime'] == null
      ? null
      : DateTime.parse(json['NextCallDateTime'] as String)
  ..CallDescription = json['CallDescription'] as String?
  ..CallStatus = json['CallStatus'] as String?
  ..CallStatusName = json['CallStatusName'] as String?
  ..LeadPrefixNo = json['LeadPrefixNo'] as String?
  ..CustomerName = json['CustomerName'] as String?
  ..CreatedByName = json['CreatedByName'] as String?;

Map<String, dynamic> _$CallLogListToJson(CallLogList instance) =>
    <String, dynamic>{
      'RowCount': instance.RowCount,
      'Id': instance.Id,
      'CallDateTime': instance.CallDateTime?.toIso8601String(),
      'NextCallDateTime': instance.NextCallDateTime?.toIso8601String(),
      'CallDescription': instance.CallDescription,
      'CallStatus': instance.CallStatus,
      'CallStatusName': instance.CallStatusName,
      'LeadPrefixNo': instance.LeadPrefixNo,
      'CustomerName': instance.CustomerName,
      'CreatedByName': instance.CreatedByName,
    };

CallLogSearch _$CallLogSearchFromJson(Map<String, dynamic> json) =>
    CallLogSearch()
      ..draw = json['draw'] as String
      ..length = json['length'] as int
      ..start = json['start'] as int
      ..Search = json['Search'] as String?
      ..PlId = json['PlId'] as String?
      ..Id = json['Id'] as String?
      ..ReferenceId = json['ReferenceId'] as String?;

Map<String, dynamic> _$CallLogSearchToJson(CallLogSearch instance) =>
    <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'Id': instance.Id,
      'ReferenceId': instance.ReferenceId,
    };

CheckLeadList _$CheckLeadListFromJson(Map<String, dynamic> json) =>
    CheckLeadList()
      ..RowCount = json['RowCount'] as int?
      ..CreatedBy = json['CreatedBy'] as String?
      ..Id = json['Id'] as String?
      ..LeadNo = json['LeadNo'] as int?
      ..CompanyName = json['CompanyName'] as String?
      ..EntityName = json['EntityName'] as String?
      ..CompanyId = json['CompanyId'] as String?
      ..EntityId = json['EntityId'] as String?
      ..RightCode = json['RightCode'] as String?
      ..Email = json['Email'] as String?
      ..ContactName = json['ContactName'] as String?
      ..ContactNo = json['ContactNo'] as String?
      ..AlternateNo = json['AlternateNo'] as String?
      ..Country = json['Country'] as String?
      ..State = json['State'] as String?
      ..District = json['District'] as String?
      ..Taluka = json['Taluka'] as String?
      ..City = json['City'] as String?
      ..Quality = json['Quality'] as String?
      ..DealerName = json['DealerName'] as String?
      ..LeadAssignees = json['LeadAssignees'] as String?
      ..AdditionalFieldAns = json['AdditionalFieldAns'] as String?
      ..AdditionalFieldKilowattAns =
          json['AdditionalFieldKilowattAns'] as String?
      ..LostReason = json['LostReason'] as String?
      ..Address1 = json['Address1'] as String?
      ..Address2 = json['Address2'] as String?
      ..Zipcode = json['Zipcode'] as String?
      ..AboutUs = json['AboutUs'] as String?
      ..LeadStatus = json['LeadStatus'] as String?
      ..AssignTo = json['AssignTo'] as String?
      ..LeadSourceOther = json['LeadSourceOther'] as String?
      ..CurrencyId = json['CurrencyId'] as String?
      ..LeadAmount = (json['LeadAmount'] as num?)?.toDouble()
      ..Description = json['Description'] as String?
      ..Category = json['Category'] as String?
      ..CategoryName = json['CategoryName'] as String?
      ..LeadStatusName = json['LeadStatusName'] as String?
      ..SearchCompanyName = json['SearchCompanyName'] as String?
      ..ProductCategoryId = json['ProductCategoryId'] as String?
      ..LeadQualityId = json['LeadQualityId'] as String?
      ..ColorCode = json['ColorCode'] as String?
      ..DealerId = json['DealerId'] as String?
      ..CreatedDate = json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String)
      ..LeadDate = json['LeadDate'] == null
          ? null
          : DateTime.parse(json['LeadDate'] as String)
      ..CreatedDateDateString = json['CreatedDateDateString'] as String?
      ..FullCustomerName = json['FullCustomerName'] as String?
      ..CurrencySign = json['CurrencySign'] as String?
      ..LeadPrefix = json['LeadPrefix'] as String?
      ..TaxNo = json['TaxNo'] as String?
      ..RegistrationNo = json['RegistrationNo'] as String?
      ..LeadPrefixNo = json['LeadPrefixNo'] as String?
      ..LostReasonName = json['LostReasonName'] as String?
      ..DistrictName = json['DistrictName'] as String?
      ..CityName = json['CityName'] as String?
      ..CountryName = json['CountryName'] as String?
      ..StateName = json['StateName'] as String?
      ..FullAddress = json['FullAddress'] as String?
      ..CustomerReference = json['CustomerReference'] as String?
      ..CustomerReferenceName = json['CustomerReferenceName'] as String?
      ..CustomerName = json['CustomerName'] as String?
      ..IsOpportunity = json['IsOpportunity'] as bool?
      ..SubCategory = json['SubCategory'] as String?
      ..Process = json['Process'] as String?
      ..EstimateClosingDate = json['EstimateClosingDate'] == null
          ? null
          : DateTime.parse(json['EstimateClosingDate'] as String)
      ..CreatedByName = json['CreatedByName'] as String?
      ..SubCategoryName = json['SubCategoryName'] as String?
      ..ProductLine = json['ProductLine'] as String?
      ..TerritoryId = json['TerritoryId'] as String?
      ..IsDisableFields = json['IsDisableFields'] as bool?
      ..NextFollowUpDate = json['NextFollowUpDate'] == null
          ? null
          : DateTime.parse(json['NextFollowUpDate'] as String)
      ..TaskCategoryId = json['TaskCategoryId'] as String?
      ..ProjectNumber = json['ProjectNumber'] as String?
      ..Salutation = json['Salutation'] as int?
      ..NextActivityDate = json['NextActivityDate'] == null
          ? null
          : DateTime.parse(json['NextActivityDate'] as String)
      ..ConvertedLeadNo = json['ConvertedLeadNo'] as String?
      ..AccountManagerId = json['AccountManagerId'] as String?
      ..AccountManagerName = json['AccountManagerName'] as String?
      ..IsDuplicateLead = json['IsDuplicateLead'] as bool?
      ..NotesCount = json['NotesCount'] as int?
      ..BillingCompanyId = json['BillingCompanyId'] as String?
      ..IsApprovalPending = json['IsApprovalPending'] as int?;

Map<String, dynamic> _$CheckLeadListToJson(CheckLeadList instance) =>
    <String, dynamic>{
      'RowCount': instance.RowCount,
      'CreatedBy': instance.CreatedBy,
      'Id': instance.Id,
      'LeadNo': instance.LeadNo,
      'CompanyName': instance.CompanyName,
      'EntityName': instance.EntityName,
      'CompanyId': instance.CompanyId,
      'EntityId': instance.EntityId,
      'RightCode': instance.RightCode,
      'Email': instance.Email,
      'ContactName': instance.ContactName,
      'ContactNo': instance.ContactNo,
      'AlternateNo': instance.AlternateNo,
      'Country': instance.Country,
      'State': instance.State,
      'District': instance.District,
      'Taluka': instance.Taluka,
      'City': instance.City,
      'Quality': instance.Quality,
      'DealerName': instance.DealerName,
      'LeadAssignees': instance.LeadAssignees,
      'AdditionalFieldAns': instance.AdditionalFieldAns,
      'AdditionalFieldKilowattAns': instance.AdditionalFieldKilowattAns,
      'LostReason': instance.LostReason,
      'Address1': instance.Address1,
      'Address2': instance.Address2,
      'Zipcode': instance.Zipcode,
      'AboutUs': instance.AboutUs,
      'LeadStatus': instance.LeadStatus,
      'AssignTo': instance.AssignTo,
      'LeadSourceOther': instance.LeadSourceOther,
      'CurrencyId': instance.CurrencyId,
      'LeadAmount': instance.LeadAmount,
      'Description': instance.Description,
      'Category': instance.Category,
      'CategoryName': instance.CategoryName,
      'LeadStatusName': instance.LeadStatusName,
      'SearchCompanyName': instance.SearchCompanyName,
      'ProductCategoryId': instance.ProductCategoryId,
      'LeadQualityId': instance.LeadQualityId,
      'ColorCode': instance.ColorCode,
      'DealerId': instance.DealerId,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'LeadDate': instance.LeadDate?.toIso8601String(),
      'CreatedDateDateString': instance.CreatedDateDateString,
      'FullCustomerName': instance.FullCustomerName,
      'CurrencySign': instance.CurrencySign,
      'LeadPrefix': instance.LeadPrefix,
      'TaxNo': instance.TaxNo,
      'RegistrationNo': instance.RegistrationNo,
      'LeadPrefixNo': instance.LeadPrefixNo,
      'LostReasonName': instance.LostReasonName,
      'DistrictName': instance.DistrictName,
      'CityName': instance.CityName,
      'CountryName': instance.CountryName,
      'StateName': instance.StateName,
      'FullAddress': instance.FullAddress,
      'CustomerReference': instance.CustomerReference,
      'CustomerReferenceName': instance.CustomerReferenceName,
      'CustomerName': instance.CustomerName,
      'IsOpportunity': instance.IsOpportunity,
      'SubCategory': instance.SubCategory,
      'Process': instance.Process,
      'EstimateClosingDate': instance.EstimateClosingDate?.toIso8601String(),
      'CreatedByName': instance.CreatedByName,
      'SubCategoryName': instance.SubCategoryName,
      'ProductLine': instance.ProductLine,
      'TerritoryId': instance.TerritoryId,
      'IsDisableFields': instance.IsDisableFields,
      'NextFollowUpDate': instance.NextFollowUpDate?.toIso8601String(),
      'TaskCategoryId': instance.TaskCategoryId,
      'ProjectNumber': instance.ProjectNumber,
      'Salutation': instance.Salutation,
      'NextActivityDate': instance.NextActivityDate?.toIso8601String(),
      'ConvertedLeadNo': instance.ConvertedLeadNo,
      'AccountManagerId': instance.AccountManagerId,
      'AccountManagerName': instance.AccountManagerName,
      'IsDuplicateLead': instance.IsDuplicateLead,
      'NotesCount': instance.NotesCount,
      'BillingCompanyId': instance.BillingCompanyId,
      'IsApprovalPending': instance.IsApprovalPending,
    };

DPROrderProcessList _$DPROrderProcessListFromJson(Map<String, dynamic> json) =>
    DPROrderProcessList()
      ..Id = json['Id'] as String?
      ..ProcessName = json['ProcessName'] as String?
      ..TotalComponents = (json['TotalComponents'] as num?)?.toDouble()
      ..UOM = json['UOM'] as String?
      ..UnitOfMeasurement = json['UnitOfMeasurement'] as String?
      ..Completed = (json['Completed'] as num?)?.toDouble()
      ..Balance = (json['Balance'] as num?)?.toDouble()
      ..BaselineAskingRate = (json['BaselineAskingRate'] as num?)?.toDouble()
      ..RequiredAskingRate = (json['RequiredAskingRate'] as num?)?.toDouble()
      ..TodaysCompletion = json['TodaysCompletion'] as String?
      ..Remark = json['Remark'] as String?
      ..PlannedStartDate = json['PlannedStartDate'] as String?
      ..PlannedEndDate = json['PlannedEndDate'] as String?
      ..ActualStartDate = json['ActualStartDate'] as String?
      ..ActualEndDate = json['ActualEndDate'] as String?
      ..TargetByDPRdate = (json['TargetByDPRdate'] as num?)?.toDouble()
      ..ParentProcessName = json['ParentProcessName'] as String?;

Map<String, dynamic> _$DPROrderProcessListToJson(
        DPROrderProcessList instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'ProcessName': instance.ProcessName,
      'TotalComponents': instance.TotalComponents,
      'UOM': instance.UOM,
      'UnitOfMeasurement': instance.UnitOfMeasurement,
      'Completed': instance.Completed,
      'Balance': instance.Balance,
      'BaselineAskingRate': instance.BaselineAskingRate,
      'RequiredAskingRate': instance.RequiredAskingRate,
      'TodaysCompletion': instance.TodaysCompletion,
      'Remark': instance.Remark,
      'PlannedStartDate': instance.PlannedStartDate,
      'PlannedEndDate': instance.PlannedEndDate,
      'ActualStartDate': instance.ActualStartDate,
      'ActualEndDate': instance.ActualEndDate,
      'TargetByDPRdate': instance.TargetByDPRdate,
      'ParentProcessName': instance.ParentProcessName,
    };

WorkerProjectsList _$WorkerProjectsListFromJson(Map<String, dynamic> json) =>
    WorkerProjectsList()
      ..OrderId = json['OrderId'] as String?
      ..ProjectTitle = json['ProjectTitle'] as String?
      ..CustomerName = json['CustomerName'] as String?
      ..ProjectNo = json['ProjectNo'] as String?;

Map<String, dynamic> _$WorkerProjectsListToJson(WorkerProjectsList instance) =>
    <String, dynamic>{
      'OrderId': instance.OrderId,
      'ProjectTitle': instance.ProjectTitle,
      'CustomerName': instance.CustomerName,
      'ProjectNo': instance.ProjectNo,
    };

WorkerDataForApp _$WorkerDataForAppFromJson(Map<String, dynamic> json) =>
    WorkerDataForApp()
      ..WorkerId = json['WorkerId'] as String?
      ..Image = json['Image'] as String?
      ..WorkerNumber = json['WorkerNumber'] as String?
      ..FirstName = json['FirstName'] as String?
      ..LastName = json['LastName'] as String?
      ..FullName = json['FullName'] as String?
      ..Gender = json['Gender'] as String?
      ..PunchInTime = json['PunchInTime'] == null
          ? null
          : DateTime.parse(json['PunchInTime'] as String)
      ..PunchOutTime = json['PunchOutTime'] == null
          ? null
          : DateTime.parse(json['PunchOutTime'] as String)
      ..IsPresent = json['IsPresent'] as bool?
      ..IsSelected = json['IsSelected'] as bool?
      ..Designation = json['Designation'] as String?
      ..WorkerAttendanceId = json['WorkerAttendanceId'] as String?;

Map<String, dynamic> _$WorkerDataForAppToJson(WorkerDataForApp instance) =>
    <String, dynamic>{
      'WorkerId': instance.WorkerId,
      'Image': instance.Image,
      'WorkerNumber': instance.WorkerNumber,
      'FirstName': instance.FirstName,
      'LastName': instance.LastName,
      'FullName': instance.FullName,
      'Gender': instance.Gender,
      'PunchInTime': instance.PunchInTime?.toIso8601String(),
      'PunchOutTime': instance.PunchOutTime?.toIso8601String(),
      'IsPresent': instance.IsPresent,
      'IsSelected': instance.IsSelected,
      'Designation': instance.Designation,
      'WorkerAttendanceId': instance.WorkerAttendanceId,
    };

WorkerAttendanceVM _$WorkerAttendanceVMFromJson(Map<String, dynamic> json) =>
    WorkerAttendanceVM()
      ..Status = json['Status'] as String?
      ..CreatedBy = json['CreatedBy'] as String?
      ..AttendanceDateTime = json['AttendanceDateTime'] == null
          ? null
          : DateTime.parse(json['AttendanceDateTime'] as String)
      ..ReferenceId = json['ReferenceId'] as String?
      ..WorkerIds = (json['WorkerIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList();

Map<String, dynamic> _$WorkerAttendanceVMToJson(WorkerAttendanceVM instance) =>
    <String, dynamic>{
      'Status': instance.Status,
      'CreatedBy': instance.CreatedBy,
      'AttendanceDateTime': instance.AttendanceDateTime?.toIso8601String(),
      'ReferenceId': instance.ReferenceId,
      'WorkerIds': instance.WorkerIds,
    };

WorkerAttendance _$WorkerAttendanceFromJson(Map<String, dynamic> json) =>
    WorkerAttendance()
      ..Id = json['Id'] as String?
      ..WorkerId = json['WorkerId'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..UpdatedBy = json['UpdatedBy'] as String?
      ..CheckIn = json['CheckIn'] == null
          ? null
          : DateTime.parse(json['CheckIn'] as String)
      ..CheckOut = json['CheckOut'] == null
          ? null
          : DateTime.parse(json['CheckOut'] as String);

Map<String, dynamic> _$WorkerAttendanceToJson(WorkerAttendance instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'WorkerId': instance.WorkerId,
      'ReferenceId': instance.ReferenceId,
      'UpdatedBy': instance.UpdatedBy,
      'CheckIn': instance.CheckIn?.toIso8601String(),
      'CheckOut': instance.CheckOut?.toIso8601String(),
    };

InventoryReceivedModalInfo _$InventoryReceivedModalInfoFromJson(
        Map<String, dynamic> json) =>
    InventoryReceivedModalInfo()
      ..Id = json['Id'] as String?
      ..InventoryId = json['InventoryId'] as String?
      ..ReceivedBy = json['ReceivedBy'] as String?
      ..ReceivedDate = json['ReceivedDate'] == null
          ? null
          : DateTime.parse(json['ReceivedDate'] as String)
      ..ImageName = json['ImageName'] as String?
      ..ImageTitle = json['ImageTitle'] as String?
      ..ImageType = json['ImageType'] as String?
      ..ReceivedDate1 = json['ReceivedDate1'] as String?
      ..OwnData = json['OwnData'] as bool?
      ..UploadBy = json['UploadBy'] as String?;

Map<String, dynamic> _$InventoryReceivedModalInfoToJson(
        InventoryReceivedModalInfo instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'InventoryId': instance.InventoryId,
      'ReceivedBy': instance.ReceivedBy,
      'ReceivedDate': instance.ReceivedDate?.toIso8601String(),
      'ImageName': instance.ImageName,
      'ImageTitle': instance.ImageTitle,
      'ImageType': instance.ImageType,
      'ReceivedDate1': instance.ReceivedDate1,
      'OwnData': instance.OwnData,
      'UploadBy': instance.UploadBy,
    };

RegularizationSearch _$RegularizationSearchFromJson(
        Map<String, dynamic> json) =>
    RegularizationSearch()
      ..draw = json['draw'] as String
      ..length = json['length'] as int
      ..start = json['start'] as int
      ..Search = json['Search'] as String?
      ..PlId = json['PlId'] as String?
      ..EmployeeId = json['EmployeeId'] as String?
      ..Designation = json['Designation'] as String?
      ..Department = json['Department'] as String?
      ..FromDate = json['FromDate'] == null
          ? null
          : DateTime.parse(json['FromDate'] as String)
      ..ToDate = json['ToDate'] == null
          ? null
          : DateTime.parse(json['ToDate'] as String)
      ..BranchId = json['BranchId'] as String?
      ..IsFromMobileAPP = json['IsFromMobileAPP'] as bool?
      ..CommonSearch = json['CommonSearch'] as String?
      ..UserRole =
          (json['UserRole'] as List<dynamic>?)?.map((e) => e as String).toList()
      ..SearchStatus = json['SearchStatus'] as String?
      ..EmployeeName = json['EmployeeName'] as String?
      ..QuickSearch = json['QuickSearch'] as String?
      ..QuickSearchStatus = json['QuickSearchStatus'] as String?
      ..ApprovalLevel = json['ApprovalLevel'] as String?;

Map<String, dynamic> _$RegularizationSearchToJson(
        RegularizationSearch instance) =>
    <String, dynamic>{
      'draw': instance.draw,
      'length': instance.length,
      'start': instance.start,
      'Search': instance.Search,
      'PlId': instance.PlId,
      'EmployeeId': instance.EmployeeId,
      'Designation': instance.Designation,
      'Department': instance.Department,
      'FromDate': instance.FromDate?.toIso8601String(),
      'ToDate': instance.ToDate?.toIso8601String(),
      'BranchId': instance.BranchId,
      'IsFromMobileAPP': instance.IsFromMobileAPP,
      'CommonSearch': instance.CommonSearch,
      'UserRole': instance.UserRole,
      'SearchStatus': instance.SearchStatus,
      'EmployeeName': instance.EmployeeName,
      'QuickSearch': instance.QuickSearch,
      'QuickSearchStatus': instance.QuickSearchStatus,
      'ApprovalLevel': instance.ApprovalLevel,
    };

RegularizationList _$RegularizationListFromJson(Map<String, dynamic> json) =>
    RegularizationList()
      ..RowCount = json['RowCount'] as int?
      ..BranchId = json['BranchId'] as String?
      ..Id = json['Id'] as String?
      ..FullName = json['FullName'] as String?
      ..FirstName = json['FirstName'] as String?
      ..LastName = json['LastName'] as String?
      ..Date =
          json['Date'] == null ? null : DateTime.parse(json['Date'] as String)
      ..FromDate = json['FromDate'] == null
          ? null
          : DateTime.parse(json['FromDate'] as String)
      ..ToDate = json['ToDate'] == null
          ? null
          : DateTime.parse(json['ToDate'] as String)
      ..Designation = json['Designation'] as String?
      ..Department = json['Department'] as String?
      ..ApprovedBy = json['ApprovedBy'] as String?
      ..ApprovedByName = json['ApprovedByName'] as String?
      ..Comments = json['Comments'] as String?
      ..EmployeeId = json['EmployeeId'] as String?
      ..StatusName = json['StatusName'] as String?
      ..StatusId = json['StatusId'] as String?
      ..CreatedDate = json['CreatedDate'] as String?
      ..UpdatedDate = json['UpdatedDate'] as String?
      ..Order = json['Order'] as int?
      ..LeaveApprovedBy = json['LeaveApprovedBy'] as String?
      ..IsAuthorized = json['IsAuthorized'] as bool?
      ..WorkFlowId = json['WorkFlowId'] as String?
      ..IsApprovedByParent = json['IsApprovedByParent'] as String?
      ..History =
          (json['History'] as List<dynamic>?)?.map((e) => e as int).toList()
      ..ReportingManagerId = json['ReportingManagerId'] as String?
      ..RegularizationStatus = json['RegularizationStatus'] as String?
      ..LookupItemId = json['LookupItemId'] as String?
      ..UserId = json['UserId'] as String?
      ..IsCancelLeave = json['IsCancelLeave'] as bool?
      ..ApprovalStatus = json['ApprovalStatus'] as int?
      ..ApprovalStatusHistory = json['ApprovalStatusHistory'] as String?
      ..ApprovedByHistory = json['ApprovedByHistory'] as String?
      ..OldCheckIn = json['OldCheckIn'] == null
          ? null
          : DateTime.parse(json['OldCheckIn'] as String)
      ..OldCheckOut = json['OldCheckOut'] == null
          ? null
          : DateTime.parse(json['OldCheckOut'] as String)
      ..NewCheckIn = json['NewCheckIn'] == null
          ? null
          : DateTime.parse(json['NewCheckIn'] as String)
      ..NewCheckOut = json['NewCheckOut'] == null
          ? null
          : DateTime.parse(json['NewCheckOut'] as String)
      ..Day = json['Day'] as String?
      ..IsTimeSheetData = json['IsTimeSheetData'] as bool?
      ..IsOnLeave = json['IsOnLeave'] as String?;

Map<String, dynamic> _$RegularizationListToJson(RegularizationList instance) =>
    <String, dynamic>{
      'RowCount': instance.RowCount,
      'BranchId': instance.BranchId,
      'Id': instance.Id,
      'FullName': instance.FullName,
      'FirstName': instance.FirstName,
      'LastName': instance.LastName,
      'Date': instance.Date?.toIso8601String(),
      'FromDate': instance.FromDate?.toIso8601String(),
      'ToDate': instance.ToDate?.toIso8601String(),
      'Designation': instance.Designation,
      'Department': instance.Department,
      'ApprovedBy': instance.ApprovedBy,
      'ApprovedByName': instance.ApprovedByName,
      'Comments': instance.Comments,
      'EmployeeId': instance.EmployeeId,
      'StatusName': instance.StatusName,
      'StatusId': instance.StatusId,
      'CreatedDate': instance.CreatedDate,
      'UpdatedDate': instance.UpdatedDate,
      'Order': instance.Order,
      'LeaveApprovedBy': instance.LeaveApprovedBy,
      'IsAuthorized': instance.IsAuthorized,
      'WorkFlowId': instance.WorkFlowId,
      'IsApprovedByParent': instance.IsApprovedByParent,
      'History': instance.History,
      'ReportingManagerId': instance.ReportingManagerId,
      'RegularizationStatus': instance.RegularizationStatus,
      'LookupItemId': instance.LookupItemId,
      'UserId': instance.UserId,
      'IsCancelLeave': instance.IsCancelLeave,
      'ApprovalStatus': instance.ApprovalStatus,
      'ApprovalStatusHistory': instance.ApprovalStatusHistory,
      'ApprovedByHistory': instance.ApprovedByHistory,
      'OldCheckIn': instance.OldCheckIn?.toIso8601String(),
      'OldCheckOut': instance.OldCheckOut?.toIso8601String(),
      'NewCheckIn': instance.NewCheckIn?.toIso8601String(),
      'NewCheckOut': instance.NewCheckOut?.toIso8601String(),
      'Day': instance.Day,
      'IsTimeSheetData': instance.IsTimeSheetData,
      'IsOnLeave': instance.IsOnLeave,
    };

Regularization _$RegularizationFromJson(Map<String, dynamic> json) =>
    Regularization()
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
      ..FromDate = json['FromDate'] == null
          ? null
          : DateTime.parse(json['FromDate'] as String)
      ..ToDate = json['ToDate'] == null
          ? null
          : DateTime.parse(json['ToDate'] as String)
      ..ApprovedBy = json['ApprovedBy'] as String?
      ..StatusId = json['StatusId'] as String?
      ..EmployeeId = json['EmployeeId'] as String?
      ..TenantId = json['TenantId'] as String?;

Map<String, dynamic> _$RegularizationToJson(Regularization instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'FromDate': instance.FromDate?.toIso8601String(),
      'ToDate': instance.ToDate?.toIso8601String(),
      'ApprovedBy': instance.ApprovedBy,
      'StatusId': instance.StatusId,
      'EmployeeId': instance.EmployeeId,
      'TenantId': instance.TenantId,
    };

RegularizationPreDataMapping _$RegularizationPreDataMappingFromJson(
        Map<String, dynamic> json) =>
    RegularizationPreDataMapping()
      ..IsDelete = json['IsDelete'] as bool?
      ..CreatedBy = json['CreatedBy'] as String?
      ..CreatedDate = json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String)
      ..UpdatedBy = json['UpdatedBy'] as String?
      ..UpdatedDate = json['UpdatedDate'] == null
          ? null
          : DateTime.parse(json['UpdatedDate'] as String)
      ..Id = json['Id'] as String?
      ..FromDate = json['FromDate'] == null
          ? null
          : DateTime.parse(json['FromDate'] as String)
      ..ToDate = json['ToDate'] == null
          ? null
          : DateTime.parse(json['ToDate'] as String)
      ..EmployeeId = json['EmployeeId'] as String?
      ..ReferenceId = json['ReferenceId'] as String?
      ..ApprovedBy = json['ApprovedBy'] as String?
      ..StatusId = json['StatusId'] as String?
      ..Comments = json['Comments'] as String?
      ..TenantId = json['TenantId'] as String?
      ..OldCheckIn = json['OldCheckIn'] == null
          ? null
          : DateTime.parse(json['OldCheckIn'] as String)
      ..OldCheckOut = json['OldCheckOut'] == null
          ? null
          : DateTime.parse(json['OldCheckOut'] as String)
      ..NewCheckIn = json['NewCheckIn'] == null
          ? null
          : DateTime.parse(json['NewCheckIn'] as String)
      ..NewCheckOut = json['NewCheckOut'] == null
          ? null
          : DateTime.parse(json['NewCheckOut'] as String);

Map<String, dynamic> _$RegularizationPreDataMappingToJson(
        RegularizationPreDataMapping instance) =>
    <String, dynamic>{
      'IsDelete': instance.IsDelete,
      'CreatedBy': instance.CreatedBy,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
      'UpdatedBy': instance.UpdatedBy,
      'UpdatedDate': instance.UpdatedDate?.toIso8601String(),
      'Id': instance.Id,
      'FromDate': instance.FromDate?.toIso8601String(),
      'ToDate': instance.ToDate?.toIso8601String(),
      'EmployeeId': instance.EmployeeId,
      'ReferenceId': instance.ReferenceId,
      'ApprovedBy': instance.ApprovedBy,
      'StatusId': instance.StatusId,
      'Comments': instance.Comments,
      'TenantId': instance.TenantId,
      'OldCheckIn': instance.OldCheckIn?.toIso8601String(),
      'OldCheckOut': instance.OldCheckOut?.toIso8601String(),
      'NewCheckIn': instance.NewCheckIn?.toIso8601String(),
      'NewCheckOut': instance.NewCheckOut?.toIso8601String(),
    };

SaveRegularizationRequest _$SaveRegularizationRequestFromJson(
        Map<String, dynamic> json) =>
    SaveRegularizationRequest()
      ..regularization = json['regularization'] == null
          ? null
          : Regularization.fromJson(
              json['regularization'] as Map<String, dynamic>)
      ..regularizationPreDataMapping = (json['regularizationPreDataMapping']
              as List<dynamic>?)
          ?.map((e) =>
              RegularizationPreDataMapping.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$SaveRegularizationRequestToJson(
        SaveRegularizationRequest instance) =>
    <String, dynamic>{
      'regularization': instance.regularization,
      'regularizationPreDataMapping': instance.regularizationPreDataMapping,
    };

EmmployeeTimeSheet _$EmmployeeTimeSheetFromJson(Map<String, dynamic> json) =>
    EmmployeeTimeSheet()
      ..CheckIn = json['CheckIn'] == null
          ? null
          : DateTime.parse(json['CheckIn'] as String)
      ..CheckOut = json['CheckOut'] == null
          ? null
          : DateTime.parse(json['CheckOut'] as String)
      ..DayDate = json['DayDate'] == null
          ? null
          : DateTime.parse(json['DayDate'] as String)
      ..ActualLeaveCount = (json['ActualLeaveCount'] as num?)?.toDouble()
      ..IsHoliday = json['IsHoliday'] as bool?
      ..IsOffDay = json['IsOffDay'] as bool?
      ..HolidayName = json['HolidayName'] as String?
      ..LeaveType = json['LeaveType'] as String?
      ..TotalWorkingHours = json['TotalWorkingHours'] as String?
      ..ExpectedWorkingHours = json['ExpectedWorkingHours'] as String?
      ..MinHalfDayHours = json['MinHalfDayHours'] as String?
      ..MinFullDayHours = json['MinFullDayHours'] as String?;

Map<String, dynamic> _$EmmployeeTimeSheetToJson(EmmployeeTimeSheet instance) =>
    <String, dynamic>{
      'CheckIn': instance.CheckIn?.toIso8601String(),
      'CheckOut': instance.CheckOut?.toIso8601String(),
      'DayDate': instance.DayDate?.toIso8601String(),
      'ActualLeaveCount': instance.ActualLeaveCount,
      'IsHoliday': instance.IsHoliday,
      'IsOffDay': instance.IsOffDay,
      'HolidayName': instance.HolidayName,
      'LeaveType': instance.LeaveType,
      'TotalWorkingHours': instance.TotalWorkingHours,
      'ExpectedWorkingHours': instance.ExpectedWorkingHours,
      'MinHalfDayHours': instance.MinHalfDayHours,
      'MinFullDayHours': instance.MinFullDayHours,
    };

GetFileFolderList _$GetFileFolderListFromJson(Map<String, dynamic> json) =>
    GetFileFolderList()
      ..Id = json['Id'] as String?
      ..Type = json['Type'] as String?
      ..ParentId = json['ParentId'] as String?
      ..Name = json['Name'] as String?
      ..Src = json['Src'] as String?
      ..UniqueDocumentName = json['UniqueDocumentName'] as String?
      ..CreatedBy = json['CreatedBy'] as String?
      ..CreatedDate = json['CreatedDate'] == null
          ? null
          : DateTime.parse(json['CreatedDate'] as String);

Map<String, dynamic> _$GetFileFolderListToJson(GetFileFolderList instance) =>
    <String, dynamic>{
      'Id': instance.Id,
      'Type': instance.Type,
      'ParentId': instance.ParentId,
      'Name': instance.Name,
      'Src': instance.Src,
      'UniqueDocumentName': instance.UniqueDocumentName,
      'CreatedDate': instance.CreatedDate?.toIso8601String(),
    };

GetWBSActivityNameByProject _$GetWBSActivityNameByProjectFromJson(Map<String, dynamic> json) =>
    GetWBSActivityNameByProject()
      ..OrderProcessId = json['OrderProcessId'] as String?
      ..ProcessStatusId = json['ProcessStatusId'] as String?
      ..ProcessName = json['ProcessName'] as String?
      ..ParentProcessName = json['ParentProcessName'] as String?;

Map<String, dynamic> _$GetWBSActivityNameByProjectToJson(GetWBSActivityNameByProject instance) =>
    <String, dynamic>{
      'OrderProcessId': instance.OrderProcessId,
      'ProcessStatusId': instance.ProcessStatusId,
      'ProcessName': instance.ProcessName,
      'ParentProcessName': instance.ParentProcessName
    };