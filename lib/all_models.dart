// ignore_for_file: camel_case_types, non_constant_identifier_names, constant_identifier_names

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:octabees/Modules/CommonModules/Model/common_models.dart';
import 'package:octabees/Modules/CommonModules/Model/data_table.dart';
import 'package:octabees/Modules/Others/extension.dart';

part 'all_models.g.dart';

@JsonSerializable(explicitToJson: true) // TimeSheet same name as C#
class TimeSheet extends BaseEntity {
  String? UserId;
  DateTime? CheckIn;
  DateTime? CheckOut;
  String? CheckInLocation;
  String? CheckOutLocation;
  String? OverTimeStatus;
  String? OverTimeComments;
  String? EmployeeId;
  DateTime? Date;
  String? DateString;
  double? CheckinLatitude;
  double? CheckinLongitude;
  double? CheckoutLatitude;
  double? CheckoutLongitude;
  String? Comments;
  userActivityLog? UserActivityLog;
  List<UserActivityLogViewModel>? UserActivityLogListing;
  String? ShiftId;
  String? BiometricId;
  DateTime? AttendanceDate;

  TimeSheet();

  @override
  Map<String, dynamic> toJson() => _$TimeSheetToJson(this);

  factory TimeSheet.fromJson(Map<String, dynamic> json) =>
      _$TimeSheetFromJson(json);
}

@JsonSerializable() // UserActivityLogViewModel same name as C#
class UserActivityLogViewModel {
  String? CheckInDate;
  String? CheckOutDate;
  String? CheckInLocation;
  String? CheckOutLocation;
  String? OrderNo;
  String? TaskCategory;
  String? Comments;

  UserActivityLogViewModel();

  Map<String, dynamic> toJson() => _$UserActivityLogViewModelToJson(this);

  factory UserActivityLogViewModel.fromJson(Map<String, dynamic> json) =>
      _$UserActivityLogViewModelFromJson(json);
}

@JsonSerializable() // TimeSheetData same name as C#
class TimeSheetData {
  String? TimeSheetId;
  String? CheckedLocation;
  int? Type;
  double? Latitude;
  double? Longitude;
  String? ShiftId;
  String? CheckInRemarks;
  String? CheckOutRemarks;
  TimeSheetData();

  Map<String, dynamic> toJson() => _$TimeSheetDataToJson(this);

  factory TimeSheetData.fromJson(Map<String, dynamic> json) =>
      _$TimeSheetDataFromJson(json);
}

@JsonSerializable() //C# => UserActivityLog
class userActivityLog extends BaseEntity {
  //C# name UserActivityLog
  String? UserId;
  DateTime? CheckInDate;
  DateTime? CheckOutDate;
  String? CheckInLocation;
  double? CheckinLatitude;
  double? CheckinLongitude;
  String? CheckOutLocation;
  double? CheckoutLatitude;
  double? CheckoutLongitude;
  String? ReferenceId;
  String? TaskCategoryId;
  String? Comments;
  int? Type;

  userActivityLog();

  @override
  Map<String, dynamic> toJson() => _$userActivityLogToJson(this);

  factory userActivityLog.fromJson(Map<String, dynamic> json) =>
      _$userActivityLogFromJson(json);
}

@JsonSerializable() // not available in C#
class TaskStatusDropDownModel {
  String? TaskStatusId;
  String? Name;
  int? Order;
  String? ParentName;
  String? Id;

  TaskStatusDropDownModel();

  Map<String, dynamic> toJson() => _$TaskStatusDropDownModelToJson(this);

  factory TaskStatusDropDownModel.fromJson(Map<String, dynamic> json) =>
      _$TaskStatusDropDownModelFromJson(json);
}

@JsonSerializable() //OrderNoList same name c#
class OrderNoList {
  String? Id;
  String? OrderNo;
  String? Name;
  String? EntityName;
  String? SearchCompanyName;
  String? ProductLineId;
  String? CategoryId;
  String? SubCategoryId;
  double? TotalAmount;
  double? DueAmount;
  double? SubTotal;
  DateTime? OrderDate;
  DateTime? CustomerName;
  String? FullAddress;
  String? OrderNoOnly;

  OrderNoList();

  Map<String, dynamic> toJson() => _$OrderNoListToJson(this);

  factory OrderNoList.fromJson(Map<String, dynamic> json) =>
      _$OrderNoListFromJson(json);
}

@JsonSerializable() //same name  supportTicketSeacrh in c#
class SupportTicketSearch extends DataTableSearch {
  String? CompanyName;
  String? ClientId;
  String? OrderNo;
  String? Category;
  String? Status;
  DateTime? FromDate;
  DateTime? ToDate;
  String? BranchId;
  String? ProcessStatus;
  String? ProductCategory;
  String? ContactNo;
  String? AssignTo;
  String? Priority;
  int? Days;
  String? RegisterBy;
  List<ViewAdditinalFieldDetails>? AdditionalField;
  bool? IsFromMobileAPP;
  String? CommonSearch;
  String? ComplaintNo;
  String? OrderId;
  String? OrderType;
  bool? IsCustomer;
  String? customerTenantId;
  String? ExternalUserCreatedBy;
  String? RequestedBy;
  String? Description;
  String? RealProductCategory;
  DateTime? ServiceDate;

  SupportTicketSearch();

  factory SupportTicketSearch.fromJson(Map<String, dynamic> json) =>
      _$SupportTicketSearchFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SupportTicketSearchToJson(this);
}

@JsonSerializable() // SupportTicketList same name c#
class SupportTicketList extends DatatableCommon {
  String? Id;
  String? complaintNo;
  int? TicketNo;
  String? OrderPrefix;
  int? OrderNo;
  String? CompanyName;
  String? CompanyId;
  String? AssignTo;
  String? ContactName;
  String? ContactNo;
  String? ProductLineId;
  String? CategoryId;
  String? SubCategoryId;
  String? OrderId;
  String? PriorityId;
  String? Priority;
  String? Process;
  String? Address;
  String? Zipcode;
  DateTime? CreatedDate;
  DateTime? AssignOn;
  String? ColorCode;
  int? DaysBetween;
  String? TicketCategoryName;
  String? TicketStatusName;
  String? SearchCompanyName;
  String? TicketPrefix;
  String? CreatedUser;
  String? AssignUser;
  String? SDate;
  String? TicketPrefixNo;
  String? OrderPrefixNo;
  String? TicketDate;
  String? CreatedBy;
  String? EntityId;
  String? ProductVariant;
  String? Description;
  String? FullAddress;
  String? StateName;
  String? CityName;
  String? CountryName;
  String? DistrictName;
  String? Status;
  String? ProductLineName;
  String? ProductCategoryName;
  String? ProductSubCategoryName;
  String? RequestedBy;
  DateTime? CloseDate;
  DateTime? ServiceDate;
  int? NotesCount;
  bool? IsExternalTicket;
  int? IsApprovalPending;

  SupportTicketList();

  factory SupportTicketList.fromJson(Map<String, dynamic> json) =>
      _$SupportTicketListFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SupportTicketListToJson(this);
}

@JsonSerializable() // SupportTicketModel same name C#
class SupportTicketModel {
  String? Id;
  int? TicketNo;
  String? TicketPrefix;
  String? BranchId;
  String? OrderId;
  String? CompanyId;
  String? ContactNo;
  String? Country;
  String? State;
  String? City;
  String? ComplaintSubCategory;
  String? District;
  String? Taluka;
  String? Address1;
  String? Address2;
  String? Zipcode;
  String? ProductLineId;
  String? Status;
  String? Category;
  String? BusinessId;
  String? Description;
  String? OrderNo;
  String? ProductCategory;
  String? SubProductCategory;
  String? AssignTo;
  String? ProductVariantId;
  String? SerialNo;
  String? Priority;
  String? ErrorMessageId;
  String? OrderPrefix;
  String? ComplaintCustomerName;
  String? ComplaintContactNo;
  String? ComplaintZipcode;
  String? ComplaintState;
  String? ComplaintCity;
  String? ComplaintAddress1;
  String? ComplaintAddress2;
  String? ProductLine;
  String? ProductVariant;
  String? ErrorMessage;
  String? TicketPrefixNo;
  String? OrderPrefixNo;
  String? BusinessName;
  String? CustomerCode;
  String? ContactName;
  String? ContactNumber;
  String? EmailId;
  String? PANNo;
  String? GSTNumber;
  String? ProductSubCategory;
  String? CompanyName;
  String? CityName;
  String? SearchCompanyName;
  String? SearchOrderNo;
  String? RequestedBy;
  String? ProductName;
  DateTime? ServiceDate;
  int? IsApprovalPending;
  String? TerritoryId;
  String? DealerId;
  String? OrderType;
  bool? IsStore;
  List<ComplaintCategoryListVM>? ComplaintCategoryList;
  List<assignToList>? AssignToList;
  LastApprovalDetailsModel? LastApprovalDetails;
  DateTime? CloseDate;
  String? EmailAddress;

  SupportTicketModel();

  factory SupportTicketModel.fromJson(Map<String, dynamic> json) =>
      _$SupportTicketModelFromJson(json);

  Map<String, dynamic> toJson() => _$SupportTicketModelToJson(this);
}

@JsonSerializable() // C# => ComplaintCategoryList
class ComplaintCategoryListVM {
  String? ComplaintCategoryId;

  ComplaintCategoryListVM();

  factory ComplaintCategoryListVM.fromJson(Map<String, dynamic> json) =>
      _$ComplaintCategoryListVMFromJson(json);

  Map<String, dynamic> toJson() => _$ComplaintCategoryListVMToJson(this);
}

@JsonSerializable() // C# => AssignToList
class assignToList {
  String? AssignToId;

  assignToList();

  factory assignToList.fromJson(Map<String, dynamic> json) =>
      _$assignToListFromJson(json);

  Map<String, dynamic> toJson() => _$assignToListToJson(this);
}

@JsonSerializable() // C# => LastApprovalDetails
class LastApprovalDetailsModel {
  bool? IsApprovalPending;
  String? ApprovalBy;
  String? ApprovalFrom;
  bool? ApprovalStatus;
  String? ApprovedDate;
  bool? ChangeOrderApproval;

  LastApprovalDetailsModel();

  factory LastApprovalDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$LastApprovalDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$LastApprovalDetailsModelToJson(this);
}

@JsonSerializable() // UserListComplaint same name C#
class CommonIdNamePair {
  bool? IsActive;
  String? Id;
  String? Name;

  CommonIdNamePair();

  factory CommonIdNamePair.fromJson(Map<String, dynamic> json) =>
      _$CommonIdNamePairFromJson(json);

  Map<String, dynamic> toJson() => _$CommonIdNamePairToJson(this);
}

@JsonSerializable() //Not in C# used for getorderno in edit case
class ComplaintOrder {
  String? Address1;
  String? Address2;
  String? City;
  String? CompanyId;
  String? CompanyName;
  String? ContactName;
  String? ContactNo;
  String? Country;
  String? District;
  String? EntityName;
  String? OrderId;
  String? ProductLineId;
  String? State;
  String? Taluka;
  String? Zipcode;
  String? get Id => OrderId;
  String? OrderNo;

  String? get Name => OrderNo;

  ComplaintOrder();

  factory ComplaintOrder.fromJson(Map<String, dynamic> json) =>
      _$ComplaintOrderFromJson(json);

  Map<String, dynamic> toJson() => _$ComplaintOrderToJson(this);
}

@JsonSerializable() //ProductCategoryList same name in C#
class ProductCategoryList {
  String? Id;
  String? ProductLineId;
  String? ParentCategoryId;
  String? Code;
  String? Name;
  String? Description;
  String? ProductLine;
  String? ParentCategory;
  String? ProductCategoryPrefixNo;
  int? ProductCategoryNo;
  List<productAttributeField>? ProductAttributeField;
  List<String?>? ProductLineList;

  ProductCategoryList();

  factory ProductCategoryList.fromJson(Map<String, dynamic> json) =>
      _$ProductCategoryListFromJson(json);

  Map<String, dynamic> toJson() => _$ProductCategoryListToJson(this);
}

@JsonSerializable() //C# => ProductAttributeField
class productAttributeField extends BaseEntity {
  String? FieldName;
  productAttributeType? ProductAttributeType;
  String? ProductCategoryId;
  String? PredefinedValue;

  productAttributeField();

  factory productAttributeField.fromJson(Map<String, dynamic> json) =>
      _$productAttributeFieldFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$productAttributeFieldToJson(this);
}

// C# => ProductAttributeType
enum productAttributeType {
  TextBox(1),
  DropDown(2),
  CheckBox(3);

  const productAttributeType(this.value);
  final num value;
}

@JsonSerializable() // not found in C#
class ProductVariantList {
  String? ProductId;
  String? ProductCategoryId;
  String? ProductAttributeVariantId;
  String? ProductName;
  String? Name;
  String? ProductCategoryName;
  String? Specifiction;
  String? SpecifictionWithoutMake;
  String? MakeId;
  double? Price;
  String? TAxPercentage;
  String? ProductCode;
  String? VariantCode;
  String? ProductVariantId;
  String? UnitOfMeasurement;
  String? UnitOfMeasurementString;
  String? Description;
  double? ProductRate;
  String? HSNCode;
  String? ApplicableUomList;
  String? ProductNamewithSpecification;
  ProductVariantList();
  factory ProductVariantList.fromJson(Map<String, dynamic> json) =>
      _$ProductVariantListFromJson(json);
  Map<String, dynamic> toJson() => _$ProductVariantListToJson(this);
}

@JsonSerializable() // C# => ComplaintSubCategory
class complaintSubCategory {
  String? get Id => ID;
  String? ID;
  String? Name;

  complaintSubCategory();
  factory complaintSubCategory.fromJson(Map<String, dynamic> json) =>
      _$complaintSubCategoryFromJson(json);

  Map<String, dynamic> toJson() => _$complaintSubCategoryToJson(this);
}

@JsonSerializable() // C#=> SupportTicket but added some extra for convertion purpose
class supportTicket extends BaseEntity {
  int? TicketNo;
  String? TicketPrefix;
  String? BranchId;
  String? OrderId;
  String? CompanyId;
  String? ContactNo;
  String? Country;
  String? CompanyName;
  String? ProductName;
  String? ProductSubCategory;
  String? TicketPrefixNo;
  String? State;
  String? City;
  String? District;
  String? Taluka;
  String? Address1;
  String? Address2;
  String? Zipcode;
  String? ProductLineId;
  String? Status;
  String? Category;
  String? ComplaintSubCategory;
  String? BusinessId;
  String? Description;
  String? OrderNo;
  String? ProductCategory;
  String? SubProductCategory;
  String? AssignTo;
  String? ProductVariantId;
  String? SerialNo;
  String? Priority;
  String? ErrorMessageId;
  DateTime? ServiceDate;
  String? RequestedBy;
  String? TerritoryId;

  entity? Entity;
  branch? Branch;

  String? StatusName;
  String? CityName;
  String? ProductVariant;

  List<additionalFieldAnswer>? AdditionalFieldAnswer;
  List<complaintCategory>? ComplaintCategory;

  String? DealerId;
  bool? IsExternalTicket;
  String? ExternalUserCreatedBy;
  DateTime? CloseDate;
  String? ContactNumber;
  String? EmailAddress;
  List<supportTicketAssignees>? SupportTicketAssignees;
  List<assignToList>? AssignToList;
  List<ComplaintCategoryListVM>? ComplaintCategoryList;
  LastApprovalDetailsModel? LastApprovalDetails;
  String? OrderType;
  String? ContactName;

  supportTicket();

  factory supportTicket.fromJson(Map<String, dynamic> json) =>
      _$supportTicketFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$supportTicketToJson(this);
}

@JsonSerializable(explicitToJson: true) // C# => AdditionalFieldAnswer
class additionalFieldAnswer extends BaseEntity {
  String? AdditionalFieldId;
  String? Answer;
  String? ReferenceId;
  additionalField? AdditionalField;
  String? AdditionalFieldName;

  additionalFieldAnswer();

  factory additionalFieldAnswer.fromJson(Map<String, dynamic> json) =>
      _$additionalFieldAnswerFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$additionalFieldAnswerToJson(this);
}

@JsonSerializable() // C# => AdditionalField
class additionalField extends BaseEntity {
  //same name additionalField in c#
  String? FieldName;
  String? FieldType;
  String? OptionalValue;
  String? FieldFor;
  String? ProductLineId;
  int? Order;
  additionalFieldType? AdditionalFieldType;
  String? GroupId;
  bool? IsMandatory;
  String? TenantId;
  bool? IsReadOnly;
  String? CustomerCategoryId;
  String? CustomerSubCategoryId;
  String? GroupNameId;
  List<DropdownList>? CategoryList;
  List<IDValuePair>? SubCategoryList;
  additionalField();

  factory additionalField.fromJson(Map<String, dynamic> json) =>
      _$additionalFieldFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$additionalFieldToJson(this);
}

@JsonSerializable() // C# => ComplaintCategory
class complaintCategory extends BaseEntity {
  String? SupportTicketId;
  String? ComplaintCategoryId;
  supportTicket? SupportTicket;
  complaintCategory();
  factory complaintCategory.fromJson(Map<String, dynamic> json) =>
      _$complaintCategoryFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$complaintCategoryToJson(this);
}

@JsonSerializable() // C# => SupportTicketAssignees
class supportTicketAssignees extends BaseEntity {
  String? AssignTo;
  String? ReferenceId;
  supportTicket? SupportTicket;
  supportTicketAssignees();
  factory supportTicketAssignees.fromJson(Map<String, dynamic> json) =>
      _$supportTicketAssigneesFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$supportTicketAssigneesToJson(this);
}

@JsonSerializable(explicitToJson: true) // C# => Entity
class entityWOProductline extends BaseEntity {
  String? EntityName;
  String? EntityCode;
  String? RegistrationNo;
  String? Address1;
  String? Address2;
  String? Zipcode;
  String? City;
  String? CityName;
  String? State;
  String? District;
  String? Taluka;
  String? Country;
  String? ContactName;
  String? ContactNo;
  String? AlternateNo;
  String? TaxNo;
  String? EntityType;
  String? EmailId;
  int? EntityNo;
  bool? MSME;
  int? Rating;
  String? BranchId;
  bool? IsManufacture;
  bool? IsLead;
  String? SourceBy;
  String? Description;
  String? AccountManagerId;
  String? CustomerType;
  int? Salutation;
  List<String>? BranchList;
  List<String>? ProductCategoryList;
  String? SalesCommissionId;
  bool? IsAutogenerateCode;
  String? UserId;
  bool? IsRegisteredCustomer;
  List<String>? TerritoryList;
  // String? ProductCategories; ..commented due to C# line is commented on 18-7
  String? InvoiceDue;
  double? CreditLimit;
  String? ShortName;
  String? FullAddress;
  address? Address;
  salesCommission? SalesCommission;
  String? ParentAccountId;
  // List<EntityProductLines>? ProductLines;
  // List<EntityAssignees>? AssociatedUserList;
  // List<BankDetails>? BankDetail;
  String? CustomerCategoryId;
  String? CustomerSubCategoryId;
  String? ProductVariantId;
  bool? IsActive;
  bool? IsTender;
  bool? ISKEYCustomer;
  bool? IsCustomerRegistration;
  bool? ApprovalStatus;
  String? EntityReferenceId;
  String? EntityRegistrationId;
  String? CustomerTenantId;
  String? ParentId;
  String? OrderId;
  String? OrderType;
  List<String>? VendorType;
  String? LocationId;
  bool? IsCompany;
  String? DealerCompanyId;
  String? GroupNameId;
  bool? IsJobWork;
  String? ProductLineId;
  List<String>? ProductLineIdList;
  String? AccountingSoftwareNo;
  String? EntityFullCode;
  String? DeactivateReason;
  entityWOProductline();

  factory entityWOProductline.fromJson(Map<String, dynamic> json) =>
      _$entityWOProductlineFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$entityWOProductlineToJson(this);
}

@JsonSerializable(explicitToJson: true) // C# => Not exists
class entity extends entityWOProductline {
  List<EntityProductLines>? ProductLines;
  // List<EntityAssignees>? AssociatedUserList;
  // List<BankDetails>? BankDetail;

  entity();

  factory entity.fromJson(Map<String, dynamic> json) => _$entityFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$entityToJson(this);
}

@JsonSerializable() // C# => Branch
class branch extends BaseEntity {
  String? BranchName;
  String? BranchAddress;
  String? Zipcode;
  String? VatNo;
  String? GSTINNo;
  String? City;
  String? State;
  String? Country;
  String? ContactName;
  String? PhoneNumber;
  String? BranchCode;
  String? RegistrationNumber;
  OptionType? Type;
  bool? IsHO;
  bool? IsBillingCompany;
  bool? IsGSTEnable;
  String? LocationSchemeId;
  bool? IsDefault;
  String? TimeZoneId;
  String? CurrencyID;
  String? BranchWebSite;
  String? BranchEmailId;
  String? TenantId;
  List<ScreenRights>? Modules;
  List<NumberFormatBM>? Number;
  branch();
  factory branch.fromJson(Map<String, dynamic> json) => _$branchFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$branchToJson(this);
}

enum OptionType {
  Branch(1),
  Franchisee(2);

  const OptionType(this.value);

  final num value;
}

@JsonSerializable() // C# => Address
class address extends BaseEntity {
  String? AddressType;
  String? AddressLine1;
  String? AddressLine2;
  String? City;
  String? State;
  String? Country;
  String? District;
  String? Taluka;
  String? ZipCode;
  String? ReferenceId;
  String? ConsigneeId;
  String? ConsigneeName;
  String? GSTNumber;
  String? ContactNo;
  address();
  factory address.fromJson(Map<String, dynamic> json) =>
      _$addressFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$addressToJson(this);
}

@JsonSerializable() //C# => SalesCommission
class salesCommission extends BaseEntity {
  String? Name;
  String? TenantId;
  bool? IsDefaultForCustomer;
  bool? IsDefaultForDealer;
  bool? IsDefaultForUser;
  bool? IsFullPaymentRelease;
  int? PaymentReleaseDuration;
  String? PaymentReleaseDurationType;
  List<commissionStructure>? CommissionStructure;
  salesCommission();
  factory salesCommission.fromJson(Map<String, dynamic> json) =>
      _$salesCommissionFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$salesCommissionToJson(this);
}

@JsonSerializable() // C# => CommissionStructure
class commissionStructure extends BaseEntity {
  String? SalesCommissionId;
  CommissionType? CommissionBasedOn;
  CommissionCriteriaType? CommissionOn;
  salesCommission? SalesCommission;
  String? CommissionBasedOnName;
  String? CommissionOnName;
  String? ProductCategoryName;
  List<commissionStructureProduct>? CommissionStructureProduct;
  List<commissionStructureProductCategory>? CommissionStructureProductCategory;
  List<commissionStructureDetails>? CommissionStructureDetails;
  commissionStructure();
  factory commissionStructure.fromJson(Map<String, dynamic> json) =>
      _$commissionStructureFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$commissionStructureToJson(this);
}

@JsonSerializable() // C# => CommissionStructureProduct
class commissionStructureProduct extends BaseEntity {
  String? CommissionStructureId;
  String? ProductId;
  commissionStructure? CommissionStructure;
  commissionStructureProduct();
  factory commissionStructureProduct.fromJson(Map<String, dynamic> json) =>
      _$commissionStructureProductFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$commissionStructureProductToJson(this);
}

@JsonSerializable() // C# => CommissionStructureProductCategory
class commissionStructureProductCategory extends BaseEntity {
  String? CommissionStructureId;
  String? ProductCategoryId;
  commissionStructure? CommissionStructure;
  commissionStructureProductCategory();
  factory commissionStructureProductCategory.fromJson(
          Map<String, dynamic> json) =>
      _$commissionStructureProductCategoryFromJson(json);
  @override
  Map<String, dynamic> toJson() =>
      _$commissionStructureProductCategoryToJson(this);
}

@JsonSerializable() // C# => CommissionStructureDetails
class commissionStructureDetails extends BaseEntity {
  String? CommissionStructureId;
  double? FromLimit;
  double? ToLimit;
  String? TypeOfAmount;
  double? Amount;
  AmountAppliedOnType? AmountAppliedOn;

  commissionStructure? CommissionStructure;

  commissionStructureDetails();

  factory commissionStructureDetails.fromJson(Map<String, dynamic> json) =>
      _$commissionStructureDetailsFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$commissionStructureDetailsToJson(this);
}

@JsonSerializable(explicitToJson: true) // same name EntityProductLines C#
class EntityProductLines extends BaseEntity {
  String? EntityId;
  String? ProductLineId;
  EntityProductLines();
  factory EntityProductLines.fromJson(Map<String, dynamic> json) =>
      _$EntityProductLinesFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$EntityProductLinesToJson(this);
}

@JsonSerializable() // same name as C#
class EntityAssignees extends BaseEntity {
  String? EntityId;
  String? UserId;
  EntityAssignees();
  factory EntityAssignees.fromJson(Map<String, dynamic> json) =>
      _$EntityAssigneesFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$EntityAssigneesToJson(this);
}

@JsonSerializable() // same name as C#
class BankDetails extends BaseEntity {
  String? BankName;
  String? BranchName;
  String? AccountNo;
  String? AccountType;
  String? IFSCCode;
  String? ReferenceId;
  String? AccountName;
  BankDetails();
  factory BankDetails.fromJson(Map<String, dynamic> json) =>
      _$BankDetailsFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$BankDetailsToJson(this);
}

@JsonSerializable() // same name as C#
class ScreenRights {
  String? ScreenRightsId;
  String? Name;
  String? ScreenId;
  String? ModuleId;
  String? RightCode;
  bool? IsDelete;
  String? BranchId;
  String? TenantId;
  ScreenRights();
  factory ScreenRights.fromJson(Map<String, dynamic> json) =>
      _$ScreenRightsFromJson(json);

  Map<String, dynamic> toJson() => _$ScreenRightsToJson(this);
}

// @JsonSerializable()
// class ApplicationUser {
//   String? FirstName;
//   String? LastName;
//   String? EmailSignature;
//   bool? IsActive;
//   String? BusinessID;
//   String? OTP;
//   bool? IsDelete;
//   String? CreatedBy;
//   DateTime? CreatedDate;
//   String? UpdatedBy;
//   DateTime? UpdatedDate;
//   String? EmpNo;
//   DateTime? DOB;
//   business? Business;
//   String? Address;
//   int? TrackingTimeLimit;
//   bool? IsUserTrackingEnable;
//   LoginUserType? UserType;
//   String? EntityID;
//   bool? IsNotAssignee;
//   bool? ReqResetPassword;
//   //  String Role;
//   DateTime? NextKRADate;
//   String? TenantId;
//   tenant? Tenant;
//   String? DisplayUserName;
//   String? SalesCommissionId;
//   salesCommission? SalesCommission;
//   ApplicationUser();
//   factory ApplicationUser.fromJson(Map<String, dynamic> json) =>
//       _$ApplicationUserFromJson(json);
//   @override
//   Map<String, dynamic> toJson() => _$ApplicationUserToJson(this);
// }

@JsonSerializable() // same name as C#
class NumberFormatBM extends BaseEntity {
  String? Name;
  String? Prefix;
  int? StartingNo;
  String? BranchId;
  String? ProductLineId;
  String? CategoryId;
  String? SubCategoryId;
  int? NextNumber;
  //NextNumber contains current present month/year Next Number.
  int? Padding;
  bool? IsDisable;
  String? ResetOn;
  DateTime? NextResetDate;
  DateTime? LastResetOn;

  //  bool IsDelete;
  String? BranchLocationId;

  NumberFormatBM();

  factory NumberFormatBM.fromJson(Map<String, dynamic> json) =>
      _$NumberFormatBMFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$NumberFormatBMToJson(this);
}

@JsonSerializable() // same name as C#
class TicketResult {
  String? Id;
  String? TicketPrefix;
  int? TicketNo;
  String? TicketPrefixNo;
  String? ProductLineId;
  TicketResult();
  factory TicketResult.fromJson(Map<String, dynamic> json) =>
      _$TicketResultFromJson(json);
  Map<String, dynamic> toJson() => _$TicketResultToJson(this);
}

// same name as C#
enum CommissionType {
  Quantity(1),
  Amount(2),
  Customer(3);

  const CommissionType(this.value);
  final num value;
}

// same name as C#
enum CommissionCriteriaType {
  Total_With_TAX(1),
  Total_Without_TAX(2),
  Total_With_TAX_plus_Extra_Charge(3);

  const CommissionCriteriaType(this.value);

  final num value;
}

// same name as C#
enum AmountAppliedOnType {
  Total(1),
  Each(2);

  const AmountAppliedOnType(this.value);

  final num value;
}

// same name as C#
enum LoginUserType {
  Web_User(1),
  Mobile_User(2),
  Web_And_Mobile_User(3);

  const LoginUserType(this.value);

  final num value;
}

@JsonSerializable() //same name as in c#
class OrderComplaintList {
  String? OrderID;
  String? EntityID;
  String? OrderNo;
  String? CustomerName;
  String? Date;
  String? ProductName;
  String? FullAddress;
  String? ContactNo;
  String? ProductLineId;
  String? Country;
  String? State;
  String? City;
  String? District;
  String? Taluka;
  String? Address1;
  String? Address2;
  String? Zipcode;
  String? get Id => OrderID;
  String? get Name => OrderNo;
  OrderComplaintList();
  factory OrderComplaintList.fromJson(Map<String, dynamic> json) =>
      _$OrderComplaintListFromJson(json);

  Map<String, dynamic> toJson() => _$OrderComplaintListToJson(this);
}

@JsonSerializable(explicitToJson: true) // DocumentSearch same name as C#
class DocumentSearch {
  String? ReferenceId;
  String? PageType;
  String? ParentId;
  String? SearchValue;
  String? ProductLineId;
  String? DocumentTypeId;
  bool? IsInnerFolder;
  String? Type;
  String? TenantId;
  DocumentSearch();
  Map<String, dynamic> toJson() => _$DocumentSearchToJson(this);
  factory DocumentSearch.fromJson(Map<String, dynamic> json) =>
      _$DocumentSearchFromJson(json);
}

@JsonSerializable() // DPRList same name as C#
class DPRList extends DatatableCommon {
  String? Id;
  DateTime? Date;
  String? FilledBy;
  String? OrderNo;
  String? orderNoForMobile;
  String? CheckInLocation;
  String? CheckOutLocation;
  String? DateString;
  String? DateTimeString;
  double? CheckinLongitude;
  double? CheckoutLatitude;
  double? CheckinLatitude;
  double? CheckoutLongitude;
  DateTime? CheckInDate;
  DateTime? CheckOutDate;
  String? Comments;
  String? ProjectTitle;
  DPRList();
  @override
  Map<String, dynamic> toJson() => _$DPRListToJson(this);
  factory DPRList.fromJson(Map<String, dynamic> json) =>
      _$DPRListFromJson(json);
}

@JsonSerializable() // DPRSearch same name as C#
class DPRSearch extends DataTableSearch {
  DateTime? FromDate;
  DateTime? ToDate;
  String? FilledBy;
  String? OrderId;
  String? BranchId;
  List<ViewAdditinalFieldDetails>? AdditionalField;
  bool? IsFromMobileAPP;
  String? CommonSearch;
  String QuickSearch = '';

  DPRSearch();

  @override
  Map<String, dynamic> toJson() => _$DPRSearchToJson(this);

  factory DPRSearch.fromJson(Map<String, dynamic> json) =>
      _$DPRSearchFromJson(json);
}

@JsonSerializable() // UserList same name as C#
class UserList extends DatatableCommon {
  String? UserId;
  String? FirstName;
  String? LastName;
  String? PhoneNumber;
  String? Email;
  String? Address;
  String? UserName;
  String? Role;
  bool? IsActive;
  String? EmployeeNo;
  DateTime? CreatedDate;
  String? EmpNo;
  String? RoleID;
  String? Name;
  String? Id;
  String? TenantId;
  UserList();
  @override
  Map<String, dynamic> toJson() => _$UserListToJson(this);
  factory UserList.fromJson(Map<String, dynamic> json) =>
      _$UserListFromJson(json);
}

@JsonSerializable() // DPR same name as C#
class DPR extends BaseEntity {
  String? OrderId;
  String? FilledBy;
  DateTime? Date;
  String? Comments;
  String? NextDayPlanning;
  DateTime? CheckInDate;
  DateTime? CheckOutDate;
  String? CheckInLocation;
  String? CheckOutLocation;
  double? CheckinLatitude;
  double? CheckinLongitude;
  double? CheckoutLatitude;
  double? CheckoutLongitude;
  String? BranchId;
  String? OrderNo;
  bool? checkinfromMobile;
  List<DPROrderProcessList>? dPROrderProcessList;
  DPR();
  @override
  Map<String, dynamic> toJson() => _$DPRToJson(this);
  factory DPR.fromJson(Map<String, dynamic> json) => _$DPRFromJson(json);
}

@JsonSerializable() // DPRListForEdit same name as C#
class DPRListForEdit {
  String? Id;
  String? OrderId;
  DateTime? Date;
  String? FilledBy;
  String? OrderNo;
  String? CheckInLocation;
  String? CheckOutLocation;
  String? Comments;
  String? NextDayPlanning;
  double? CheckinLongitude;
  double? CheckoutLatitude;
  double? CheckinLatitude;
  double? CheckoutLongitude;
  DateTime? CheckInDate;
  DateTime? CheckOutDate;
  DPRListForEdit();
  Map<String, dynamic> toJson() => _$DPRListForEditToJson(this);
  factory DPRListForEdit.fromJson(Map<String, dynamic> json) =>
      _$DPRListForEditFromJson(json);
}

@JsonSerializable() // ProjectList same name as C#
class ProjectList extends DatatableCommon {
  String? Id;
  String? OrderNo;
  String? BusinessName;
  String? OrderPrefixNo;
  String? ContactNo;
  String? ContactName;
  String? City;
  String? ProductLineId;
  String? CategoryId;
  String? SubCategoryId;
  String? EntityId;
  String? Name;
  ProjectList();
  @override
  Map<String, dynamic> toJson() => _$ProjectListToJson(this);
  factory ProjectList.fromJson(Map<String, dynamic> json) =>
      _$ProjectListFromJson(json);
}

@JsonSerializable() // OrderNoSearch same name as C#
class OrderNoSearch extends DataTableSearch {
  String? OrderNo;
  String? OrderType;
  String? BranchId;
  String? Id;
  String? UserId;
  String? EntityId;
  String? ProductLineId;
  OrderNoSearch();
  @override
  Map<String, dynamic> toJson() => _$OrderNoSearchToJson(this);
  factory OrderNoSearch.fromJson(Map<String, dynamic> json) =>
      _$OrderNoSearchFromJson(json);
}

@JsonSerializable(explicitToJson: true) // ExpenseDetailsModel same name as C#
class ExpenseDetailsModel {
  String? Id;
  String? BranchId;
  double? Quantity;
  String? Reference;
  String? Description;
  String? CategoryName;
  String? PaymentTypeID;
  String? ExpenseName;
  double? Amount;
  String? HeadName;
  DateTime? ExpenseDate;
  DateTime? ApprovedDate;
  DateTime? BillDate;
  String? RequestedBy;
  double? ApprovedAmount;
  String? ApprovedBy;
  DateTime? ApproveDate;
  String? ApprovedComment;
  String? Comments;
  bool? Status;
  String? StatusName;
  String? FileName;
  String? OriginalFileName;
  String? OrderId;
  String? Project;
  String? ExpenseCategory;
  String? ExpenseCategoryId;
  String? ParentCategoryId;
  bool? IsSubmitted = false;
  bool? AllowSave;
  String? ExpenseLookupId;
  String? AccountHead;
  String? Rejectedby;
  double? Balance;
  double? Km;
  double? RatePerKm;
  String? CreatedBy;
  String? OrderName;
  String? TripName;
  String? TripId;
  String? ApprovedByName;
  String? BusinessId;
  String? RejectComment;
  String? PaymentTypeName;
  String? ExpenseAccountId;
  String? ExpenseAccountName;
  String? ApprovalObjectId;
  String? PaymentAccountId;
  String? PaymentAccountName;
  String? EmployeeId;
  double? LastApprovedAmount;
  String? ExpensePrefix;
  String? ParentCategoryName;
  String? CreatedByName;
  DateTime? CreatedDate;
  ExpenseDetailsModel();
  Map<String, dynamic> toJson() => _$ExpenseDetailsModelToJson(this);
  factory ExpenseDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$ExpenseDetailsModelFromJson(json);
}

@JsonSerializable() // same name as C#
class DocumentDetailsModal {
  String? Id;
  String? ReferenceId;
  String? UniqueDocumentName;
  String? DocumentName;
  String? DocumentTitle;
  String? DocumentType;
  String? src;

  DocumentDetailsModal();
  factory DocumentDetailsModal.fromJson(Map<String, dynamic> json) =>
      _$DocumentDetailsModalFromJson(json);
  Map<String, dynamic> toJson() => _$DocumentDetailsModalToJson(this);
}

@JsonSerializable() // same name as  C#
class ExpenseSearch extends DataTableSearch {
  String? ExpenseName;
  String? ExpenseCategory;
  String? ExpenseBy;
  DateTime? StartDate;
  DateTime? EndDate;
  String? ReferenceId;
  String? Type;
  int? Status;
  String? BranchId;
  String? AdvancePaymentUserId;
  String? Trip;
  String? ProjectsCustomerOrderId;
  String? AprrovalComment;
  String? CommonSearch;
  bool? IsFromMobileAPP;
  bool? PaymentStatus;
  String? ApprovalWorkFlowId;
  DateTime? ApproveFromDate;
  DateTime? ApproveToDate;
  String? ExpenseFor;
  String? ExpenseNo;
  ExpenseSearch();
  @override
  Map<String, dynamic> toJson() => _$ExpenseSearchToJson(this);
  factory ExpenseSearch.fromJson(Map<String, dynamic> json) =>
      _$ExpenseSearchFromJson(json);
}

@JsonSerializable() // same name as C#
class ExpenseViewModel extends DatatableCommon {
  String? Id;
  String? ExpenseName;
  double? Amount;
  String? HeadName;
  DateTime? EDate;
  String? RequestedBy;
  double? ApprovedAmount;
  double? TotalApprovedAmount;
  double? TotalRejectedAmount;
  double? TotalPaidAmount;
  double? TotalPendingAmount;
  String? ApprovedBy;
  DateTime? ApproveDate;
  bool? Status;
  String? FileName;
  String? OriginalFileName;
  String? OrderId;
  String? Project;
  String? ExpenseCategory;
  String? ParentCategory;
  String? Rejectedby;
  String? TripName;
  String? TripId;
  DateTime? CreatedDate;
  String? ProjectsCustomerOrderId;
  double? ExpenseTotal;
  String? PaymentMode;
  String? PaymentType;
  int? ImgCount;
  String? ApprovedComment;
  String? Comments;
  DateTime? NewExpenseDate;
  String? ExpenseDate;
  String? ApprovedDate;
  double? Balance;
  double? Quantity;
  String? CreatedBy;
  String? OrderName;
  String? CustomerOrderName;
  String? Description;
  bool? IsAuthorized;
  String? WorkFlowId;
  int? TotalApprovalCount;
  String? isExpenseStatusChange;
  String? IsApprovedByParent;
  String? StatusName;
  String? ReportingManagerId;
  String? CurrencySign;
  String? CurrencyName;
  double? SettledAmount;
  bool? PaymentStatus;
  DateTime? ApprovalDate;
  String? ApprovedDates;
  String? EmployeeId;
  String? ApprovalStatusHistory;
  String? ApprovedAmountHistory;
  String? Reference;
  double? TotalBalanceAmount;
  String? RejectedComment;
  String? SendBackComment;
  double? Km;
  double? RatePerKm;
  double? TotaSendBackAmount;
  String? ResubmmittedByNames;
  String? CreateDate;
  String? ExpenseType;
  String? ExpensePrefix;
  String? ProjectTitle;

  ExpenseViewModel();

  @override
  Map<String, dynamic> toJson() => _$ExpenseViewModelToJson(this);

  factory ExpenseViewModel.fromJson(Map<String, dynamic> json) =>
      _$ExpenseViewModelFromJson(json);
}

@JsonSerializable() // same name as C#
class AdvancePaymentAmount {
  double? ExpenseTotal;
  double? TotalApprovedAmount;
  double? TotalRejectedAmount;
  double? TotalPaidAmount;
  double? TotalPendingAmount;
  double? TotalBalanceAmount;
  int? ExpenseCount;
  AdvancePaymentAmount();
  Map<String, dynamic> toJson() => _$AdvancePaymentAmountToJson(this);
  factory AdvancePaymentAmount.fromJson(Map<String, dynamic> json) =>
      _$AdvancePaymentAmountFromJson(json);
}

@JsonSerializable() // not found in C# made for Expnse listing
class StatusTypeModel {
  String? get Id => ID;
  String? ID;
  String? Name;
  StatusTypeModel();
  Map<String, dynamic> toJson() => _$StatusTypeModelToJson(this);
  factory StatusTypeModel.fromJson(Map<String, dynamic> json) =>
      _$StatusTypeModelFromJson(json);
}

enum StatusType {
  Rejected(0),
  Approved(1),
  Pending(2),
  SentBack(3);

  const StatusType(this.value);
  final num value;
}

@JsonSerializable() // same name JobList in C#
class JobList extends DatatableCommon {
  String? Id;
  String? AssignTo;
  String? CreatedBy;
  DateTime? CreatedDate1;
  String? AssignToId;
  DateTime? JobDate;
  String? Task;
  double? TaskTime;
  String? OrderType;
  int? ImageCount;
  String? CheckInLocation;
  String? CheckOutLocation;
  String? Comments;
  String? TaskCategory;
  DateTime? CheckIn;
  DateTime? CheckOut;
  String? UserComments;
  String? OrderPrefix;
  String? CompanyName;
  String? CustomerName;
  String? ContactNo;
  String? CustomerAddress;
  String? ReferenceId;
  String? SurveyId;
  String? Status;
  String? StatusName;
  String? JDate;
  String? CompAddress;
  String? ContactName;
  int? FeedBackCount;
  String? TemplateId;
  double? CheckinLatitude;
  double? CheckinLongitude;
  double? CheckoutLatitude;
  double? CheckoutLongitude;
  bool? IsDelete;
  bool? IsTeam;
  DateTime? EndDate;
  String? OrderProcessId;
  int? HistoryCount;
  String? WBS;
  String? TaskPriority;
  JobList();
  @override
  Map<String, dynamic> toJson() => _$JobListToJson(this);
  factory JobList.fromJson(Map<String, dynamic> json) =>
      _$JobListFromJson(json);
}

@JsonSerializable() // same name JobSearch in C#
class JobSearch extends DataTableSearch {
  String? UserId;
  String? AssignBy;
  String? TaskCategoryId;
  // List<String?> UserId;
  DateTime? FromDate;
  DateTime? ToDate;
  String? Status;
  bool? IsFromMobileAPP;
  String? CommonSearch;
  DateTime? CompletedDate;
  String? CustomerName;
  String? OrderType;
  bool? OverDue;
  // object OrderNumber;
  // String? BranchId;
  bool? IsTeam;
  bool? Delayed;
  String? KBranchId;
  JobSearch();
  @override
  Map<String, dynamic> toJson() => _$JobSearchToJson(this);
  factory JobSearch.fromJson(Map<String, dynamic> json) =>
      _$JobSearchFromJson(json);
}

@JsonSerializable() // not found in C# but its used it in GetJobStatusData C# method
class TaskStatusViewModel {
  String? Id;
  bool? IsDisable;
  String? JobStatusId;
  String? Name;
  int? Order;
  TaskStatusViewModel();
  Map<String, dynamic> toJson() => _$TaskStatusViewModelToJson(this);
  factory TaskStatusViewModel.fromJson(Map<String, dynamic> json) =>
      _$TaskStatusViewModelFromJson(json);
}

@JsonSerializable() // same name TaskSearch in C#
class TaskSearch extends DataTableSearch {
  String? ReferenceId;
  String? LeadId;
  String? QuoteId;
  String? CustomerId;
  String? ConvertLeadId;
  String? ConvertQuoteId;
  String? ConvertCOId;
  String? TaskCategoryId;
  String? TenderId;
  String? AssignTo;
  String? Status;
  String? PageType;
  String? ProcessStatusId;
  TaskSearch();
  @override
  Map<String, dynamic> toJson() => _$TaskSearchToJson(this);
  factory TaskSearch.fromJson(Map<String, dynamic> json) =>
      _$TaskSearchFromJson(json);
}

@JsonSerializable() // C# =>  TaskList
class TaskListModel extends DatatableCommon {
  String? Id;
  String? AssignTo;
  String? TaskCategoryId;
  String? ReferenceId;
  String? AssignToName;
  DateTime? Date;
  DateTime? StartDate;
  DateTime? EndDate;
  double? TaskTime;
  String? TaskDescription;
  String? Status;
  String? StatusName;
  String? AMCServiceId;
  bool? IsTeam;
  String? TeamId;
  double? CheckinLatitude;
  double? CheckinLongitude;
  double? CheckoutLatitude;
  double? CheckoutLongitude;
  String? CustomerName;
  String? EntityName;
  String? UserComments;
  String? Comments;
  String? OrderType;
  String? OrderPrefix;
  int? OrderNo;
  List<String?>? AssignToList;
  List<AssignList>? AssignData;
  String? DateStr;
  String? ProcessStatusId;
  String? TaskCategory;
  DateTime? CheckIn;
  DateTime? CheckOut;
  String? CheckInLocation;
  String? CheckOutLocation;
  String? CompAddress;
  String? ContactName;
  String? ContactNo;
  String? ProductLineId;
  String? PageType;
  String? EmailId;
  String? SurveyId;
  String? CreatedBy;
  DateTime? CreatedDate1;
  DateTime? CreatedDate;
  String? AssignToId;
  DateTime? JobDate;
  String? Task;
  String? CompanyName;
  String? CustomerAddress;
  String? JDate;
  int? FeedBackCount;
  DateTime? OrderDate;
  String? ComplaintOrderNo;
  String? AlternateNo;
  String? ProductLineName;
  String? CategoryName;
  String? SubCategoryName;
  bool? IsGeoLocationAvailable;
  List<jobSurveyDetails>? JobSurveyDetails;
  List<AdditionalFieldGroupModel>? AdditionalFieldData;
  String? ProcessStatusName;
  int? HistoryCount;
  String? CreatedById;
  String? WBS;
  String? QcInspectionId;
  String? VariantName;
  double? InspectionQty;
  double? PassedQty;
  double? FailedQty;
  bool? IsFromMobileAPP;
  bool? IsActivity = true;
  bool? IsABreak;
  bool? IsCheckIn;
  String? DiffCheckInOutInMinutes;
  String? TaskPriority;
  Duration? get Differece {
    Duration? diff;
    diff = DiffCheckInOutInMinutes?.parseDuration();
    if (CheckIn != null && CheckOut != null) {
      diff = CheckOut!.difference(CheckIn!);
    }
    return diff;
  }

  DateTime? CompareDate;
  String? CategoryId;
  String? SubCategoryId;
  String? TimeSheetId;
  String? CreatedByName;
  int? JobSurveyCount;
  TaskListModel();
  @override
  Map<String, dynamic> toJson() => _$TaskListModelToJson(this);
  factory TaskListModel.fromJson(Map<String, dynamic> json) =>
      _$TaskListModelFromJson(json);
}

@JsonSerializable() // C# =>  TaskList
class TaskCommentsViewModal {
  String? TaskId;
  String? StatusId;
  DateTime? UpdatedDate;
  String? Status;
  String? Comments;
  String? UserName;
  String? UpdatedDatetring;
  TaskCommentsViewModal();
  
  Map<String, dynamic> toJson() => _$TaskCommentsViewModalToJson(this);
  factory TaskCommentsViewModal.fromJson(Map<String, dynamic> json) =>
      _$TaskCommentsViewModalFromJson(json);
}

@JsonSerializable() // C# =>  TaskList
class TaskScheduleViewModal {
  String? ProcessStatusId;
  DateTime? Date;
  double? Target;
  String? PortionId;
  String? ReferenceId;
  double? ActualTarget;
  String? Location;
  String? Day;
  String? Remark;
  String? UOM;
  String? Id;
  bool? IsDelete;
  String? CreatedBy;
  DateTime? CreatedDate;
  String? UpdatedBy;
  DateTime? UpdatedDate;
  String? CreatedByUser;
  String? UpdatedByUser;
  TaskScheduleViewModal();
  @override
  Map<String, dynamic> toJson() => _$TaskScheduleViewModalToJson(this);
  factory TaskScheduleViewModal.fromJson(Map<String, dynamic> json) =>
      _$TaskScheduleViewModalFromJson(json);
}

@JsonSerializable() // C# =>  TaskList
class ScheduleViewModal {
  String? ReferenceId;
  String? ProcessStatusId;
  double? ActualTarget;
  DateTime? TaskDate;
  String? Remark;
  String? UserId;
  String? UOM;
  double? Target;
  ScheduleViewModal();
  
  Map<String, dynamic> toJson() => _$ScheduleViewModalToJson(this);
  factory ScheduleViewModal.fromJson(Map<String, dynamic> json) =>
      _$ScheduleViewModalFromJson(json);
}

@JsonSerializable() // same name AssignList in C#
class AssignList {
  String? Id;
  String? UserName;
  String? ReferenceId;
  String? AssignTo;
  AssignList();
  Map<String, dynamic> toJson() => _$AssignListToJson(this);
  factory AssignList.fromJson(Map<String, dynamic> json) =>
      _$AssignListFromJson(json);
}

@JsonSerializable(explicitToJson: true) // C# => JobSurveyDetails
class jobSurveyDetails {
  String? Id;
  String? SurveyName;
  String? Description;
  jobSurveyDetails();
  Map<String, dynamic> toJson() => _$jobSurveyDetailsToJson(this);
  factory jobSurveyDetails.fromJson(Map<String, dynamic> json) =>
      _$jobSurveyDetailsFromJson(json);
}

@JsonSerializable() // same name CreateTaskModel in C#
class CreateTaskModel {
  String? Id;
  String? Role;
  String? StatusId;
  String? NewStatus;
  int? FeedBackCount;
  int? JobSurveyCount;
  List<String> TaskIds = [];
  CreateTaskModel();
  Map<String, dynamic> toJson() => _$CreateTaskModelToJson(this);
  factory CreateTaskModel.fromJson(Map<String, dynamic> json) =>
      _$CreateTaskModelFromJson(json);
}

@JsonSerializable(explicitToJson: true) // C# same name Task
class Task extends BaseEntity {
  String? AssignBy;
  String? AssignTo;
  DateTime? StartDate;
  DateTime? EndDate;
  double? TaskTime;
  String? TaskDescription;
  String? Status;
  String? TaskCategoryId;
  String? ReferenceId;
  String? BusinessId;
  String? ProcessStatusId;
  String? AMCServiceId;
  String? TenantId;
  DateTime? CheckIn;
  DateTime? CheckOut;
  String? CheckInLocation;
  String? CheckOutLocation;
  double? CheckinLatitude;
  double? CheckinLongitude;
  double? CheckoutLatitude;
  double? CheckoutLongitude;
  String? UserComments;
  bool? IsTeam;
  String? TeamId;
  String? PortionId;
  String? Location;
  String? ParentTaskId;
  String? Comments;
  List<String>? AssignToList;
  String? Duration;
  String? StatusName;
  bool? IsAMC;
  bool?
      IsLead; //This flag will be true when validating Next activity Task is from Lead
  bool? IsFromMobileAPP;
  String? ObjectType;
  String? ModuleStatusId;
  String? QcInspectionId;
  String? OrderNo;
  String? TimeSheetId;
  String? TaskPriorityId;
  Task();
  @override
  Map<String, dynamic> toJson() => _$TaskToJson(this);
  factory Task.fromJson(Map<String, dynamic> json) => _$TaskFromJson(json);
}

@JsonSerializable(explicitToJson: true) // same name SurveyInformation in C#
class SurveyInformation {
  String? SurveyId;
  String? SurveyName;
  List<QuestionDetails>? QuestionList;
  List<GroupDetails>? GroupList;
  bool? QcInspectionRequired;
  String? QcInspectionProduct;
  String? QcInspectionId;
  double? InspectionQty;
  double? PassedQty;
  double? FailedQty;
  SurveyInformation();
  Map<String, dynamic> toJson() => _$SurveyInformationToJson(this);
  factory SurveyInformation.fromJson(Map<String, dynamic> json) =>
      _$SurveyInformationFromJson(json);
}

@JsonSerializable() // same name as SurveyInformation in C#
class QuestionDetails {
  String? Id;
  String? SurveyId;
  String? SurveyName;
  String? SurveyDesc;
  String? SurveyToDesc;
  String? SurveyToId;
  String? QuestionId;
  String? QuestionText;
  int? QuestionType; //its value is enum
  String? GroupName;
  String? QuestionTypeName;
  String? Answer;
  bool? IsSubmited;
  bool? IsRequired;
  bool? IsTable;
  String? Options;
  String? QuestionDesc;
  String? GroupParentId;
  int? OrderNo;
  String? DefaultValues;
  int? TotalTableRows;
  int? GroupOrder;
  int? QuestionNo;
  String? SubmittedId;
  String? ReferenceId;
  List<documentList>? DocumentList;
  List<Document>? Documents;
  bool? IsMandatory;
  bool? IsShowOn;
  bool? get fixedShowOn => IsShowOn;
  String? DependentQuestionId;
  String? DependentQuestionAnswers;
  String? Description;
  String? Template;
  int? FormType;
  String? AdditionalField;
  List<QuestionViewModel>? DependentQuestionList;
  bool? IsDisableAnswer;
  String? JobTypeId;
  String? JobSurveyId;
  String? ProductLineId;
  String? CategoryId;
  String? SubCategoryId;
  bool? IsAutoPassFailed;
  String? UOM;
  String? PassFrom;
  String? PassTo;
  QuestionDetails();
  Map<String, dynamic> toJson() => _$QuestionDetailsToJson(this);
  factory QuestionDetails.fromJson(Map<String, dynamic> json) =>
      _$QuestionDetailsFromJson(json);
}

@JsonSerializable() // same name GroupDetails in C#
class GroupDetails {
  String? GroupName;
  int? GroupOrder;
  List<QuestionDetails>? QuestionList;
  GroupDetails();
  Map<String, dynamic> toJson() => _$GroupDetailsToJson(this);
  factory GroupDetails.fromJson(Map<String, dynamic> json) =>
      _$GroupDetailsFromJson(json);
}

@JsonSerializable() // C# => DocumentList
class documentList {
  String? Id;
  String? UniqueImageName;
  String? DocumentName;
  String? DocumentTitle;
  String? DocumentType;
  String? DocumentTypeName;
  String? ReferenceId;
  String? UniqueDocumentName;
  String? DocumentTypeId;
  String? UploadBy;
  String? ApprovedStatus;
  String? Comment;
  String? ApprovedBy;
  DateTime? ApprovedDate;
  String? ApprovedDateString;
  String? ClientComment;
  String? TypeofExtraDocument;
  String? ImageType;
  String? ImageDescription;
  bool? IsVideo;
  String? ImageName;
  String? OfflineId;
  String? QuestionId;
  double? FileSize;
  String? DocumentDescription;
  bool? IsForCustomer;
  bool? IsForCustomerApprove;
  bool? CustomerStatus;
  String? CustomerComment;
  String? ParentId;
  String? ProcessStatusId;
  String? CreatedBy;
  DateTime? CreatedDate;
  String? AssignToUser;
  String? DueDateString;
  String? CDate;
  String? CTime;
  int? FileInsideFolder;
  bool? OwnData;
  documentList();
  Map<String, dynamic> toJson() => _$documentListToJson(this);
  factory documentList.fromJson(Map<String, dynamic> json) =>
      _$documentListFromJson(json);
}

@JsonSerializable() // same name Document in C#
class Document extends BaseEntity {
  String? DocumentName;
  String? DocumentTitle;
  String? DocumentType;
  String? ReferenceId;
  String? BusinessId;
  String? UniqueDocumentName;
  String? DocumentTypeId;
  bool? Status;
  String? Comment;
  String? ApprovedBy;
  DateTime? ApprovedDate;
  String? ProcessStatusId;
  String? VendorId;
  String? TypeofExtraDocument;
  String? DocumentDescription;
  bool? IsForCustomer;
  String? ParentId;
  bool? IsForCustomerApprove;
  bool? CustomerStatus;
  String? CustomerComment;
  String? AssignTo;
  DateTime? DueDate;
  String? JobId;
  String? SurveyQuestionId;
  String? Extension;
  String? src;
  String? FilePath;
  String? ToId;
  String? FromId;
  String? Subject;
  String? ClientName;
  // TemplateFor TemplateFor;//enum type
  // TemplateType TemplateType;//enum type
  String? TemplateName;
  String? UploadedBy;
  double? FileSize;
  bool? ForApproval;
  Document();
  @override
  Map<String, dynamic> toJson() => _$DocumentToJson(this);
  factory Document.fromJson(Map<String, dynamic> json) =>
      _$DocumentFromJson(json);
}

@JsonSerializable() // same name QuestionViewModel in C#
class QuestionViewModel {
  String? Id;
  String? QuestionText;
  QuestionViewModel();
  Map<String, dynamic> toJson() => _$QuestionViewModelToJson(this);
  factory QuestionViewModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionViewModelFromJson(json);
}

@JsonSerializable() // same name SurveyDetails in C#
class SurveyDetails {
  String? SurveyId;
  String? SurveyName;
  String? SurveyDesc;
  String? SurveyToDesc;
  List<QuestionDetails>? QuestList;
  SurveyDetails();
  Map<String, dynamic> toJson() => _$SurveyDetailsToJson(this);
  factory SurveyDetails.fromJson(Map<String, dynamic> json) =>
      _$SurveyDetailsFromJson(json);
}

enum questionType {
  ShortText(1),
  Rating(2),
  LongText(3),
  Dropdown(4),
  Signature(5),
  label(6),
  Image(7),
  SerialNo(8),
  SerialNoWithwarranty(9),
  DropdownwithMultiSelect(10),
  FileUpload(11);

  const questionType(this.value);
  final num value;
  // QuestionType();
}

@JsonSerializable(explicitToJson: true) // same name SurveyAnswer in C#
class SurveyAnswer extends BaseEntity {
  String? SurveyToId;
  String? QuestionId;
  String? Answer;
  String? GuestId;
  String? ReferenceId;
  String? UserId;
  bool? IsSubmited;
  String? FormId;
  String? SubmittedId;
  DateTime? MappedDate;
  String? MappedBy;
// SurveyQuestion SurveyQuestion;
  bool? IsAutoPassFailed;
  String? QcInspectionType;
  SurveyAnswer();
  @override
  Map<String, dynamic> toJson() => _$SurveyAnswerToJson(this);
  factory SurveyAnswer.fromJson(Map<String, dynamic> json) =>
      _$SurveyAnswerFromJson(json);
}

@JsonSerializable(explicitToJson: true) // C# => Image
class Images extends BaseEntity {
  String? ImageName;
  String? ImageDescription;
  String? ImageType;
  String? ReferenceId;
  String? BusinessId;
  String? UniqueImageName;
  String? DocumentTypeId;
  bool? IsVideo;
  String? JobId;
  String? QuestionId;
  String? OfflineId;
  bool? IsForCustomer;
  Images();
  @override
  Map<String, dynamic> toJson() => _$ImagesToJson(this);
  factory Images.fromJson(Map<String, dynamic> json) => _$ImagesFromJson(json);
}

@JsonSerializable(explicitToJson: true) // same name ImageSearch in C#
class ImageSearch {
  String? LeadId;
  String? QuoteId;
  String? CustomerId;
  String? ReferenceId;
  String? ConvertLeadId;
  String? ConvertQuoteId;
  String? ConvertCOId;
  String? PageType;
  String? JobId;
  String? QuestionId;
  ImageSearch();
  Map<String, dynamic> toJson() => _$ImageSearchToJson(this);
  factory ImageSearch.fromJson(Map<String, dynamic> json) =>
      _$ImageSearchFromJson(json);
}

@JsonSerializable(explicitToJson: true) // same name SurveyAnswerModel in C#
class SurveyAnswerModel extends DatatableCommon {
  String? SurveyName;
  String? GuestId;
  String? QuestionText;
  String? Answer;
  bool? IsRequired;
  int? OrderNo;
  int? QuestionNo;
  String? TemplateId;
  String? QuestionId;
  String? JobId;
  questionType? QuestionType;
  String? QuestionTypeName;
  String? PassFrom;
  String? PassTo;
  String? UOM;
  bool? IsAutoPassFailed;
  List<documentList>? DocumentList;
  List<Document>? Documents;
  SurveyAnswerModel();
  @override
  Map<String, dynamic> toJson() => _$SurveyAnswerModelToJson(this);
  factory SurveyAnswerModel.fromJson(Map<String, dynamic> json) =>
      _$SurveyAnswerModelFromJson(json);
}

@JsonSerializable() // same name LeadFormsViewModel in C#
class LeadFormsViewModel {
  String? SurveyName;
  String? GuestId;
  String? QuestionText;
  String? Answer;
  bool? IsRequired;
  int? QuestionType;
  String? TemplateId;
  int? OrderNo;
  int? QuestionNo;
  String? QuestionId;
  String? JobId;
  String? OrderType;
  LeadFormsViewModel();
  Map<String, dynamic> toJson() => _$LeadFormsViewModelToJson(this);
  factory LeadFormsViewModel.fromJson(Map<String, dynamic> json) =>
      _$LeadFormsViewModelFromJson(json);
}

@JsonSerializable() // same name as ImageList
class ImageList {
  String? Id;
  String? UniqueImageName;
  String ImageName = '';
  String ImageDescription = '';
  String ImageType = '';
  String? ReferenceId;
  bool? IsVideo;
  bool IsDelete = false;

  ImageList();
  factory ImageList.fromJson(Map<String, dynamic> json) =>
      _$ImageListFromJson(json);
  Map<String, dynamic> toJson() => _$ImageListToJson(this);
}

@JsonSerializable(explicitToJson: true) // same name as DocumentViewModelList
class DocumentViewModelList {
  String? Ids = '';
  String? ID = '';
  String? Modules = '';
  String? DocumentFor = '';
  String? Name = '';
  String? ProductLineId;
  List<DocumentListVM>? DocumentList = <DocumentListVM>[];
  List<DocumentListVM>? ExtraDocumentList = <DocumentListVM>[];
  bool? IsVideo;
  bool? IsForCustomer;
  DocumentViewModelList();
  factory DocumentViewModelList.fromJson(Map<String, dynamic> json) =>
      _$DocumentViewModelListFromJson(json);
  Map<String, dynamic> toJson() => _$DocumentViewModelListToJson(this);
}

@JsonSerializable() // same name as DocumentViewList
class DocumentViewList {
  String? Id;
  String Modules = '';
  String ProductLineId = '';
  String DocumentTypeId = '';
  DocumentViewList();
  factory DocumentViewList.fromJson(Map<String, dynamic> json) =>
      _$DocumentViewListFromJson(json);
  Map<String, dynamic> toJson() => _$DocumentViewListToJson(this);
}

@JsonSerializable() //C# name => DocumentList
class DocumentListVM {
  String? Id = '';
  String? Name = '';
  String? Type = '';
  String? UniqueImageName = '';
  String? DocumentName = '';
  String? DocumentTitle = '';
  String? DocumentType = '';
  String? DocumentTypeName = '';
  String? ReferenceId = '';
  String? UniqueDocumentName = '';
  String? DocumentTypeId = '';
  String? UploadBy = '';
  String? ApprovedStatus = '';
  String? Comment = '';
  String? ApprovedBy = '';
  DateTime? ApprovedDate;
  String? ApprovedDateString = '';
  String? ClientComment = '';
  String? TypeofExtraDocument = '';
  String? ImageType = '';
  String? ImageDescription = '';
  bool? IsVideo;
  String? ImageName = '';
  String? OfflineId = '';
  String? QuestionId = '';
  //  long FileSize ="";
  String? DocumentDescription = '';
  bool? IsForCustomer;
  bool? IsForCustomerApprove;
  bool? CustomerStatus;
  String? CustomerComment = '';
  String? ParentId = '';
  String? ProcessStatusId = '';
  String? CreatedBy = '';
  DateTime? CreatedDate;
  String? AssignToUser = '';
  String? DueDateString = '';
  String? CDate = '';
  String? CTime = '';
  int? FileInsideFolder = 0;
  bool? OwnData;
  int? Order;
  String? LookupParentId;
  DocumentListVM();
  factory DocumentListVM.fromJson(Map<String, dynamic> json) =>
      _$DocumentListVMFromJson(json);
  Map<String, dynamic> toJson() => _$DocumentListVMToJson(this);
}

@JsonSerializable(explicitToJson: true) //C# => OrderList
class OrderListModel extends DatatableCommon {
  String? CreatedBy;
  String? CreditDays;
  String? PaymentTermId;
  String? TransportationTermId;
  String? CostingStatusName;
  String? BillNumber;
  String? Id;
  String? LeadId;
  String? OrderPrefix;
  int? OrderNo;
  String? EntityId;
  String? OrderType;
  String? ProductCategoryId;
  String? BranchId;
  String? ProcessStatusId;
  String? CategoryId;
  String? SubCategoryId;
  String? ProductLineId;
  String? EntityName;
  String? CategoryName;
  String? StatusName;
  String? ContactNo;
  String? EmailId;
  String? ContactName;
  String? CompanyName;
  String? CustomerName;
  double? Amount;
  double? TotalAmount;
  double? POTotalAmount;
  String? OrderSourceId;
  String? OrderOtherSource;
  int? Salutation;
  String? ConvertedOrderNo;
  double? POTotalPaidAmount;
  double? POTotalDueAmount;
  String? InvoiceExistId;
  double? ReceivedMapAmount;
  double? TotalReceivedAmount;
  double? ReceivedCOAmount;
  double? ProjectInvoiceDueAmount;
  String? CostingId;
  bool? CostingPriceType;
  bool? IsPosted;
  String? WorkOrderId;
  String? BeneficiaryCategoryId;
  String? BeneficiaryCategory;
  String? RegistrationId;
  String? ProjectTitle;
  String? ShowHideFields;
  String? CurrencySign;
  String? Remark;
  String? ProductName;
  String? TDSAccountId;
  double? TDSAmount;
  int? IsApprovalPending;
  String? TerritoryId;
  bool? IsCommission;
  String? CommissionType;
  String? CommissionTo;
  double? CommissionAmount;
  String? CommissionToId;
  double? ProjectQty;
  String? ProjectUOMId;
  bool? ConvertedFromContractor;
  double? TotalConvertedPOBill;
  double? TotalPOAmount;
  List<String>? OrderIds;
  double? ReceivedAmount;
  String? CustomerWithNoForRFQ;
  String? OrderDateString;
//  String OrderDate ;
  String? SearchCompanyName;
  String? Memo;
  String? BillingCompanyId;
  String? DealerId;
  DateTime? ExpiryDate;
  DateTime? OrderDate;
  DateTime? CreatedDate;
  DateTime? PODate;
  DateTime? InvoiceDueDate;
  DateTime? ProjectStartDate;
  DateTime? Projectcompletiondate;
  DateTime? DeliveryDate;
  DateTime? DispatchDate;
  bool? InvoiceExist;
  bool? IsProforma;
  bool? IsSubOrder;
  String? CompAddress;
  String? ProductLineName;
  String? ColorCode;
  String? ContractorId;
  String? ContractorName;
  String? Address1Name;
  String? Address2Name;
  String? DistrictName;
  String? CityName;
  String? StateName;
  String? CountryName;
  String? Zipcode;
  String? PONumber;
  String? NewPONumber;
  String? ProductCategory;
  String? TaskCategory;
  double? PaidAmount;
  String? FullCustomerName;
  String? ProjectName;
  String? TenderNumber;
  String? ImplAgencyName;
  String? LOI;
  DateTime? LOIDate;
  String? WorkOrderNo;
  DateTime? WorkOrderDate;
  DateTime? WorkOrderLastDate;
  String? EWayBillNumber;
  int? IsPOExist;
  // int? QuotationVersion;// commented due to some version has older version has int and other has String
  // String OrderNewExDate => ExpiryDate.HasValue ? ExpiryDate.Value.ToString("dd/MM/yyyy") : "";
  String? OrderPrefixNo;
  String? FullAddress;
  String? Quality;
  String? DealerName;
  String? OrderAssignees;
  String? AdditionalFieldAns;
  String? Process;
  String? ConvertedCustomerWithNo;
  double? CustomerExpense;
  double? CustomerProfitLoss;
  double? CustomerPOCost;
  String? Currency;
  String? CurrencyName;
  String? QuotationNo;
  double? DueAmount;
  double? DueAmountValue;
  String? CoPrefixNo;
  double? OrderDueAmount;
  String? ConvertReferenceId;
  double? TaxableAmount;
  double? CGSTAmount;
  double? SGSTAmount;
  double? IGSTAmount;
  bool? IsPurchaseExpense;
  int? MappedCount;
  String? LostReason;
  String? StateId;
  String? DistrictId;
  String? TalukaId;
  String? CityId;
  String? Country;
  String? ExpenseAccountId;
  String? ExpenseAccountName;
  String? PaymentAccountId;
  String? PaymentAccountName;
  String? GSTNumber;
  int? GSTTreatment;
  bool? IsSubmitted;
  bool? IsCancelled;
  int? PaymentStatus;
  int? IsApprovalWorkFlow;
  String? CreditOrderID;
  String? CreditNoteNO;
  bool? IsAmountRoundOf;
  DateTime? BillDate;
  String? CreatedByName;
  List<String>? POBill;
  String? RefProjectNo;
  String? RefProjectCustomerName;
  DateTime? EstClosingDate;
  double? ClosingProbability;
  String? LocationName;
  int? TotalOrders;
  int? AssignedInstallation;
  int? AssignedSiteSurvey;
  int? UnAssignedInstallation;
  int? UnAssignedSiteSurvey;
  int? IsNextStepDataavailable;
  bool? IsServiceReturn;
  String? TCSAccountId;
  double? TCSAmount;
  String? TaxNo;
  int? IsAnyWorkFlowAvailable;
// GST Bifurcation
  double? CGST2;
  double? SGST2;
  double? CGST3;
  double? SGST3;
  double? CGST2_5;
  double? SGST2_5;
  double? CGST9;
  double? SGST9;
  double? CGST6;
  double? SGST6;
  double? CGST14;
  double? SGST14;
  bool? IsAllowPOCancellation;
  bool? IsClosed;
  bool? IsDisableFields;
//Entity Details
  String? County;
  String? State;
  String? City;
  String? Address1;
  String? Address2;
  String? RegistrationNo;
  String? RatePerFlag;
  int? UserType;
  DateTime? NextActivityDate;
  String? SubsidyExtensionValue;
//Used for Beneficiaries
  String? ImplAgencyAdd1;
  String? ImplAgencyAdd2;
  String? ImplAgencyCountryId;
  String? ImplAgencyStateId;
  String? ImplAgencyDistrictId;
  String? ImplAgencyTalukaId;
  String? ImplAgencyCityId;
  String? ImplAgencyZipCode;
  String? ImplAgencyContactName;
  String? ImplAgencyContactNo;
  String? ImplAgencyGSTNumber;
  String? ConvertOrderType;
  String? District;
  String? Taluka;
  String? ActualCurrencyName;
  String? TransportationTerm;
  String? PaymentTerm;
  DateTime? ProjectActualStartDate;
  DateTime? ProjectActualEndDate;
  DateTime? ProjectEstStartDate;
  DateTime? ProjectEstEndDate;
  bool? IsCategoryBudget;
  double? AllocatedAmount;
  double? Margin;
  int? MarginType;
  String? EntityLocationId;
  bool? IsQuery;
  String? WorkOrderCheckId;
  String? SubCategoryName;
  String? ProductLine;
  double? TotalCancelledAmount;
  bool? IsLetterMailSend;
  String? GroupName;
  double? CurrencyConvertRate;
  double? PreviousConvertRate;
  double? TaxAmount;
  String? ShowTaxableAmountinList;
  int? NotesCount;
  String? ConvertPrefixNo;
  String? ConvertedEntityName;
  String? RefCostingId;
  bool? IsInvTransactionCreated;
  String? CostingNo;
  bool? CompanyExpenseType;
  bool? IsSplitProduct;
  double? TotalCompanyExpense;
  bool? IsQCInspection;
  bool? IsDisableQcInspection;
  bool? IsExistCostingQuo;
  bool? IsExistCoInv;
  int? OrderVersionCount;
  int? CostMarginType;
  double? CostMargin;
  double? CostBaseAmount;
  double? CostwithoutTax;
  double? CostMarginAmount;
  int? ApprovalLevel;
  String? ApprovalRole;
  String? ApprovalUser;

// #region added as per Required in code
  LastApprovalDetailsModel?
      LastApprovalDetails; // not in Original model added as per needed
  String? ProductId;
  String? CostingsGroupsId;
  String? SearchInventoryStatus;
  // #endregion
  OrderListModel();
  @override
  Map<String, dynamic> toJson() => _$OrderListModelToJson(this);
  factory OrderListModel.fromJson(Map<String, dynamic> json) =>
      _$OrderListModelFromJson(json);
}

@JsonSerializable(explicitToJson: true) //same as OrderSearch in C#
class OrderSearch extends DataTableSearch {
  String? OrderNo;
  String? Name;
  DateTime? OrderDate;
  String? StrOrderDate;
  DateTime? FromDate;
  DateTime? ToDate;
  String? BranchId;
  String? OrderId;
  String? OrderType;
  String? ProcessStatus;
  String? ProductCategory;
  String? CategoryId;
  bool? IsProforma;
  String? AssignTo;
  String? Dealer;
  String? Contractor;
  String? CostingBy;
  List<ViewAdditinalFieldDetails>? AdditionalField;
  String? ContactNo;
  String? SortBy;
  String? SortOrder;
  String? EntityCode;
  String? LeadId;
  String? CommonSearch;
  bool? IsFromMobileAPP;
  String? ReferenceId;
  bool? IsPurchaseReference;
  String? SubOrderNo;
  String? WorkOrderId;
  String? WorkOrderName; // not in OriginalModel
  String? ProjectName; // not in OriginalModel
  String? CustomerCategory;
  List<String>? ProcessIds;
  int? ProcessType;
  bool? IsWorkOrder;
  bool? IsContractorAssigned;
  String? Location;
  String? StateId;
  String? DistrictId;
  String? TalukaId;
  String? CityId;
  String? ProductVariantId;
  String? SubCategoryId;
  int? PaymentStatus;
  List<String>? Role;
  bool? IsContractor;
  String? ProjectTitle;
  //Used to Update the Assignees in Order
  String? Assignee;
  List<String>? OrderIds;
  List<String>? AssigneeList;
  String? EntityId;
  //Used For Mobile APP
  String? UserRole;
  String? LocationType;
  String? LocationName;
  String? QuickSearch;
  String? ConvertedReferenceId;
  bool? IsSurveyerAssign;
  bool? IsInstallerAssign;
  String? ProcessStatusId;
  String? TerritoryId;
  // String? AssignedProcessId;
  // String AssignedProcessName;
  List<IDValuePair>? AssignedProcessList;
  bool? IsSingleTaskAssigned;
  List<String>? BeneficiaryIds;
  List<String>? ProductVariantIds;
  String? ModuleName;
  bool? IsInvoiceType;
  int? TotalRowCount;
  String? CustomerName;
  double? TotalCredit;
  double? TotalDebit;
  double? ClosingBalance;
  String? Type;
  bool? IsSearch;
  String? BillingCompanyId;
  String? ProgressStatusId;
  int? PurchaseExpenseStatus;
  bool? KanbanBoardDisplay;
  String? ZoneId;
  DateTime? StartDate;
  DateTime? CompletionDate;
  String? CreatedById;
  DateTime? CreatedFromDate;
  DateTime? CreatedToDate;
  String? BeneficiaryCode;
  OrderSearch();
  @override
  Map<String, dynamic> toJson() => _$OrderSearchToJson(this);
  factory OrderSearch.fromJson(Map<String, dynamic> json) =>
      _$OrderSearchFromJson(json);
}

@JsonSerializable(explicitToJson: true) //same as OrderSearch in C#
class ViewOrderDetailsModel extends DataTableSearch {
  OrderListModel? OrderListing;
  List<BillingProductListModel>? BillingProductListing;
  List<ExtraChargeDetails>? ExtraChargeListing;
  List<BillingInventoryViewModel>? BillingInventoryList;
  List<ViewAdditinalFieldDetails>? AdditionalFieldList;
  String? OrderType;
  LastApprovalDetailsModel? LastApprovalDetails;
  bool? IsTaxEnable;
  List<AdditionalFieldGroupModel>? AdditionalFieldGroup;
  List<TaxComponentView>? OrderTaxComponents;
  List<TaskListModel>? TaskList;
  ViewOrderDetailsModel();
  @override
  Map<String, dynamic> toJson() => _$ViewOrderDetailsModelToJson(this);
  factory ViewOrderDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$ViewOrderDetailsModelFromJson(json);
}

@JsonSerializable(explicitToJson: true) //   C# => BillingProductList
class BillingProductListModel {
  String? Id;
  String? BillingProductId;
  String? ReferenceId;
  List<ProductBatchNoBM>? ProductBatchNoList;
  String? PurchaseOrderId;
  String? BillingInventoryId;
  String? InventoryAdjustementId;
  String? InventoryId;
  String? ProductId;
  String? ProductCategoryId;
  String? ProductVariantId;
  String? WarehouseId;
  String? UnitConversionId;
  String? UnitConversionIdCopy;
  String? BillNumber;
  String? Name;
  String? NameWithoutCode;
  String? StatusName;
  double? DiscountPrice;
  double? NoOfUnit;
  double? Adjustment;
  int? ProductOrder;
  int? IsCostingProduct;
  String? ProductCode;
  String? OrderUpdatedReason;
  String? OrderUpdatedRemark;
  double? NoOfUnit1;
  double? PurchRate;
  double? PoNoOfUnit;
  double? TotalPOReceivedQty;
  double? ReceiveQuantity;
  double? ClientRate;
  double? TotalAmt;
  double? ActualPrice;
  double? Rate;
  double? RateCopy;
  double? ProductRate;
  int? UOMDecimalPoint;
  bool? Vatable;
  double? GSTAmount;
  double? TaxableAmount;
  int? DiscountType;
  int? DiscountTypeCopy;
  double? DiscountAmount;
  double? Discount;
  double? Qty;
  double? RateWithTax;
  String? PriceInWords;
  String? TaxInWords;
  String? TotalInWords;
  double? TotalAmount;
  double? SubTotalDiscounted;
  double? GST;
  String? GSTString;
  String? Tax;
  double? CGSTPercent;
  double? CGSTAmount;
  double? SGSTPercent;
  double? SGSTAmount;
  double? ItemTotal;
  String? ItemHSNCode;
  double? RowTotal;
  String? TaxId;
  String? ExtraData;
  String? ItemDescription;
  String? BusinessID;
  String? HSNCode;
  String? SerialNo;
  double? ReceivedQty;
  double? ReturnedQty;
  double? PendingQty;
  double? PoReturnQty;
  double? PoReturnAmount;
  double? TotalReceivedQty;
  double? DispatchedQty;
  double? ConsumedQty;
  double? BookQty;
  bool? Approved;
  double? ApprovedQty;
  double? RequestedQty;
  double? AdjustmentQty;
  double? UnitConversionQty;
  double? TotalUsed;
  String? UnitOfMeasurementString;
  String? UnitConversionUOM;
  String? ProductUOMId;
  String? UnitConversionName;
  String? ProductUnitConversionDetails;
  bool? IsForProduction;
  String? ProductCategory;
  String? ProductDescSize;
  String? CustomerWarranty;
  String? CustomerWarrantyType;
  String? CompanyWarranty;
  String? CompanyWarrantyType;
  bool? IsForTrackInventory;
  bool? IsExcludeTax;
  double? NewRequestedQty;
  List<TaxComponentView>? objOrderTaxComponent;
  double? TotalBillRecivedQty;
  double? ProducedQty;
  double? InProgressQty;
  double? MOQty;
  String? EstimatedCompletionDate;
  double? Amount70Per;
  double? TaxAmount70Per;
  double? Amount30Per;
  double? TaxAmount30Per;
  double? Total7030Amount;
  String? AccountId;
  bool? IsForBatchNo;
  double? TotalAvailableQuantity;
  double? TotalPurchaseQuantity;
  bool? QcRequired;
  double? PendingInwardQty;
  String? VehicalNumber;
  String? ConvertedUOMId;
  double? ConvertedQty;
  String? ConvertedUOM;
  int? ConvertedUOMDecimalPoint;
  bool? IsProductService;
  double? TotalConvertedPOBill;
  double? TotalPOAmount;
  DateTime? CreatedDate;
  String? StringCreatedDate;
  String? UnitOfMeasurementstring;
  double? Quantity;
  double? Quantity1;
  double? MNRERate;
  double? Tolerance;
  double? NegativeTolerance;
  double? PositiveToleranceRate;
  double? PositiveToleranceQty;
  double? CurrentStock;
  double? BookedQty;
  double? BookedStock;
  double? AvailableQty;
  double? OrderQty;
  double? POTotalReceivedQty;
  double? TotalOrderBookStock;
  String? TaxPercentages;
  String? BatchType;
  String? VariantImage;
  bool? SELECTED;
  double? ProjectQty;
  double? PendingConsumeQty;
  double? ReceivedPrice;
  double? TotalUse;
  double? TotalApprovedQty;
  String? LocationName; // used in view part
  BillingProductListModel();

  Map<String, dynamic> toJson() => _$BillingProductListModelToJson(this);
  factory BillingProductListModel.fromJson(Map<String, dynamic> json) =>
      _$BillingProductListModelFromJson(json);
}

@JsonSerializable(explicitToJson: true) //same as ExtraChargeDetails in C#
class ExtraChargeDetails {
  String? ChargeId;
  String? Id;
  String? Name;
  String? ChargeAmount;
  String? ChargePrice;
  int? Effect;
  String? ProductId;
  double? ToQty;
  double? FromQty;
  String? Tax;
  bool? IsCOCharge;
  ExtraChargeDetails();
  Map<String, dynamic> toJson() => _$ExtraChargeDetailsToJson(this);
  factory ExtraChargeDetails.fromJson(Map<String, dynamic> json) =>
      _$ExtraChargeDetailsFromJson(json);
}

@JsonSerializable(
    explicitToJson: true) //same as BillingInventoryViewModel in C#
class BillingInventoryViewModel {
  String? Id;
  String? ReferenceId;
  String? ProductVariantId;
  String? BillingInventoryId;
  String? BiReferenceId;
  String? WarehouseId;
  String? ProductName;
  String? ProductName1;
  String? ProductCategory;
  String? ProductCategoryId;
  double? Quantity;
  double? CostingBOMQty;
  double? Rate;
  double? LastPurchaseRate;
  double? MasterQtyPriceRate;
  List<PriceApply>? MasterPriceListByQty;
  List<PriceApply>? MasterPoPrice;
  double? ProductRate;
  String? UnitConversionId;
  double? TotalAmount;
  String? BusinessID;
  double? BookQty;
  double? DispatchedQty;
  double? ReturnedQty;
  String? UnitOfMeasurementString;
  String? UnitOfMeasurement;
  bool? IsForAvgWP;
  bool? IsForTrackInventory;
  String? VendorName;
  String? VendorId;
  String? ProductId;
  String? ProductsName;
  // discountType? DiscountType;
  double? DiscountAmount;
  double? GSTAmount;
  double? GST;
  double? CGSTPercent;
  double? CGSTAmount;
  double? SGSTPercent;
  double? SGSTAmount;
  double? ItemTotal;
  String? ExtraData;
  String? ItemDescription;
  String? HSNCode;
  String? SerialNo;
  double? ReceivedQty;
  double? PoReturnQty;
  bool? IsForProduction;
  String? ProductDescSize;
  String? TaxPercentage;
  double? UnitConversionQty;
  String? UnitConversionUOM;
  String? UnitConversionName;
  double? InvBookQty;
  double? RequestedQty;
  double? ApprovedQty;
  double? ProducedQty;
  double? InProgressQty;
  double? TotalApprovedQty;
  double? MOQty;
  String? EstimatedCompletionDate;
  bool? Approved;
  double? TotalDistribution;
  bool? IsProductSelected;
  String? TaxId;
  double? TotalInventory;
  String? Tax;
  String? CustomerWarranty;
  String? CompanyWarranty;
  List<OrderTaxComponentModel>? OrderTaxComponent;
  String? ManufacturerId;
  String? Manufacturer;
  String? Specification;
  bool? IsSubmitted;
  bool? IsForPurchase;
  bool? IsApproved;
  String? CostingProductCategoryId;
  String? CostingProductName;
  String? CostingProductCategory;
  // List<Product_Category_Data>? _Product_Category_Variant;
  double? ConsumedQty;
  double? WeightedAverage;
  double? TotalPurchaseQuantity;
  double? TotalPoReceivedQty;
  double? OrderQty;
  double? PIQty;
  double? TotalPOQty;
  double? RFQQty;
  double? TotalRFQQty;
  List<ApplicableUom>? ApplicableUomList;
  bool? IsForBatchNo;
  bool? IsaGroup;
  String? ProductLineId;
  String? ProductNameWithoutCode;
  double? TotalAvailableQuantity;
  double? TotalSalesReceivedQty;
  String? CostingsGroupsId;
  String? GroupName;
  int? GroupSrNo;
  List<BillingInventoryProductListModel>? _BillingInventoryProductList;
  List<BillingInventoryProductListModel>? get BillingInventoryProductList =>
      _BillingInventoryProductList;
  int? UOMDecimalPoint;
  String? CostingQuantity;
  String? StatusName;
  double? MNRERate;
  String? ProductNamewithSpecification;
  bool? IsProductService;
  String? ProductUOMId;
  double? ReplacementStockIn;
  double? ReplacementStockOut;
  double? MarginAmount;
  double? Margin;
  int? MarginType;
  double? PRQty;
  String? CostingProductNamewithoutcode;
  double? PRRejectedQty;
  String? Make;
  String? VariantName;
  // #region Extra field added as per web usage
  bool? IsCosting;
  String? UnitOfMeasurementstring;
  String? ProductAttributeVariantId;
  int? Index;
  List<BillingInventoryViewModel>? GroupWiseProductdatas;
  double? BookedQty;
  double? PendingPurchasedQty;
  double? PendingConsumeQty;
  double? TotalUse;
  // #endregion

  BillingInventoryViewModel();
  Map<String, dynamic> toJson() => _$BillingInventoryViewModelToJson(this);
  factory BillingInventoryViewModel.fromJson(Map<String, dynamic> json) =>
      _$BillingInventoryViewModelFromJson(json);
}

@JsonSerializable(explicitToJson: true) //same as PriceApply in C#
class PriceApply {
  String? TypeName;
  double? SellingPrice;
  double? PurchasePrice;
  double? FromQty;
  double? ToQty;
  String? ProductVariantId;
  String? ProductId;
  String? ProductCategoryId;
  double? MNRERate;
  PriceApply();
  Map<String, dynamic> toJson() => _$PriceApplyToJson(this);
  factory PriceApply.fromJson(Map<String, dynamic> json) =>
      _$PriceApplyFromJson(json);
}

@JsonSerializable(
    explicitToJson: true) //same as ViewAdditinalFieldDetails in C#
class ViewAdditinalFieldDetails {
  String? FieldName;
  String? Answer;
  String? AdditionalFieldId;
  // AdditionalFieldTypeEnum? AdditionalFieldType;
  int? AdditionalFieldType;
  String? GroupId;
  String? GroupName;
  ViewAdditinalFieldDetails();
  Map<String, dynamic> toJson() => _$ViewAdditinalFieldDetailsToJson(this);
  factory ViewAdditinalFieldDetails.fromJson(Map<String, dynamic> json) =>
      _$ViewAdditinalFieldDetailsFromJson(json);
}

//C# => AdditionalFieldType
enum AdditionalFieldTypeEnum {
  Field(1),
  Group(2);

  const AdditionalFieldTypeEnum(this.value);
  final int value;
  // QuestionType();
}

@JsonSerializable(explicitToJson: true) //same as TaxComponentView in C#
class TaxComponentView {
  String? Id;
  String? TaxMasterId;
  String? BillingOrderId;
  double? AmountPercentage;
  double? TaxPercentage;
  String? TaxType;
  String? TypePercentage;
  bool? IsDelete;
  String? TaxName;
  String? Name;
  double? RowTotal;
  String? TaxScheme;
  bool? IsActive;
  String? GroupName;
  List<ViewAdditinalFieldDetails>? AdditionalFieldList;
  TaxComponentView();
  Map<String, dynamic> toJson() => _$TaxComponentViewToJson(this);
  factory TaxComponentView.fromJson(Map<String, dynamic> json) =>
      _$TaxComponentViewFromJson(json);
}

@JsonSerializable(explicitToJson: true) //C# => OrderTaxComponent
class OrderTaxComponentModel {
  String? Id;
  String? ReferenceId;
  String? BillingOrderId;
  double? AmountPercentage;
  double? TaxPercentage;
  String? TypePercentage;
  String? TaxType;
  String? TaxName;
  String? Name;
  bool? IsDelete;
  String? RevisedReferenceId;
  OrderTaxComponentModel();
  Map<String, dynamic> toJson() => _$OrderTaxComponentModelToJson(this);
  factory OrderTaxComponentModel.fromJson(Map<String, dynamic> json) =>
      _$OrderTaxComponentModelFromJson(json);
}

@JsonSerializable(explicitToJson: true) //same as Product_Category_Data in C#
class Product_Category_Data {
  String? ProductId;
  String? ProductCategoryId;
  String? ProductAttributeVariantId;
  String? ProductName;
  String? Name;
  String? ProductCategoryName;
  String? Specification;
  String? SpecificationWithoutMake;
  String? MakeId;
  double? Price;
  String? TaxPercentage;
  String? ProductCode;
  String? VariantCode;
  String? ProductVariantId;
  String? UnitOfMeasurement;
  String? UnitOfMeasurementString;
  String? Description;
  double? ProductRate;
  String? HSNCode;
  List<ApplicableUom>? _ApplicableUomList;
  List<ApplicableUom>? get ApplicableUomList => _ApplicableUomList;
  String? ProductNamewithSpecification;
  Product_Category_Data();
  Map<String, dynamic> toJson() => _$Product_Category_DataToJson(this);
  factory Product_Category_Data.fromJson(Map<String, dynamic> json) =>
      _$Product_Category_DataFromJson(json);
}

@JsonSerializable(explicitToJson: true) // C# => BillingInventoryProductList
class BillingInventoryProductListModel {
  String? ProductId;
  String? Name;
  BillingInventoryProductListModel();
  Map<String, dynamic> toJson() =>
      _$BillingInventoryProductListModelToJson(this);
  factory BillingInventoryProductListModel.fromJson(
          Map<String, dynamic> json) =>
      _$BillingInventoryProductListModelFromJson(json);
}

@JsonSerializable(explicitToJson: true) //same as ProcessStatusView in C#
class ProcessStatusView {
  String? ProcessStatusId;
  String? get Id => ProcessStatusId;
  String? Name;
  int? Type;
  String? MappedProcessId;
  String? ColorCode;
  ProcessStatusView();
  Map<String, dynamic> toJson() => _$ProcessStatusViewToJson(this);
  factory ProcessStatusView.fromJson(Map<String, dynamic> json) =>
      _$ProcessStatusViewFromJson(json);
}

enum discountType {
  FixDiscount(1),
  DiscountPercentage(2);

  const discountType(this.value);
  final num value;
}

enum additionalFieldType {
  Field(1),
  Group(2);

  const additionalFieldType(this.value);
  final num value;
  // QuestionType();
}

enum effect {
  Add(1),
  Remove(2);

  const effect(this.value);
  final num value;
  // QuestionType();
}

enum processForId {
  CustomerOrder(1),
  Quotation(2),
  PurchaseOrder(3),
  Invoice(4),
  Bill(5),
  Lead(6),
  Complaint(7),
  ProformaInvoice(8),
  CreditNote(9),
  ManufacturingOrder(10),
  Costing(11),
  SubOrder(12),
  MaterialRequisition(13),
  RepairAndReplace(14),
  RFQ(15),
  PurchaseRequisition(16),
  POS(17),
  Opportunity(19),
  CustomerOrderNew(18),
  QuotationPayment(20),
  CustomerOrderPayment(21),
  InvoicePayment(22),
  ProformaInvoicePayment(23),
  PurchaseOrderPayment(24),
  BillPayment(25),
  Salary(26),
  Tender(27),
  DebitNote(28),
  Customer(29),
  PaymentRequest(30),
  Receipt(31),
  OMProjects(32),
  Profile(33),
  Recruitment(34),
  Position(35),
  Interview(36),
  AMC(37),
  ProductionPlanning(38),
  JobWork(39),
  TravelBooking(40),
  SubProject(41),
  PurchasePlanning(42);

  const processForId(this.value);
  final num value;
}

enum templateType {
  Document(1),
  SMS(2),
  Email(3),
  DocumentApproval(4),
  TermsandCondition(5),
  Forms(6),
  WhatsAPPShare(7);

  const templateType(this.value);
  final num value;
}

enum templateFor {
  CustomerOrder(1),
  Quotation(2),
  PurchaseOrder(3),
  Invoice(4),
  Bill(5),
  Lead(6),
  AMC(7),
  ProformaInvoice(8),
  PaymentReceipt(9),
  PosInvoice(10),
  Employee(11),
  RFQ(12),
  Task(13),
  Complaint(14),
  Contractor(15),
  CallLog(16),
  TransferStockReceipt(17),
  SubOrder(18),
  OTP(19),
  Payment(20),
  CustomerOrderNew(21),
  QuotationPayment(22),
  CustomerOrderPayment(23),
  InvoicePayment(24),
  ProformaInvoicePayment(25),
  PurchaseOrderPayment(26),
  BillPayment(27),
  Expense(28),
  Tender(29),
  CreditNote(30),
  DebitNote(31),
  InWardStock(32),
  OutWardStock(33),
  Header(34),
  Footer(35),
  MaterialRequisition(36),
  Customer(37),
  ReturnStock(38),
  PaymentRequest(39),
  CO_MR(40),
  Project_MR(41),
  MO_MR(42),
  New_MR(43),
  Escalation(44),
  OMProjects(45),
  PurchaseRequisition(46),
  DispatchStock(47),
  ReceiveStock(48),
  OpeningStock(49),
  WelcomeUser(50),
  EWayBill(51),
  VendorRegistration(52),
  Birthday(53),
  DailyReporting(54),
  Costing(55),
  Leave(56),
  TravelBooking(57),
  FeedbackForm(58);

  const templateFor(this.value);
  final num value;
}

@JsonSerializable(explicitToJson: true) // C# =>  OrderProcessViewModel
class OrderProcessVM {
  String? Id;
  String? ProcessId;
  String? ProcessStatusId;
  String? Name;
  String? ProcessName;
  String? Owner;
  List<String>? OwnerList;
  String? OwnerName;
  String? AssignTo;
  String? Remark;
  DateTime? ESD;
  DateTime? ECD;
  DateTime? ASD;
  DateTime? NewASD;
  bool? DocumentUploadRequired;
  String? Location;
  String? PortionName;
  String? TaskCategoryId;
  int? duration;
  // Int32? duration;
  String? DurationDay;
  String? OntimeDay;
  double? Progress;
  String? stESD;
  String? stECD;
  String? stASD;
  DateTime? ACD;
  String? stACD;
  String? JobId;
  String? OrderId;
  String? ColorCode;
  int? ProcessStatusType;
  processForId? ProcessForId;
  String? ProcessLineId;
  String? CreateJob;
  String? ParentProcessStatusId;
  String? ParentProcessStatusName;
  List<OrderProcessVM>? Child;
  List<UserView>? UserList;
  int? ProcessStatusOrder;
  bool? SMS;
  String? TemplateId;
  bool? Email;
  int? TotalComponents;
  String? RoleId;
  List<Document>? ProcessDocuments;
  String? DependentProcesses;
  String? CustomerSubCategoryId;
  String? CustomerCategoryId;
  int? EstDays;
  String? PortionId;
  String? OctabeesProcess;
  String? GovernmentProcess;
  int? DefoultDateTime;
  int? TotalProcessCount;
  bool? IsOpen;
  bool? IsMilestone;
  String? UnitOfMeasurement;
  String? WBSProcessStatusId;
  double? MilestonePercentage;
  OrderProcessVM();
  Map<String, dynamic> toJson() => _$OrderProcessVMToJson(this);
  factory OrderProcessVM.fromJson(Map<String, dynamic> json) =>
      _$OrderProcessVMFromJson(json);
}

@JsonSerializable(explicitToJson: true) //same as UserView in C#
class UserView {
  String? Id;
  String? Name;
  String? ProcessStatusId;
  List<String>? UserIds;
  UserView();
  Map<String, dynamic> toJson() => _$UserViewToJson(this);
  factory UserView.fromJson(Map<String, dynamic> json) =>
      _$UserViewFromJson(json);
}

// @JsonSerializable(explicitToJson: true) //C# => Business
// class business extends BaseEntity {
//   String? BusinessName;
//   String? CompanyName;
//   String? StreetName1;
//   String? StreetName2;
//   String? CountryID;
//   String? StateID;
//   String? CityID;
//   String? ZipCode;
//   business();
//   @override
//   Map<String, dynamic> toJson() => _$businessToJson(this);
//   factory business.fromJson(Map<String, dynamic> json) =>
//       _$businessFromJson(json);
// }

@JsonSerializable(explicitToJson: true) // C# => Lookup
class lookup extends BaseEntity {
  String? LookupCategoryId;
  String? Name;
  String? ParentId;
  int? Order;
  String? BusinessId;
  String? Value;
  String? SubValue;
  String? CategoryName;
  // business? Business;
  lookupCategory? LookupCategory;
  lookup();
  @override
  Map<String, dynamic> toJson() => _$lookupToJson(this);
  factory lookup.fromJson(Map<String, dynamic> json) => _$lookupFromJson(json);
}

@JsonSerializable(explicitToJson: true) //C# => LookupCategory
class lookupCategory extends BaseEntity {
  String? CategoryName;
  String? BusinessID;
  String? TenantId;
  // business? Business;
  lookupCategory();
  @override
  Map<String, dynamic> toJson() => _$lookupCategoryToJson(this);
  factory lookupCategory.fromJson(Map<String, dynamic> json) =>
      _$lookupCategoryFromJson(json);
}

@JsonSerializable() // C# => ProcessStatus
class processStatus extends BaseEntity {
  String? ProcessId;
  String? Status;
  String? ParentProcessStatusId;
  bool? Isparallel;
  processStatusType? ProcessStatusType;
  int? ProcessStatusOrder;
  String? ColorCode;
  String? TaskCategoryId;
  String? ResponsiblePerson;
  double? LeadTime;
  bool? DocumentUploadRequired;
  String? RoleId;
  String? CustomerCategoryId;
  String? CustomerSubCategoryId;
  bool? IsActive;
  String? MappedProcessId;
  int? EstDays;
  bool? IsDefaultStatus;
  bool? IsDisableFields;
  bool? PreviewPDF;
  String? MappedProcessStatus;
  process? Process;
  String? TenantId;
  bool? IsMilestone;
  String? ProgressStatus;
  double? MilestonePercentage;
  double? ProcessWeightage;
  processStatus();
  @override
  Map<String, dynamic> toJson() => _$processStatusToJson(this);
  factory processStatus.fromJson(Map<String, dynamic> json) =>
      _$processStatusFromJson(json);
}

@JsonSerializable(explicitToJson: true) // C# => Process
class process extends BaseEntity {
  //same as process in C#
  String? ProcessFor;
  bool? IsParallel;
  String? ProductLineId;
  processForId? ProcessForId;
  String? TenantId;
  process();
  @override
  Map<String, dynamic> toJson() => _$processToJson(this);
  factory process.fromJson(Map<String, dynamic> json) =>
      _$processFromJson(json);
}

enum processStatusType {
  Status(1),
  Stage(2),
  Both(3);

  const processStatusType(this.value);
  final num value;
  // QuestionType();
}

@JsonSerializable() // LeadList same name as C#
class LeadList extends DatatableCommon {
  String? CreatedBy;
  String? Id;
  int LeadNo = 0;
  String? CompanyName;
  String? EntityName;
  String? CompanyId;
  String? EntityId;
  String? RightCode;
  String? Email;
  String? ContactName;
  String? ContactNo;
  String? AlternateNo;
  // String? FullAddress = null;
  String? Country;
  String? State;
  String? District;
  String? Taluka;
  String? City;
  String? Quality;
  String? DealerName;
  String? LeadAssignees;
  String? AdditionalFieldAns;
  String? AdditionalFieldKilowattAns;
  String? LostReason;
  String? Address1;
  String? Address2;
  String? Zipcode;
  String? AboutUs;
  String? LeadStatus;
  String? AssignTo;
  String? LeadSourceOther;
  String? CurrencyId;
  double? LeadAmount;
  String? Description;
  String? Category;
  String? CategoryName;
  String? LeadStatusName;
  String? SearchCompanyName;
  String? ProductCategoryId;
  String? LeadQualityId;
  String? ColorCode;
  String? DealerId;
  DateTime? CreatedDate;
  DateTime? LeadDate;
  String? CreatedDateDateString;
  String? FullCustomerName;
  String? CurrencySign;
  String? LeadPrefix;
  String? TaxNo;
  String? RegistrationNo;
  String? LeadPrefixNo;
  String? LostReasonName;
  String? DistrictName;
  String? CityName;
  String? CountryName;
  String? StateName;
  String? FullAddress;
  String? CustomerReference;
  String? CustomerReferenceName;
  String? CustomerName;
  bool? IsOpportunity;
  String? SubCategory;
  String? Process;
  DateTime? EstimateClosingDate;
  String? CreatedByName;
  String? SubCategoryName;
  String? ProductLine;
  // LastApprovalDetail? LastApprovalDetails = null;
  String? TerritoryId;
  bool? IsDisableFields;
  DateTime? NextFollowUpDate;
  String? TaskCategoryId;
  String? ProjectNumber;
  int? Salutation;
  DateTime? NextActivityDate;
  String? ConvertedLeadNo;
  String? AccountManagerId;
  String? AccountManagerName;
  // DuplicateLeadStatusType? DuplicateLeadStatus = null;
  bool? IsDuplicateLead;
  int NotesCount = 0;
  String? BillingCompanyId;
  String? ProjectTitle;
  int? IsApprovalPending;
  LeadList();
  factory LeadList.fromJson(Map<String, dynamic> json) =>
      _$LeadListFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$LeadListToJson(this);
}

@JsonSerializable() // LeadSearch same name as C#
class LeadSearch extends DataTableSearch {
  String? CompanyName;
  DateTime? FromDate;
  DateTime? ToDate;
  String? Id;
  String? Category;
  String? LeadStatus;
  String? LeadOwner;
  String? ProductCategory;
  String? LeadQuality;
  String? Location;
  String? Name;
  String? BranchId;
  String? Dealer;
  DateTime? LeadDate;
  String? ContactName;
  String? ContactNo;
  String? LeadNo;
  String? SortBy;
  String? OrderBy;
  // List<ViewAdditinalFieldDetails1>? AdditionalField = null;
  //commented due to passing null make count 1 in Api
  String? AboutUs;
  String? SortOrder;
  bool IsSearch = false;
  String? CustomerReference;
  int LeadType = 0;
  String? SubCategory;
  String? EntityId;
  int? UserState;
  String? OrderType;
  //Used for Mobile APP
  List<String> LeadIdList = [];
  bool IsforApprovalLead = false;
  bool IsFromMobileAPP = false;
  String? CommonSearch;
  String? OtherSource;
  String? TerritoryId;
  //End
  String? ProcessStatusId;
  int? ProcessType;
  String? QuickSearch;
  bool? IsRequestForDuplicateLead = false;
  bool? isShowAllCustomer;
  int DuplicateLeadStatus = 0;
  //Used for Mobile APP - to fetch only single record
  String? UpdatedLeadId;
  String? BillingCompanyId;
  String? ProductLineId;
  LeadSearch();

  factory LeadSearch.fromJson(Map<String, dynamic> json) =>
      _$LeadSearchFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$LeadSearchToJson(this);
}

@JsonSerializable(explicitToJson: true) // LeadDetails same name as C#
class LeadDetails {
  LeadList? leadList;
  List<Dropdown>? lstBranchList;
  LookupDropDownList? lookupDroupDownList;
  bool? HasProductLine;
  List<LeadStatusViewModel>? Leadstatus;
  List<OrderProcessViewModel>? ProcessList;
  List<DropdownList>? CategoryList;
  LastApprovalDetailsModel? LastApprovalDetails;
  List<IDValuePair>? TerritoryList;
  List<DropdownList>? SubCategoryList;
  AddressModel? ShippingAddress;
  LeadDetails();
  Map<String, dynamic> toJson() => _$LeadDetailsToJson(this);
  factory LeadDetails.fromJson(Map<String, dynamic> json) =>
      _$LeadDetailsFromJson(json);
}

@JsonSerializable() // Dropdown same name as C#
class Dropdown {
  String? id;
  String? label;
  String? Email;
  String? get Id => id;
  String? get Name => label;
  Dropdown();
  Map<String, dynamic> toJson() => _$DropdownToJson(this);
  factory Dropdown.fromJson(Map<String, dynamic> json) =>
      _$DropdownFromJson(json);
}

@JsonSerializable() // DropdownList same name as C#
class DropdownList {
  String? Id;
  String? Name;
  String? dropdownName;
  String? TabName;
  bool? IsGSTEnable;
  String? ContactNo;
  String? ContactName;
  String? SubValue;
  String? ParentId;
  String? EmpNo;
  String? ID;
  String? LocaleString;
  bool? IsActive;
  String? ProductCategoryId;
  String? UserRoles;

  DropdownList();
  Map<String, dynamic> toJson() => _$DropdownListToJson(this);
  factory DropdownList.fromJson(Map<String, dynamic> json) =>
      _$DropdownListFromJson(json);
}

@JsonSerializable(explicitToJson: true) // LookupDropDownList same name as C#
class LookupDropDownList {
  List<DropdownList>? StateList;
  List<DropdownList>? DistrictList;
  List<DropdownList>? TalukaList;
  List<DropdownList>? CityList;
  LookupDropDownList();
  Map<String, dynamic> toJson() => _$LookupDropDownListToJson(this);
  factory LookupDropDownList.fromJson(Map<String, dynamic> json) =>
      _$LookupDropDownListFromJson(json);
}

@JsonSerializable() // LeadStatusViewModel same name as C#
class LeadStatusViewModel {
  String? Id;
  String? Name;
  String? ColorCode;
  int? Type;
  String? MappedProcessId;
  bool? IsDisableFields;
  String? ProcessStatusId;
  String? CustomerCategoryId;
  String? CustomerSubCategoryId;

  //used for Offline Mobile APP
  String? DependentStatusId;

  LeadStatusViewModel();

  Map<String, dynamic> toJson() => _$LeadStatusViewModelToJson(this);

  factory LeadStatusViewModel.fromJson(Map<String, dynamic> json) =>
      _$LeadStatusViewModelFromJson(json);
}

@JsonSerializable(
    explicitToJson:
        true) // OrderProcessViewModel same name as C# but few are commented
class OrderProcessViewModel {
  String? Id;
  String? ProcessId;
  String? ProcessStatusId;
  String? Name;
  String? ProcessName;
  String? Owner;
  List<String>? OwnerList;
  String? OwnerName;
  String? AssignTo;
  String? Remark;
  DateTime? ESD;
  DateTime? ECD;
  DateTime? ASD;
  DateTime? NewASD;
  bool? DocumentUploadRequired;
  String? Location;
  String? PortionName;
  String? TaskCategoryId;
  int? duration;
  String? DurationDay;
  String? OntimeDay;
  double? Progress;
  String? stESD;
  String? stECD;
  String? stASD;
  DateTime? ACD;
  String? stACD;
  String? JobId;
  String? OrderId;
  String? ColorCode;
  int? ProcessStatusType;
  int? OnTimeDays;
  int? EstimatedDays;
  // ProcessForId ProcessForId ;
  String? ProcessLineId;
  String? CreateJob;
  String? ParentProcessStatusId;
  String? ParentProcessStatusName;
  List<OrderProcessViewModel>? Child;
  // List<UserView> UserList ;
  int? ProcessStatusOrder;
  bool? SMS;
  String? TemplateId;
  bool? Email;
  double? TotalComponents;
  String? RoleId;
  // List<Document> ProcessDocuments ;
  String? DependentProcesses;
  String? CustomerSubCategoryId;
  String? CustomerCategoryId;
  int? EstDays;
  String? PortionId;
  String? OctabeesProcess;
  String? GovernmentProcess;
  int? DefoultDateTime;
  int? TotalProcessCount;
  bool? IsOpen = false;
  bool? IsMilestone;
  bool? IsParent = false;
  String? UnitOfMeasurement;
  String? WBSProcessStatusId;
  String? Value;
  String? ProcessNumber;
  OrderProcessViewModel();
  Map<String, dynamic> toJson() => _$OrderProcessViewModelToJson(this);
  factory OrderProcessViewModel.fromJson(Map<String, dynamic> json) =>
      _$OrderProcessViewModelFromJson(json);
}

@JsonSerializable(explicitToJson: true) // IDValuePair same name as C#
class IDValuePair {
  String? ID;
  String? IdString;
  String? Name;
  int? Order;
  String? EmployeeId;
  String? Template;
  bool? TermsTemplate;
  String? RefrenceId;
  String? WorkCenterId;
  String? ParentId;
  bool? IsProductSelected;
  String? CategoryType;
  String? BranchId;
  String? LookupCategoryId;
  String? Gender;
  String? UserType;
  String? ApprovalWorkflowId;
  bool? IsDefaultLocation;
  String? MaritalStatus;
  String? Id;
  String? SubValue;
  String? Value;
  bool? IsDelete;
  String? OrderNo;
  String? VehicalNumber;
  String? TransporterName;
  bool? IsActive;
  String? userId;
  IDValuePair();
  Map<String, dynamic> toJson() => _$IDValuePairToJson(this);
  factory IDValuePair.fromJson(Map<String, dynamic> json) =>
      _$IDValuePairFromJson(json);
}

@JsonSerializable() // StateViewModel same name as C#
class StateViewModel {
  String? Id;
  String? StateId;
  String? Name;
  String? ParentId;
  int? Order;
  StateViewModel();
  Map<String, dynamic> toJson() => _$StateViewModelToJson(this);
  factory StateViewModel.fromJson(Map<String, dynamic> json) =>
      _$StateViewModelFromJson(json);
}

@JsonSerializable() // DistrictViewModel same name as C#
class DistrictViewModel {
  String? Id;
  String? DistrictId;
  String? Name;
  String? ParentId;
  int? Order;
  DistrictViewModel();
  Map<String, dynamic> toJson() => _$DistrictViewModelToJson(this);
  factory DistrictViewModel.fromJson(Map<String, dynamic> json) =>
      _$DistrictViewModelFromJson(json);
}

@JsonSerializable() // DistrictViewModel same name as C#
class TalukaViewModel {
  String? Id;
  String? TalukaId;
  String? Name;
  String? ParentId;
  int? Order;
  TalukaViewModel();
  Map<String, dynamic> toJson() => _$TalukaViewModelToJson(this);
  factory TalukaViewModel.fromJson(Map<String, dynamic> json) =>
      _$TalukaViewModelFromJson(json);
}

@JsonSerializable() // CityViewModel same name as C#
class CityViewModel {
  String? Id;
  String? CityId;
  String? Name;
  String? ParentId;
  int? Order;
  CityViewModel();
  Map<String, dynamic> toJson() => _$CityViewModelToJson(this);
  factory CityViewModel.fromJson(Map<String, dynamic> json) =>
      _$CityViewModelFromJson(json);
}

@JsonSerializable() // CountryViewModel same name as C#
class CountryViewModel {
  String? CountryId = '';
  String? get Id => CountryId;
  String? Name;
  int? Order;
  CountryViewModel();
  Map<String, dynamic> toJson() => _$CountryViewModelToJson(this);
  factory CountryViewModel.fromJson(Map<String, dynamic> json) =>
      _$CountryViewModelFromJson(json);
}

//model for Business customer pop up
@JsonSerializable(explicitToJson: true) // CsvLead same name as C#
class CsvLead extends DatatableCommon {
  String? Id;
  String? ProductLineId;
  String? LeadPrefix;
  String? CustomerName;
  String? EmailId;
  String? ContactName;
  String? ContactNo;
  String? AlternateNo;
  String? CategoryName;
  String? Country;
  String? State;
  String? District;
  String? Taluka;
  String? City;
  String? Address1;
  String? Address2;
  String? Zipcode;
  String? AboutUs;
  String? AssignTo;
  double? LeadAmount;
  String? ProductLine;
  String? Status;
  String? ColorCode;
  String? LeadQuality;
  String? OtherSource;
  String? Dealer;
  String? Description;
  String? DealerName;
  String? FullCustomerName;
  String? FullAddress;
  int? IsLeadOwner;
  String? AllowDuplicateLead;
  String? SubCategory;
  String? LeadSource;
  String? WithCategory;
  String? WithoutCategory;
  int? Salutation;
  String? ProductCode;
  String? Qty;
  String? UOM;
  String? ProductDescription;
  int? EntityNo;
  String? EntityCode;
  String? CustomerCategoryId;
  String? CustomerSubCategoryId;
  String? get EntityPrefixNo {
    return '${EntityCode ?? ""}${EntityNo ?? ""}';
  }

  DateTime? LeadDate;
  String? stLeadDate;
  Map<String, String>? AdditionalFields;
  List<AdditionalFieldData>? additionalFieldsData;
  List<AdditionalFieldAnswerList>? additionalFieldAnswerList;
  String? Quotation;
  String? CustomerOrder;
  String? Costing;
  String? RegistrationNo;
  String? TaxNo;
  String? Products;
  String? CountryId;
  String? StateId;
  String? DistrictId;
  String? TalukaId;
  String? CityId;
  String? BillingCompany;
  String? AccountManagerName;
  String? Notes;
  String? EntityType;

  CsvLead();

  @override
  Map<String, dynamic> toJson() => _$CsvLeadToJson(this);

  factory CsvLead.fromJson(Map<String, dynamic> json) =>
      _$CsvLeadFromJson(json);
}

@JsonSerializable() // AdditionalFieldData same name as C#
class AdditionalFieldData {
  String? FieldName;
  String? Answer;

  AdditionalFieldData();

  Map<String, dynamic> toJson() => _$AdditionalFieldDataToJson(this);

  factory AdditionalFieldData.fromJson(Map<String, dynamic> json) =>
      _$AdditionalFieldDataFromJson(json);
}

@JsonSerializable() // AdditionalFieldAnswerList same name as C#
class AdditionalFieldAnswerList {
  String? Id;
  String? AdditionalFieldId;
  String? Answer;
  String? ReferenceId;
  String? PurchaseOrderId;
  String? FieldName;
  String? GroupId;
  String? GroupName;
  int? Order;
  String? AdditionalFieldsId;
  String? AdditionalFieldAnswerId;
  String? FieldType;
  bool? IsMandatory;
  AdditionalFieldAnswerList();
  Map<String, dynamic> toJson() => _$AdditionalFieldAnswerListToJson(this);
  factory AdditionalFieldAnswerList.fromJson(Map<String, dynamic> json) =>
      _$AdditionalFieldAnswerListFromJson(json);
}

@JsonSerializable() // DropdownSearch same name as C#
class DropdownSearch {
  String? Id;
  String? Type;
  String? BranchId;
  String? TabName;
  String? UserRole;
  String? OrderId;
  DropdownSearch();
  Map<String, dynamic> toJson() => _$DropdownSearchToJson(this);
  factory DropdownSearch.fromJson(Map<String, dynamic> json) =>
      _$DropdownSearchFromJson(json);
}

@JsonSerializable(explicitToJson: true) // DropDownDataList same name as C#
class DropDownDataList {
  List<DropdownList>? CategoryList;
  List<DropdownList>? SubCategoryList;
  List<DropdownList>? ProductLineList;
  List<DropdownList>? LeadQualityList;
  List<DropdownList>? LeadSourceList;
  List<DropdownList>? DealerList;
  List<DropdownList>? OwnerList;
  List<DropdownList>? ContractorList;
  List<DropdownList>? CallStatusList;
  List<DropdownList>? TaskCategoryList;
  List<DropdownList>? JobStatusList;
  List<DropdownList>? BranchLists;
  List<DropdownList>? EntityList;
  List<DropdownList>? ProductCategoryList;
  List<DropdownList>? ProductList;
  List<DropdownList>? ProductvariantList;
  List<DropdownList>? ChequeStatusTypeList;
  List<DropdownList>? WorkTypeList;
  List<DropdownList>? DesignationList;
  List<DropdownList>? EmployeeList;
  List<DropdownList>? LostReasonList;
  List<DropdownList>? CurrencyList;
  List<DropdownList>? TDSList;
  List<DropdownList>? TransportationTerms;
  List<DropdownList>? PaymentTerms;
  List<DropdownList>? TCSList;
  List<DropdownList>? CommissionTypeList;
  List<DropdownList>? CityList;
  List<DropdownList>? DepartmentList;
  List<DropdownList>? MappedTemplateList;
  List<DropdownList>? StateList;
  List<DropdownList>? KRAList;
  List<DropdownList>? TypeList;
  List<DropdownList>? BillingCompanyList;
  List<DropdownList>? DeactivatedOwnerList;
  List<DropdownList>? ProgressStatus;
  List<DropdownList>? CountryList;
  List<IDValuePair>? objSettingValues; // originally SystemSettingNameValue
  String? DealerId;
  DropDownDataList();
  Map<String, dynamic> toJson() => _$DropDownDataListToJson(this);
  factory DropDownDataList.fromJson(Map<String, dynamic> json) =>
      _$DropDownDataListFromJson(json);
}

@JsonSerializable() // ProductList same name as C#
class ProductList extends DatatableCommon {
  String? Id;
  String? Code;
  String? Name;
  String? ProductCategoryId;
  String? ProductManufacturerId;
  String? ProductManufacturer;
  double? Price;
  double? PurchasePrice;
  double? ProductRate;
  double? SalePrice;
  String? TaxPercentage;
  bool? IsForSale;
  bool? IsForPurchase;
  bool? IsForGroupProduct;
  String? GroupProductId;
  String? CreateById;
  String? CreatedDate;
  String? Description;
  int? CurrentStock;
  int? LowStockQuantity;
  String? HSNCode;
  String? TaxId;
  String? UnitOfMeasurement;
  String? UnitOfMeasurementString;
  String? ProductCategory;
  String? ProductCode;
  String? ProductVariantId;
  int? VariantNo;
  bool? IsForProduction;
  bool? IsForTrackInventory;
  bool? IsForBatchNo;
  bool? IsActive;
  String? UnitConvertionId;
  double? AvailableStock;
  String? ProductSerialId;
  String? ProductSerialNo;
  int? ProductNo;
  String? ProductPrefixNo;
  String? ImageName;
  String? ImageType;
  String? CustomerWarranty;
  String? CompanyWarranty;
  bool? IsKitProduct;
  bool? IsForTrackSerialNo;
  int? Class;
  bool? IsExcludeTax;
  String? Specification;
  bool? IsAsset;
  String? ProductLineId;
  String? PurchaseAccountId;
  String? SalesAccountId;
  double? Tolerance;
  bool? QcRequired;
  String? QcFormId;
  String? QcSamplingId;
  List<ApplicableUom>? ApplicableUomList;
  String? UnitConversionId;
  int? UOMDecimalPoint;
  String? ProductLine;
  bool? IsProductService;
  int? VariantCount;
  String? DealerWarranty;
  bool? IsLooseMaterial;
  String? MOSerialNoLabel;
  ProductList();
  factory ProductList.fromJson(Map<String, dynamic> json) =>
      _$ProductListFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$ProductListToJson(this);
}

@JsonSerializable() // ApplicableUom same name as C#
class ApplicableUom {
  String? get Id => UnitConversionId;
  String? UnitConversionId;
  String? LookupId;
  String? Name;
  double? UnitRate;
  bool? UnitOfMeasureMent;
  String? ProductId;
  int? Order;
  int? UOMDecimalPoint;
  ApplicableUom();
  factory ApplicableUom.fromJson(Map<String, dynamic> json) =>
      _$ApplicableUomFromJson(json);
  Map<String, dynamic> toJson() => _$ApplicableUomToJson(this);
}

@JsonSerializable() // CompetitorSearch same name as C#
class CompetitorSearch extends DataTableSearch {
  String? CompetitorId;
  String? ReferenceId;
  String? CompetitorName;
  String? Location;
  double? Amount;
  String? Remarks;
  CompetitorSearch();
  @override
  Map<String, dynamic> toJson() => _$CompetitorSearchToJson(this);
  factory CompetitorSearch.fromJson(Map<String, dynamic> json) =>
      _$CompetitorSearchFromJson(json);
}

@JsonSerializable(explicitToJson: true) // LeadDetailsInfo same name as C#
class LeadDetailsInfo {
  bool? IsProcessAvailable;
  String? Role;
  Lead? LeadData;
  List<OrderProcess>? lstOrderProcess = [];
  List<LeadAssignee>? LeadAssignees = [];
  List<AdditionalFieldAnswer>? AdditionalFieldAnswers = [];
  List<BillingProductModel>? ProductList = [];
  List<CompetitorDetails>? CompetitorList = [];
  NextActivity? NextActivityData;
  bool? IsDealerUser;
  LeadDetailsInfo();
  Map<String, dynamic> toJson() => _$LeadDetailsInfoToJson(this);
  factory LeadDetailsInfo.fromJson(Map<String, dynamic> json) =>
      _$LeadDetailsInfoFromJson(json);
}

@JsonSerializable(explicitToJson: true) // OrderProcess same name as C#
class OrderProcess extends BaseEntity {
  String? ProcessStatusId;
  String? Owner;
  DateTime? ESD;
  DateTime? ECD;
  DateTime? ASD;
  DateTime? ACD;
  String? JobId;
  String? OrderId;
  String? PortionId;
  String? UnitOfMeasurement;
  int? TotalComponents;
  String? Remark;
  String? Location;
  String? ProcessName;
  int? ProcessStatusOrder;
  String? ParentProcessStatusId;
  String? Name;
  Lead? LeadData;
  bool? CreateJob;
  String? ParentProcessName;
  bool? IsNewJob;
  String? OrderType;
  String? TaskCategoryId;
  List<ProcessTaskAssignees>? NewOwnerList;
  OrderProcess();
  @override
  Map<String, dynamic> toJson() => _$OrderProcessToJson(this);
  factory OrderProcess.fromJson(Map<String, dynamic> json) =>
      _$OrderProcessFromJson(json);
}

@JsonSerializable(explicitToJson: true) // Lead same name as C#
class Lead extends BaseEntity {
  int? LeadNo;
  String? LeadPrefix;
  String? BranchId;
  String? CompanyId;
  String? CompanyName;
  String? Email;
  String? ContactName;
  String? ContactNo;
  String? AlternateNo;
  String? Country;
  String? State;
  String? District;
  String? Taluka;
  String? City;
  String? Address1;
  String? Address2;
  String? Zipcode;
  String? AboutUs;
  String? LeadSourceOther;
  String? LeadStatus;
  String? AssignTo;
  String? CurrencyId;
  double? LeadAmount;
  String? Description;
  String? BusinessId;
  String? Category;
  String? ProductCategoryId;
  String? LeadQualityId;
  String? DealerId;
  DateTime? LeadDate;
  String? LostReason;
  bool? IsOpportunity;
  DateTime? EstimateClosingDate;
  String? TerritoryId;
  DateTime? NextFollowUpDate;
  String? TaskCategoryId;
  String? ConvertedLeadId;
  String? ConvertedLeadNo;
  String? SubCategory;
  String? AccountManagerName;
  bool? IsRequestForDuplicateLead = false;
  //? DuplicateLeadStatus= null;
  List<AdditionalFieldAnswer>? additionalFieldAnswer;
  bool? isLead;
  String? CustomerReference;
  String? TaxNo;
  String? RegistrationNo;
  int? Salutation;
  //Used for Offline MobileAPP
  String? ProductLineName;
  String? OfflineId;
  bool? IsDuplicateLead;
  String? ParentEntityId;
  String? BillingCompanyId;
  String? IndiaMart_Unique_Id;
  String? JustdialId;
  String? ProjectTitle;
  AddressModel? ShippingAddress;
  Lead();
  @override
  Map<String, dynamic> toJson() => _$LeadToJson(this);
  factory Lead.fromJson(Map<String, dynamic> json) => _$LeadFromJson(json);
}

@JsonSerializable() // LeadAssignee same name as C#
class LeadAssignee extends BaseEntity {
  String? LeadId;
  String? UserId;
  String? Comments;
  LeadAssignee();
  @override
  Map<String, dynamic> toJson() => _$LeadAssigneeToJson(this);
  factory LeadAssignee.fromJson(Map<String, dynamic> json) =>
      _$LeadAssigneeFromJson(json);
}

@JsonSerializable() // AdditionalFieldAnswer same name as C#
class AdditionalFieldAnswer extends BaseEntity {
  String? AdditionalFieldId;
  String? Answer;
  String? ReferenceId;
  String? AdditionalFieldName;
  AdditionalFieldAnswer();
  @override
  Map<String, dynamic> toJson() => _$AdditionalFieldAnswerToJson(this);
  factory AdditionalFieldAnswer.fromJson(Map<String, dynamic> json) =>
      _$AdditionalFieldAnswerFromJson(json);
}

@JsonSerializable(explicitToJson: true) //  C# => BillingProduct
class BillingProductModel extends BaseEntity {
  String? ReferenceId;
  String? ProductId;
  String? ProductVariantId;
  String? WarehouseId;
  String? Name;
  double? NoOfUnit;
  double? ClientRate;
  bool? Vatable;
  double? GSTAmount;
  int? DiscountType;
  double? DiscountAmount;
  double? TotalAmount;
  double? GST;
  double? CGSTPercent;
  double? CGSTAmount;
  double? SGSTPercent;
  double? SGSTAmount;
  double? ItemTotal;
  double? MNRERate;
  String? ItemHSNCode;
  String? ItemDescription;
  String? BusinessID;
  String? UnitConversionId;
  bool? IsExcludeTax;
  String? TaxHeader;
  String? AccountId;
  int? ProductOrder;
  double? ConvertedQty;
  String? ConvertedUOMId;
  String? InventoryId;
  String? DiscountPrice;
  List<OrderTaxComponentModel>? OrderTaxComponent;
  String? ProductUOMId;
  double? UnitConversionQty;
  String? RevisedReferenceId;
  String? UnitConversionUOM;
  bool? IsProductOrTCSTDSChange;
  BillingProductModel();
  @override
  Map<String, dynamic> toJson() => _$BillingProductModelToJson(this);
  factory BillingProductModel.fromJson(Map<String, dynamic> json) =>
      _$BillingProductModelFromJson(json);
}

@JsonSerializable() // CompetitorDetails same name as C#
class CompetitorDetails extends BaseEntity {
  String? CompetitorId;
  String? Location;
  double? Amount;
  String? Remarks;
  String? TenantId;
  String? ReferenceId;
  bool? IsOrderAssigned;
  int? Number = 0;
  String? CompetitorName;

  CompetitorDetails();

  @override
  Map<String, dynamic> toJson() => _$CompetitorDetailsToJson(this);

  factory CompetitorDetails.fromJson(Map<String, dynamic> json) =>
      _$CompetitorDetailsFromJson(json);
}

@JsonSerializable() // NextActivity same name as C#
class NextActivity extends BaseEntity {
  DateTime? NextActivityDate;
  String? ReferenceId;
  String? Remark;
  String? Module;
  NextActivity();
  @override
  Map<String, dynamic> toJson() => _$NextActivityToJson(this);

  factory NextActivity.fromJson(Map<String, dynamic> json) =>
      _$NextActivityFromJson(json);
}

@JsonSerializable() // ProcessTaskAssignees same name as C#
class ProcessTaskAssignees extends BaseEntity {
  String? AssignTo;
  String? ReferenceId;
  ProcessTaskAssignees();
  @override
  Map<String, dynamic> toJson() => _$ProcessTaskAssigneesToJson(this);
  factory ProcessTaskAssignees.fromJson(Map<String, dynamic> json) =>
      _$ProcessTaskAssigneesFromJson(json);
}

@JsonSerializable()
class CompetitorNames {
  String? Id;
  String? CompetitorName;
  String? ProductLineId;
  CompetitorNames();
  Map<String, dynamic> toJson() => _$CompetitorNamesToJson(this);
  factory CompetitorNames.fromJson(Map<String, dynamic> json) =>
      _$CompetitorNamesFromJson(json);
}

@JsonSerializable() //  C# model Name => AdditionalFieldList
class AdditionalFieldListModel {
  String? Id;
  String? FieldName;
  String? FieldType;
  String? Type;
  String? OptionalValue;
  String? FieldFor;
  int? Order;
  String? GroupId;
  //  AdditionalFieldType AdditionalFieldType= null;
  //  List<GroupFieldList> GroupFieldList= null;
  String? GroupName;
  bool? IsMandatory;
  bool? IsReadOnly;
  String? AdditionalFieldAnswerId;
  String? ProductLineId;
  String? CustomerCategoryId;
  String? CustomerSubCategoryId;
  List<AddConsumerNoDataVM>? AddConsumerNoData;
  String? DefaultValue;
  AdditionalFieldListModel();
  Map<String, dynamic> toJson() => _$AdditionalFieldListModelToJson(this);
  factory AdditionalFieldListModel.fromJson(Map<String, dynamic> json) =>
      _$AdditionalFieldListModelFromJson(json);
}

@JsonSerializable() //  C# model Name => TerritorySerachViewModel
class TerritorySerachViewModel {
  List<String> ProductLineIds = [];
  List<String> CategoryIds = [];
  TerritorySerachViewModel();
  Map<String, dynamic> toJson() => _$TerritorySerachViewModelToJson(this);
  factory TerritorySerachViewModel.fromJson(Map<String, dynamic> json) =>
      _$TerritorySerachViewModelFromJson(json);
}

@JsonSerializable() //  C# model Name => LeadAssigneeSearch
class LeadAssigneeSearch {
  String? SubCategoryId;
  String? CategoryId;
  String? ProductLineId;
  String? CountryId;
  String? StateId;
  String? CityId;
  String? TicketCategoryId;
  String? ProductCategoryId;
  String? ProductVariantId;
  String? TerritoryId;
  LeadAssigneeSearch();
  Map<String, dynamic> toJson() => _$LeadAssigneeSearchToJson(this);
  factory LeadAssigneeSearch.fromJson(Map<String, dynamic> json) =>
      _$LeadAssigneeSearchFromJson(json);
}

@JsonSerializable(explicitToJson: true) // ViewLeadDetailsModel same name in C#
class ViewLeadDetailsModel {
  String? Id;
  String? CompAddress;
  String? ContactName;
  String? StatusName;
  String? TaskCategory;
  String? ContactNo;
  String? Email;
  String? Description;
  String? LeadAmount;
  String? BranchId;
  String? LeadQuality;
  String? ProductCategory;
  String? ColorCode;
  String? FieldName;
  String? Answer;
  DateTime? LeadDate;
  String? Category;
  String? CompanyId;
  String? ProductCategoryId;
  String? LeadAssignees;
  String? LeadCreatedBy;
  String? CostingStatusName;
  bool? CostingPriceType = false;
  String? ProductLineId;
  String? CompanyName;
  String? CustomerName;
  int? CountLeadCToOrder = 0;
  bool? IsLeadApplyToCo = false;
  String? CustomerEmailId;
  int? LeadNo = 0;
  String? LeadPrefix;
  String? SubCategory;
  bool? IsGeoLocationAvailable = false;
  String? TerritoryId;
  String? AboutUs;
  String? LeadSourceOther;
  String? DealerId;
  String? LeadStatus;
  bool? IsDisableFields;
  String? ConvertedLeadNo;
  List<CompetitorDataListModel>? CompetitorDataList;
  List<BillingProductListModel>? BillingProductListing;
  List<ViewAdditinalFieldDetails>? AdditionalFieldList;
  List<AdditionalFieldGroupModel>? AdditionalFieldGroup;
  List<DateWiseNoteList>? NoteList = [];
  LastApprovalDetailsModel? LastApprovalDetails;
  DateTime? CreatedDate;
  String? stCreatedDate;
  String? CategoryName;
  String? SubCategoryName;
  String? LeadSource;
  String? CustomerReference;
  String? ChannelPartner;
  ViewLeadDetailsModel();

  Map<String, dynamic> toJson() => _$ViewLeadDetailsModelToJson(this);

  factory ViewLeadDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$ViewLeadDetailsModelFromJson(json);
}

@JsonSerializable() //C# name=> CompetitorDataList
class CompetitorDataListModel {
  String? CompetitorId;
  String? Id;
  String? CompetitorName;
  String? Location;
  double? Amount;
  String? Remarks;
  bool? IsOrderAssigned;
  int? Number;
  String? ReferenceId;

  CompetitorDataListModel();

  Map<String, dynamic> toJson() => _$CompetitorDataListModelToJson(this);

  factory CompetitorDataListModel.fromJson(Map<String, dynamic> json) =>
      _$CompetitorDataListModelFromJson(json);
}

@JsonSerializable(explicitToJson: true) //C# name=> AdditionalFieldGroup
class AdditionalFieldGroupModel {
  String? GroupName;
  List<ViewAdditinalFieldDetails>? AdditionalFieldList;
  List<AdditionalFieldListModel>? AdditionalFieldWithAns;
  AdditionalFieldGroupModel();
  Map<String, dynamic> toJson() => _$AdditionalFieldGroupModelToJson(this);
  factory AdditionalFieldGroupModel.fromJson(Map<String, dynamic> json) =>
      _$AdditionalFieldGroupModelFromJson(json);
}

@JsonSerializable(explicitToJson: true) // DateWiseNoteList same name in C#
class DateWiseNoteList {
  DateTime? Date;
  String? CDate;
  List<NoteListModel>? NoteList;
  DateWiseNoteList();
  factory DateWiseNoteList.fromJson(Map<String, dynamic> json) =>
      _$DateWiseNoteListFromJson(json);
  Map<String, dynamic> toJson() => _$DateWiseNoteListToJson(this);
}

@JsonSerializable() //C# name=> NoteList
class NoteListModel {
  String? Id;
  String? CreatedBy;
  DateTime? CreatedDate;
  String? NoteTitle;
  String? NoteContent;
  String? CTime;
  bool? NoteByCustomer;
  NoteListModel();
  Map<String, dynamic> toJson() => _$NoteListModelToJson(this);
  factory NoteListModel.fromJson(Map<String, dynamic> json) =>
      _$NoteListModelFromJson(json);
}

//Not in C# but created for layout
class CategoryModel {
  late int id;
  late String name;
  IconData? icons;
  late String screenCode;
  late String color;
  // late String accessCode;
  late String optionalScreenCode;
  CategoryModel({
    required this.id,
    required this.name,
    this.icons,
    required this.screenCode,
    this.optionalScreenCode = '',
    this.color = '',
    // required this.accessCode,
  });
}

@JsonSerializable()
class BranchList {
  //same as CustomBranchList in C# with added params
  String? id;
  String? get Id => id;
  String? get Name => label;
  bool? IsDefault;
  bool SELECTED = false;
  String? label;
  List<String>? BranchLocationList;
  List<BranchLocationModel>? BranchLocationSelectedList;

  BranchList();
  Map<String, dynamic> toJson() => _$BranchListToJson(this);
  factory BranchList.fromJson(Map<String, dynamic> json) =>
      _$BranchListFromJson(json);
}

@JsonSerializable() //same as BranchLocationModel in C#
class BranchLocationModel {
  String? Id;
  String? LocationCode;
  String? ContactName;
  String? ContactNo;
  bool? IsGSTEnable;
  String? GSTINNo;
  String? Address1;
  String? Address2;
  String? Country;
  String? State;
  String? District;
  String? Taluka;
  String? City;
  String? Zipcode;
  List<DropdownList>? StateData;
  List<DropdownList>? DistrictData;
  List<DropdownList>? TalukaData;
  List<DropdownList>? CityData;
  String? BranchName;
  String? EWBUserName;
  String? EWBPassword;
  bool? IsPasswordEncrypted;
  String? EINVUserName;
  String? EINVPassword;

  bool? IsEINVPasswordEncrypted;

  BranchLocationModel();

  Map<String, dynamic> toJson() => _$BranchLocationModelToJson(this);
  factory BranchLocationModel.fromJson(Map<String, dynamic> json) =>
      _$BranchLocationModelFromJson(json);
}

@JsonSerializable() // same name as C#
class RightsViewModel {
  List<userRights> UserRights = [];
  List<userRights> CustomerRights = [];
  List<userRights> CustomerSpecificRights = [];
  RightsViewModel();
  Map<String, dynamic> toJson() => _$RightsViewModelToJson(this);
  factory RightsViewModel.fromJson(Map<String, dynamic> json) =>
      _$RightsViewModelFromJson(json);
}

@JsonSerializable() // C# => UserRights
class userRights {
  String ScreenId = '';
  String ModuleId = '';
  String ScreenCode = '';
  String RightCode = '';
  bool Value = false;
  userRights();
  Map<String, dynamic> toJson() => _$userRightsToJson(this);
  factory userRights.fromJson(Map<String, dynamic> json) =>
      _$userRightsFromJson(json);
}

@JsonSerializable() // same name as C#
class ModuleSubScreens {
  String ScreenId = '';
  String Name = '';
  String ModuleId = '';
  String ScreenCode = '';
  bool? IsHidden;
  String? TenantId = '';
  ModuleSubScreens();
  Map<String, dynamic> toJson() => _$ModuleSubScreensToJson(this);
  factory ModuleSubScreens.fromJson(Map<String, dynamic> json) =>
      _$ModuleSubScreensFromJson(json);
}

@JsonSerializable() //  C# => BillingCompanyList
class BillingCompanyListModel {
  String? Id = '';
  String BranchName = '';
  String get Name => BranchName;
  bool? IsGSTEnable;
  bool? IsBillingCompany;
  bool? IsDefaultLocation;
  String? BranchId = '';
  BillingCompanyListModel();
  Map<String, dynamic> toJson() => _$BillingCompanyListModelToJson(this);
  factory BillingCompanyListModel.fromJson(Map<String, dynamic> json) =>
      _$BillingCompanyListModelFromJson(json);
}

@JsonSerializable()
class LoginResponseViewModel {
  // C# => TenantViewModel
  String? TenantId;
  String? LogoPath;
  String? TenantCode;
  String? LocalCountry;
  bool? IsCustomerPortalEnabled;
  String? BackGroundImageURL;
  String? URL;
  LoginResponseViewModel();
  Map<String, dynamic> toJson() => _$LoginResponseViewModelToJson(this);
  factory LoginResponseViewModel.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseViewModelFromJson(json);
}

@JsonSerializable(explicitToJson: true) //same as ExtraChargeDataViewModel in C#
class ExtraChargeDataViewModel {
  String? ChargeId;
  String? Name;
  String? Id;
  String? ChargeAmount;
  bool? IsCOCharge;
  int? Effect;
  double? ChargePrice;
  String? ProductId;
  String? ProductName;
  String? ShowEffect;
  double? FromQty;
  double? ToQty;
  String? CategoryId;
  String? ExtraChargeId;
  String? ProductVariantId;
  bool? OnSubTotal;
  bool? NotCalculateCharge;
  String? OrderId;
  String? PurchaseOrderId;
  String? Tax;
  String? ShowChargePrice;
  bool? DefaultLoad;
  int? ChargeType;
  bool? IsReadonlyCharge;
  bool? IsApplyBillCharge;
  bool? NotCalculatecharge;
  List<TaxComponentView>? OrderTaxComponents;
  List<ExtraChargeDataViewModel>? ExtraChargeList;
  List<IDValuePair>? GSTData;
  List<String>? GSTStringData;
  String? DeductionType;

  ExtraChargeDataViewModel();

  Map<String, dynamic> toJson() => _$ExtraChargeDataViewModelToJson(this);
  factory ExtraChargeDataViewModel.fromJson(Map<String, dynamic> json) =>
      _$ExtraChargeDataViewModelFromJson(json);
}

@JsonSerializable(explicitToJson: true) //same as OrderDetails in C#
class OrderDetails {
  bool? IsTaxEnable;
  OrderListModel? OrderList;
  List<Dropdown>? lstAssignToList;
  LookupDropDownList? lookupDroupDownList;
  LookupDropDownList? ImplAgenyDroupDownList;
  bool? HasProductLine;
  List<BillingProductListModel>? BillingProductList;
  List<TaxComponentView>? OrderTaxComponents;
  ShippingAddressModel? ShippingAddress;
  List<ProcessStatusView>? OrderStatus;
  List<ExtraChargeDataViewModel>? OrderExtracharge;
  List<CommonIdNamePair>? UserList;
  List<CommonIdNamePair>? CurrencyList;
  // List<PaymentViewModel>? Payment;
  double? DueAmount;
  // List<CustomerList> ?EntityList;
  List<ExtraChargeDataViewModel>? ExtrachargeList;
  // List<ProductList>? ProductList;
  List<BillingCompanyListModel>? BillingCompanyList;
  List<IDValuePair>? TaxList;
  List<IDValuePair>? SystemSettingList;
  List<IDValuePair>? SubCategoryList;
  List<IDValuePair>? ProductLineList;
  List<OrderProcessViewModel>? ProcessList;
  // List<SubsidyChargeModel> OrderSubsidyCharges;
  bool? HasSubsidyCharges;
  List<DropdownList>? CategoryList;
  bool? InvoiceFromCO;
  LastApprovalDetailsModel? LastApprovalDetails;
  List<IDValuePair>? TerritoryList;

  double? TotalInvoiceAmount;
  double? TotalOrderAmount;

  List<AdditionalFieldAnswerList>? SubsidyValues;
  List<ExpenseBookingMappedPOViewModel>? SelectedPOList;
  bool? AMCConverted;
  OrderDetails();
  Map<String, dynamic> toJson() => _$OrderDetailsToJson(this);
  factory OrderDetails.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailsFromJson(json);
}

@JsonSerializable()
class ShippingAddressModel extends BaseEntity {
  String? AddressType;
  String? AddressLine1;
  String? AddressLine2;
  String? City;
  String? State;
  String? Country;
  String? District;
  String? Taluka;
  String? ZipCode;
  String? ReferenceId;
  String? ConsigneeId;
  String? ConsigneeName;
  String? ContactNo;
  List<DropdownList>? StateList;
  List<DropdownList>? DistrictList;
  List<DropdownList>? TalukaList;
  List<DropdownList>? CityList;
  String? GSTNumber;
  String? FullAddress;
  ShippingAddressModel();
  @override
  Map<String, dynamic> toJson() => _$ShippingAddressModelToJson(this);
  factory ShippingAddressModel.fromJson(Map<String, dynamic> json) =>
      _$ShippingAddressModelFromJson(json);
}

@JsonSerializable() // OrderDetailsInfo same name C#
class OrderDetailsInfo {
  OrderModel? OrderData;
  List<OrderProcess>? lstOrderProcess;
  List<BillingProductModel>? BillingProduct;
  // List<BillingInventory>? BillingInventory;
  String? OrderPrefixNo;
  String? InventoryIdsforBill;
  String? Role;
  List<OrderAssigneesModel>? OrderAssignees;
  List<TwoIds>? ProductsListforPR;
  entity? Entity;
  bool? IsDealerUser;
  bool? BudgetAmountValidation;

  OrderDetailsInfo();

  factory OrderDetailsInfo.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailsInfoFromJson(json);

  Map<String, dynamic> toJson() => _$OrderDetailsInfoToJson(this);
}

@JsonSerializable() // C# => OrderAssignees
class OrderAssigneesModel extends BaseEntity {
  String? OrderId;
  String? UserId;
  String? Comments;
  OrderAssigneesModel();

  factory OrderAssigneesModel.fromJson(Map<String, dynamic> json) =>
      _$OrderAssigneesModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$OrderAssigneesModelToJson(this);
}

@JsonSerializable()
class TwoIds {
  // same as C# TwoIds
  String? Id1;
  String? Id2;
  TwoIds();
  factory TwoIds.fromJson(Map<String, dynamic> json) => _$TwoIdsFromJson(json);

  Map<String, dynamic> toJson() => _$TwoIdsToJson(this);
}

@JsonSerializable() //C# =>  Order
class OrderModel extends BaseEntity {
  int? OrderNo;
  String? OrderPrefix;
  String? EntityId;
  String? OrderType;
  String? BranchId;
  String? ProcessStatusId;
  String? CategoryId;
  String? Memo;
  String? BillingCompanyId;
  String? BillNumber;
  DateTime? ExpiryDate;
  DateTime? OrderDate;
  DateTime? DeliveryDate;
  DateTime? DispatchDate;
  String? ConvertReferenceId;
  String? ProductLineId;
  bool? IsProforma;
  double? TotalAmount;
  String? PONumber;
  String? DealerId;
  String? CreditOrderID;
  String? ContractorId;
  DateTime? PODate;
  DateTime? ProjectStartDate;
  DateTime? Projectcompletiondate;
  bool? IsSubOrder;
  String? Currency;
  String? CostingId;
  String? ProjectName;
  String? TenderNumber;
  String? ImplAgencyName;
  String? LOI;
  DateTime? LOIDate;
  String? WorkOrderNo;
  DateTime? WorkOrderDate;
  DateTime? WorkOrderLastDate;
  String? EWayBillNumber;
  bool? IsTallyExport;
  String? WorkOrderId;
  String? BeneficiaryCategoryId;
  String? RegistrationId;
  String? ProjectTitle;
  String? Remark;
  double? PlantCapacity;
  double? ProjectQty;
  String? ProjectUOMId;
  double? Margin;
  String? SubCategoryId;
  int? PlannedUnit;
  String? TDSAccountId;
  double? TDSAmount;
  String? BOMId;
  DateTime? BillDate;
  String? CreditDays;
  String? TransportationTermId;
  String? PaymentTermId;
  int? MarginType;
  String? TerritoryId;
  String? OrderSourceId;
  String? OrderOtherSource;
  bool? IsCommission;
  String? CommissionType;
  String? CommissionTo;
  double? CommissionAmount;
  String? CommissionToId;
  String? COToQuoteId;
  String? ConvertedOrderNo;
  String? ConvertedReferenceIds;
  String? COPrefixNo;
  bool? IsPosted;
  bool? IsPurchaseExpense;
  int? QuotationVersion;
  bool? CostingPriceType;
  String? ExpenseAccountId;
  String? PaymentAccountId;
  String? GSTNumber;
  int? GSTTreatment;
  bool? IsSubmitted;
  bool? IsCancelled;
  int? PaymentStatus;
  bool? IsAmountRoundOf;
  DateTime? EstClosingDate;
  double? ClosingProbability;
  String? LostReason;
  bool? IsServiceReturn;
  String? TCSAccountId;
  double? TCSAmount;
  bool? IsClosed;
  int? UserType;
  String? InvoiceId;
  String? ImplAgencyAdd1;
  String? ImplAgencyAdd2;
  String? ImplAgencyCountryId;
  String? ImplAgencyStateId;
  String? ImplAgencyDistrictId;
  String? ImplAgencyTalukaId;
  String? ImplAgencyCityId;
  String? ImplAgencyZipCode;
  String? ImplAgencyContactName;
  String? ImplAgencyContactNo;
  String? ImplAgencyGSTNumber;
  String? IRNNo;
  String? EInvQRCode;
  bool? IsLetterMailSend;
  DateTime? ProjectActualStartDate;
  DateTime? ProjectActualEndDate;
  DateTime? ProjectEstStartDate;
  DateTime? ProjectEstEndDate;
  double? CurrencyConvertRate;
  bool? IsProductOrTCSTDSChange;
  DateTime? InvoiceDueDate;
  String? UserTeamId;
  bool? CompanyExpenseType;
  bool? IsSplitProduct;
  OrderModel();

  factory OrderModel.fromJson(Map<String, dynamic> json) =>
      _$OrderModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$OrderModelToJson(this);
}

@JsonSerializable() // same Name as C# =>  CommonDropdownListViewModel
class CommonDropdownListViewModel {
  List<DropdownList>? CurrencyList;
  List<BillingCompanyListModel>? BillingCompanyList;
  List<IDValuePair>? UnitOfMeasurementList;
  CommonDropdownListViewModel();

  factory CommonDropdownListViewModel.fromJson(Map<String, dynamic> json) =>
      _$CommonDropdownListViewModelFromJson(json);

  Map<String, dynamic> toJson() => _$CommonDropdownListViewModelToJson(this);
}

@JsonSerializable() //  C# =>  Address
class AddressModel extends BaseEntity {
  String? AddressType;
  String? AddressLine1;
  String? AddressLine2;
  String? City;
  String? State;
  String? Country;
  String? District;
  String? Taluka;
  String? ZipCode;
  String? ReferenceId;
  String? ConsigneeId;
  String? ConsigneeName;
  String? GSTNumber;
  String? ContactNo;
  AddressModel();

  factory AddressModel.fromJson(Map<String, dynamic> json) =>
      _$AddressModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$AddressModelToJson(this);
}

@JsonSerializable() //  C# =>  OrderExtraCharges
class OrderExtraCharges extends BaseEntity {
  String? ExtraChargeId;
  String? OrderId;
  String? ChargeAmount;
  String? ProductId;
  double? FromQty;
  double? ToQty;
  bool? OnSubTotal;
  double? ChargePrice;
  List<OrderTaxComponentModel>? OrderTaxComponent;
  String? RevisedReferenceId;
  bool? IsProductOrTCSTDSChange;
  OrderExtraCharges();

  factory OrderExtraCharges.fromJson(Map<String, dynamic> json) =>
      _$OrderExtraChargesFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$OrderExtraChargesToJson(this);
}

@JsonSerializable() //  C# =>  ExtraChargeListModel same Name
class ExtraChargeListModel {
  String? Id;
  String? ChargeId;
  String? ChargeAmount;
  String? Chargepricing;
  int? Effect;
  String? Name;
  String? ProductId;
  double? FromQty;
  double? ToQty;
  bool? OnSubTotal;
  bool? DefaultLoad;
  String? ProductVariantId;
  String? CustomerSubCategoryId;
  String? CustomerCategoryId;
  String? OrderId;
  String? ExtraChargeId;
  String? Tax;
  bool? IsReadonlyCharge;
  String? RevisedReferenceId;
  bool? IsApplyBillCharge;
  ExtraChargeListModel();

  factory ExtraChargeListModel.fromJson(Map<String, dynamic> json) =>
      _$ExtraChargeListModelFromJson(json);

  Map<String, dynamic> toJson() => _$ExtraChargeListModelToJson(this);
}

@JsonSerializable() //  C# =>  ApproveModel same Name
class ApproveModel {
  String? ApprovalTypeName;
  String? NameToShow;
  int? ApprovalTypes;
  int? TotalApprovals;
  List<String>? ReferenceIdList;

  ApproveModel();

  factory ApproveModel.fromJson(Map<String, dynamic> json) =>
      _$ApproveModelFromJson(json);

  Map<String, dynamic> toJson() => _$ApproveModelToJson(this);
}

@JsonSerializable() //  C# =>  ApprovalListApp same Name
class ApprovalListApp {
  String? Id;
  String? OrderNo;
  String? CustomerName;
  String? LeaveType;
  String? EmpName;
  String? LeavePeriod;
  DateTime? FromDate;
  DateTime? ToDate;
  String? StatusId;
  String? ApprovalWorkFlowId;
  String? StatusName;
  String? ExpenseName;
  double? Amount;
  String? ExpenseCategory;
  String? RequestedBy;
  DateTime? EDate;
  DateTime? AppliedDate;
  double? ActualLeaves;
  String? Comments;
  String? CurrencySign;
  DateTime? CreatedDate;
  String? EmployeeId;
  String? ColorCode;
  String? VendorName;
  ApprovalListApp();

  factory ApprovalListApp.fromJson(Map<String, dynamic> json) =>
      _$ApprovalListAppFromJson(json);

  Map<String, dynamic> toJson() => _$ApprovalListAppToJson(this);
}

@JsonSerializable() //  C# =>  InventoryTransactionList same Name
class InventoryTransactionList {
  List<InventoryHistory>? _InventoryHistory;
  List<InventoryHistory>? get inventoryHistory => _InventoryHistory;
  List<MRTransactionListVM>? _MRCreatedList;
  List<MRTransactionListVM>? get MRCreatedList => _MRCreatedList;
  List<PRTransactionList>? _PRCreatedList;
  List<PRTransactionList>? get PRCreatedList => _PRCreatedList;

  InventoryTransactionList();

  factory InventoryTransactionList.fromJson(Map<String, dynamic> json) =>
      _$InventoryTransactionListFromJson(json);

  Map<String, dynamic> toJson() => _$InventoryTransactionListToJson(this);
}

@JsonSerializable() //  C# =>  MRTransactionList  Name
class MRTransactionListVM {
  String? Id;
  String? MaterialRequisitionPrefixNo;
  String? WarehouseName;
  String? StatusName;
  String? ColorCode;
  String? RequestedBy;
  String? RequestedDate;
  String? ApprovedBy;
  MRTransactionListVM();

  factory MRTransactionListVM.fromJson(Map<String, dynamic> json) =>
      _$MRTransactionListVMFromJson(json);

  Map<String, dynamic> toJson() => _$MRTransactionListVMToJson(this);
}

@JsonSerializable() //  C# =>  InventoryHistory same Name
class InventoryHistory {
  String? Id;
  String? InventoryId;
  String? InventoryDate;
  String? PODateString;
  String? InvoiceDateString;
  DateTime? InventoryDate1;
  String? DriverName;
  String? Name;
  String? VehicalNumber;
  int? InventoryStatus;
  String? Status;
  String? ReceiptNumber;
  String? InvoiceNo;
  DateTime? InvoiceDate;
  String? VendorId;
  String? PONumber;
  DateTime? PODate;
  String? CustomerId;
  int? InventoryNo;
  double? Adjustment;
  double? TotalReturnedQty;
  double? Price;
  String? Label;
  String? HSNCode;
  String? WarehouseID;
  String? Reason;
  DateTime? ETA;
  String? TrackingLink;
  String? LRNumber;
  String? InsuranceCompany;
  String? InsuranceNo;
  DateTime? BookDispatchDate;

  DateTime? ReceivedDate;
  String? ReceivedBy;
  String? ReceivedByName;
  String? InventoryAdjustementId;
  double? ReceivedQuantity;
  double? ReceiveQuantity;
  String? TaxPercentage;
  int? TotalProductSerial;
  double? InvBookQty;
  String? UnitConversionId;
  String? UnitConversionUOM;
  String? ProductCategory;
  double? ActualQuantity;
  String? ActualUnit;
  String? ProductId;
  String? ProductVariantId;
  String? ProductReasonId;
  String? ProductReason;
  String? PSerialNo;
  String? CustomerWarranty;
  String? CompanyWarranty;

  String? FromWarehouse;
  String? ToWarehouse;
  String? FromWarehouseCode;

  String? ToWarehouseCode;
  double? PendBookedQty;
  double? ReleasedQty;
  int? Quantity;
  String? PurchaseOrderID;
  String? SalesOrderId;
  String? BillNumber;
  String? DeliveryType;
  String? EwayBill;
  String? InventoryCreatedBy;

  String? FromWarehouseAddress;
  String? ToWarehouseAddress;

  String? FromWarehouseCompanyName;
  String? ToWarehouseCompanyName;
  String? FromWarehouseAddress1;
  String? ToWarehouseAddress1;
  String? FromWarehouseAddress2;
  String? ToWarehouseAddress2;
  String? FromWarehouseZipCode;
  String? ToWarehouseZipCode;
  String? FromWarehouseState;
  String? ToWarehouseState;
  String? FromWarehouseCity;
  String? ToWarehouseCity;
  String? TransportationId;
  bool? BatchNoEnable;
  bool? IsForTrackSerialNo;

  String? FromWarehouseCountryName;
  String? ToWarehouseCountryName;

  String? CompanyName;
  String? ContactName;

  String? DriverNumber;
  String? TransporterGSTNo;
  String? Freight;
  String? TransporterName;
  String? PackagingType;

  double? NoOfUnit;
  double? OrderQuantity;
  String? InventoryReason;
  double? ReceivedPrice;
  String? ReferenceNumber;
  String? TallyInvoiceNo;
  String? FullName;
  String? TransportationName;
  String? OrderNumber;
  double? PendingInwardQty;

  String? CreatedByName;
  DateTime? CreatedDate;
  String? TrackingLink1;
  String? TrackingLink2;
  String? TrackingLink3;
  int? UOMDecimalPoint;

  String? CreatedDateDateString;

  String? CustomerName;

  int? InvoiceCount;
  String? ContractorName;
  String? ContractorId;
  String? QcStatus;
  String? EntityGSTNumber;
  double? TotalPOBillQty;
  int? ReplacementType;
  String? DeliveryStatus;
  String? DeliveryStatusId;
  DateTime? DeliveredDate;
  String? stDeliveredDate;
  String? OrderId;
  bool? IsTransferStock;
  String? WarehouseName;
  String? OrderNo;
  bool? Replacementflg;

  String? StatusColor;
  InventoryHistory();

  factory InventoryHistory.fromJson(Map<String, dynamic> json) =>
      _$InventoryHistoryFromJson(json);

  Map<String, dynamic> toJson() => _$InventoryHistoryToJson(this);
}

@JsonSerializable() //C# =>  InventorySearch
class InventorySearch extends DataTableSearch {
  String? WarehouseID;
  DateTime? InventoryDate;
  DateTime? InventoryToDate;
  String? CustomerName;
  String? InvoiceNo;
  String? UserId;
  String? ProductCategoryId;
  int? StatusId;
  int? SerialNumberStatus;
  int? InventoryStatus;
  String? UserRole;
  String? EntityId;
  String? ProductVariantId;
  String? ProjectId;
  String? ProductVarinatName;
  InventorySearch();

  factory InventorySearch.fromJson(Map<String, dynamic> json) =>
      _$InventorySearchFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$InventorySearchToJson(this);
}

@JsonSerializable() //C# =>  InventoryList
class InventoryList extends DatatableCommon {
  String? Id;
  DateTime? InventoryDate;
  String? WarehouseID;
  String? WarehouseName;
  String? WarehouseLocation;
  String? WarehouseCode;
  String? ProductId;
  String? ProductName;
  int? Quantity;
  double? Rate;
  String? ProductCategory;
  String? UnitOfMeasurement;
  String? ProductCategoryName;
  int? InventoryStatus;
  String? Notes;
  String? SalesOrder;
  String? PurchaseOrder;
  String? ManufacturingOrder;
  String? ReceiptNumber;
  String? PONumber;
  String? InvoiceNo;
  String? CustomerName;
  String? VendorName;
  String? EntityCustomerName;
  String? EntityVendorName;
  String? CustomerId;
  String? VendorId;
  int? InventoryNo;
  String? SalesOrderID;
  String? PurchaseOrderID;
  String? InventoryId;
  int? SoOrderNo;
  int? PoOrderNo;
  int? MoOrderNo;
  int? TotalProductSerial;
  double? Adjustment;
  bool? IsManufacture;
  String? MoOrderNo2;
  String? ProductCategoryId;
  String? BookManufactuingOrder;
  int? BookManufactuingOrderNo;
  bool? IsReturn;
  bool? IsOpenStock;
  String? ColorCode;
  String? InventoryDateString;
  bool? IsTransferStock;
  String? AssemblingDisassemblingId;
  String? QcStatus;
  String? ReplacementNo;
  int? ReplacementType;
  bool? IsSiteWarehouse;
  String? SiteWHOrderNo;
  String? statusColor;
  String? statusName;
  String? DCNReceiveId;
  bool? Status;
  bool? IsApproval;
  
  InventoryList();

  factory InventoryList.fromJson(Map<String, dynamic> json) =>
      _$InventoryListFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$InventoryListToJson(this);
}

enum InventoryStatusEnum {
  //C# => InventoryStatus
  Add(1), // Add  Return
  Remove(2), // Dispatch
  Move(3),
  Book(4),
  Scrap(5),
  Release(6),
  StockRemove(7),
  Consume(8);

  const InventoryStatusEnum(this.value);
  final num value;
}

@JsonSerializable(explicitToJson: true) //C# =>  InventoryEditDetail
class InventoryEditDetail {
  InventoryViewModelVM? InventoryViewModel;
  List<ProductAttributeListModel>? ProductAttributeList;
  List<ProductBatchViewModalVM>? ProductBatchList;
  InventoryEditDetail();

  factory InventoryEditDetail.fromJson(Map<String, dynamic> json) =>
      _$InventoryEditDetailFromJson(json);

  Map<String, dynamic> toJson() => _$InventoryEditDetailToJson(this);
}

@JsonSerializable(explicitToJson: true) //C# =>  InventoryViewModel changed
class InventoryViewModelVM {
  String? Id;
  String? CreatedBy;
  DateTime? CreatedDate;
  String? UpdatedBy;
  DateTime? UpdatedDate;
  DateTime? InventoryDate;
  String? WarehouseID;
  String? ToWarehouseID;
  String? InvoiceNo;
  DateTime? InvoiceDate;
  String? VendorId;
  bool? IsReturn;
  String? ReturnInvoiceReceiptNo;
  String? PONumber;
  DateTime? PODate;
  String? CustomerId;
  String? DriverName;
  String? VehicalNumber;
  int? InventoryNo;
  String? ReceiptNumber;
  String? SalesOrderID;
  DateTime? ETA;
  String? TrackingLink;
  String? PurchaseOrderID;
  String? Reason;
  String? BranchId;
  String? WarehouseLocationId;
  DateTime? ReceivedDate;
  String? ReceivedBy;
  String? SearchCompanyName;
  String? EntityId;
  bool? IsSiteWarehouse;
  bool? IsTransferStock;
  String? CoOrderNumber1;
  String? CustomerName;
  String? LRNumber;
  String? InsuranceCompany;
  String? InsuranceNo;
  // String? CoOrderNumber ;
  String? PoOrderNumber1;
  String? VendorName;
  String? MONumber;
  String? ManufacturingOrderId;
  String? TransportationId;
  String? ProductReasonId;
  String? ProductReason;
  String? DeliveryType;
  String? EwayBill;
  String? CoOrderNumber;
  String? PoOrderNumber;
  String? ProductName;
  String? HSNCode;
  String? UnitConversionUOM;
  double? Adjustment;
  String? WarehouseCode;
  String? WarehouseName;
  bool? BatchNoEnable;
  String? ContactNo;
  String? EmailId;
  String? DriverNumber;
  String? TransporterGSTNo;
  String? Freight;
  String? TransporterName;
  String? PackagingType;
  bool? IsClosed;
  bool? ImmediateTransfer;
  String? TransferReceiptNo;
  String? ReferenceNumber;
  String? TallyInvoiceNo;
  String? TrackingLink1;
  String? TrackingLink2;
  String? TrackingLink3;
  String? ContractorId;
  String? ContractorName;
  String? TransportationTermsString;
  String? DriverName1;
  String? DeliveryStatusId;
  DateTime? DeliveredDate;
  String? DCNReceiveId;
  bool? IsInstallMaterial;

  InventoryViewModelVM();

  factory InventoryViewModelVM.fromJson(Map<String, dynamic> json) =>
      _$InventoryViewModelVMFromJson(json);

  Map<String, dynamic> toJson() => _$InventoryViewModelVMToJson(this);
}

@JsonSerializable(explicitToJson: true) //C# =>  ProductAttributeList changed
class ProductAttributeListModel {
  String? Id;
  String? InventoryId;
  String? ReferenceId;
  String? AdjustmentId;
  String? ProductName;
  String? Name;
  String? ProductId;
  String? ProductCategoryId;
  String? ProductVariantId;
  String? Answer;
  int? VariantNo;
  String? FieldName;
  String? ProductCode;
  String? WarehouseID;
  double? CurrentStock;
  double? TotalBookStock;
  double? Adjustment;
  double? ReceivedStock;
  double? PastAdjustment;
  String? Variants;
  String? ProductCategory;
  double? ReceivedPrice;
  double? ProductRate;
  double? ReceivedQty;
  double? ReturnedQty;
  double? BookedStock;
  double? ApprovedStock;
  double? TotalOrderBookStock;
  double? RequestedStock;
  double? DispatchStock;
  double? UnitConversionQty;
  double? DispatchedQty;
  double? CoOrderQty;
  double? ProductPrice;
  double? DispatchedPoQty;
  double? TotalAdjustmentQty;
  double? PendingQty;
  double? OrderQty;
  bool? IsForTrackInventory;
  bool? IsForTrackSerialNo;
  String? UnitConversionId;
  String? UnitConversionUOM;
  String? ProductUom;
  String? CustomerWarranty;
  String? CompanyWarranty;
  List<ApplicableUom>? _ApplicableUomList;
  List<ApplicableUom>? get ApplicableUomList => _ApplicableUomList;
  String? OrderNo;
  String? VendorName;
  String? ConvertReferenceId;
  String? ConvertOrderNo;
  String? SalesOrderID;
  String? PurchaseOrderID;
  bool? IsAddProduct;
  double? PendingReceivedQty;
  double? TotalRecivedQty;
  double? RMQuantity;
  double? TotalOrderQty;
  double? ScrapQuantity;
  double? AvailableQuantity;
  double? ReturnQuantity;
  double? ConsumedQuantity;
  double? RequestedQuantity;
  double? ReceiveQuantity;
  double? PendingQuantity;
  double? RequiredQuantity;
  String? ManufacturingOrderId;
  String? BranchId;
  String? ManufacturingProductId;
  String? UnitOfMeasurementstring;
  String? Specification;
  bool? IsShowMake;
  bool? BatchNoEnable;
  double? MkReturnQuantity;
  double? MkConsumedQuantity;
  double? MkScrapQuantity;
  double? MkAvailableQuantity;
  double? MkReceiveQuantity;
  int? TotalProductSerial;
  int? Quantity;
  int? InventoryStatus;
  bool? IsForBatchNo;
  bool? QcRequired;
  String? InventoryAdjustmentId;
  List<ProductBatchViewModalVM>? ProductBatchNoList;
  String? WarehouseLocationId;
  String? WarehouseLocationName;
  String? BatchType;
  String? BillingInventoryId;
  int? UOMDecimalPoint;
  // For Master Price Fields
  double? FromQty;
  double? ToQty;
  double? PurchasePrice;
  double? PendingInwardQty;
  double? ConsumedStock;
  double? Tolerance;
  double? NegativeTolerance;
  String? ItemDescription;
  ProductAttributeListModel();

  factory ProductAttributeListModel.fromJson(Map<String, dynamic> json) =>
      _$ProductAttributeListModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductAttributeListModelToJson(this);
}

@JsonSerializable() //C# =>  ProductBatchViewModal changed
class ProductBatchViewModalVM {
  String? Id;
  String? ProductBatchNoId;
  String? ProductVariantId;
  String? InventoryId;
  String? InventoryAdjustmentId;
  String? BatchNo;
  String? Variants;
  DateTime? ManufacturingDate;
  DateTime? ExpiringDate;
  DateTime? ReceivedDate;
  double? Price;
  double? Quantity;
  double? ReceivedQty;
  double? AvailableQty;
  int? InventoryStatus;
  String? ManufacturingDate1;
  String? ExpiringDate1;
  String? CreatedDate1;
  String? UnitConversionUOM;
  String? WarehouseId;
  String? WarehouseLocationId;
  String? IssuesTransferBatchId;
  String? IssueProductBatchNo;
  String? TransferDetailId;
  String? UnitConversionId;
  double? UnitConversionQty;
  int? UOMDecimalPoint;

  ProductBatchViewModalVM();
  factory ProductBatchViewModalVM.fromJson(Map<String, dynamic> json) =>
      _$ProductBatchViewModalVMFromJson(json);

  Map<String, dynamic> toJson() => _$ProductBatchViewModalVMToJson(this);
}

@JsonSerializable() //C# =>  WarehouseViewModel
class WarehouseViewModel {
  String? WarehouseId;
  String? get Id => WarehouseId;
  String? WarehouseName;
  String? get Name => WarehouseName;
  WarehouseViewModel();

  factory WarehouseViewModel.fromJson(Map<String, dynamic> json) =>
      _$WarehouseViewModelFromJson(json);

  Map<String, dynamic> toJson() => _$WarehouseViewModelToJson(this);
}

@JsonSerializable() //C# =>  ProductLocationStock
class ProductLocationStock {
  double? CurrentStock;
  double? TotalBookStock;
  double? TotalOrderBookStock;
  double? WarehouseInventoryStock;
  String? ProductUom;
  String? WarehouseId;
  String? ProductVariantId;
  String? ProductId;
  String? LocationId;
  int? UOMDecimalPoint;
  ProductLocationStock();

  factory ProductLocationStock.fromJson(Map<String, dynamic> json) =>
      _$ProductLocationStockFromJson(json);

  Map<String, dynamic> toJson() => _$ProductLocationStockToJson(this);
}

@JsonSerializable() //C# =>  ProductLocationStock
class VerifyNumberForReceiveMaterials {
  String? ReferenceId;
  String? BranchId;
  String? Number;
  String? Type;
  int? InventoryStatus;
  bool? LooseCheck;
  VerifyNumberForReceiveMaterials();

  factory VerifyNumberForReceiveMaterials.fromJson(Map<String, dynamic> json) =>
      _$VerifyNumberForReceiveMaterialsFromJson(json);

  Map<String, dynamic> toJson() =>
      _$VerifyNumberForReceiveMaterialsToJson(this);
}

@JsonSerializable() //C# =>  ProductWarehouseLocationSearch
class ProductWarehouseLocationSearch {
  String? WarehouseID;
  List<ProductVariantsModel>? ProductVariants;
  List<ProductsModel>? Products;

  String? OrderId;
  String? Type;
  ProductWarehouseLocationSearch();

  factory ProductWarehouseLocationSearch.fromJson(Map<String, dynamic> json) =>
      _$ProductWarehouseLocationSearchFromJson(json);

  Map<String, dynamic> toJson() => _$ProductWarehouseLocationSearchToJson(this);
}

@JsonSerializable() //C# =>  ProductVariants
class ProductVariantsModel {
  String? ProductVariantId;
  ProductVariantsModel();

  factory ProductVariantsModel.fromJson(Map<String, dynamic> json) =>
      _$ProductVariantsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductVariantsModelToJson(this);
}

@JsonSerializable() //C# =>  Products changed
class ProductsModel {
  String? ProductId;
  ProductsModel();

  factory ProductsModel.fromJson(Map<String, dynamic> json) =>
      _$ProductsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductsModelToJson(this);
}

@JsonSerializable() //C# =>  POOrderWarehouseWiseReceiveStockVM
class POOrderWarehouseWiseReceiveStockVM {
  String? ProductVariantId;

  double? TotalReceiveStock;
  double? ReceivedPrice;
  POOrderWarehouseWiseReceiveStockVM();

  factory POOrderWarehouseWiseReceiveStockVM.fromJson(
          Map<String, dynamic> json) =>
      _$POOrderWarehouseWiseReceiveStockVMFromJson(json);

  Map<String, dynamic> toJson() =>
      _$POOrderWarehouseWiseReceiveStockVMToJson(this);
}

@JsonSerializable(
    explicitToJson:
        true) //C# =>  not existes return type of => GetLocationbyProductWarehouseId() method
class WarehouseLocationListModel {
  List<ProductWarehouseLocationData>? ProductWarehouse;
  List<IDValuePair>? LocationList;
  List<POOrderWarehouseWiseReceiveStockVM>? POOrderWarehouseWiseReceiveStock;
  WarehouseLocationListModel();

  factory WarehouseLocationListModel.fromJson(Map<String, dynamic> json) =>
      _$WarehouseLocationListModelFromJson(json);

  Map<String, dynamic> toJson() => _$WarehouseLocationListModelToJson(this);
}

@JsonSerializable() //C# =>  ProductWarehouseLocationData
class ProductWarehouseLocationData {
  String? WarehouseID;
  String? LocationId;
  String? Name;
  String? ProductId;
  String? ProductVariantId;

  ProductWarehouseLocationData();

  factory ProductWarehouseLocationData.fromJson(Map<String, dynamic> json) =>
      _$ProductWarehouseLocationDataFromJson(json);

  Map<String, dynamic> toJson() => _$ProductWarehouseLocationDataToJson(this);
}

@JsonSerializable(explicitToJson: true) //C# =>  Inventory
class InventoryModel extends BaseEntity {
  DateTime? InventoryDate;
  String? WarehouseID;
  String? ToWarehouseID;
  String? InvoiceNo;
  DateTime? InvoiceDate;
  String? VendorId;
  String? PONumber;
  DateTime? PODate;
  String? CustomerId;
  String? DriverName;
  String? VehicalNumber;
  int? InventoryNo;
  String? ReceiptNumber;
  String? SalesOrderID;
  DateTime? ETA;
  String? TrackingLink;
  String? LRNumber;
  String? InsuranceCompany;
  String? InsuranceNo;
  DateTime? BookDispatchDate;
  String? PurchaseOrderID;
  String? Reason;
  String? BranchId;
  String? WarehouseLocationId;
  DateTime? ReceivedDate;
  String? ReceivedBy;
  String? ProductReasonId;
  bool? IsTransferStock;
  bool? IsReturn;
  bool? IsOpenStock;
  String? ReturnInvoiceReceiptNo;
  String? ReturnInventoryId;
  String? BillReceiptId;
  String? DeliveryType;
  String? EwayBill;
  String? TransportationId;
  String? BulkDispatchId;
  bool? BatchNoEnable;
  List<InventoryAdjustmentModel>? InventoryAdjustment;
  int? InventoryStatus;
  bool? ImmediateTransfer;
  String? TransferInventoryId;
  bool? IsDistributedWarehouse;
  List<POIdsVM>? CoIds;
  List<PalletizeIdsVM>? PalletizeIds;
  String? SerialNoOrder;
  String? TenantId;
  List<ProductBatchNoBM>? ProductBatchNoList;
  String? DriverNumber;
  String? TransporterGSTNo;
  String? Freight;
  String? TransporterName;
  String? PackagingType;
  String? ReferenceNumber;
  String? TallyInvoiceNo;
  String? TrackingLink1;
  String? TrackingLink2;
  String? TrackingLink3;
  String? QcStatus;
  String? AssemblingDisassemblingId;
  String? InventoryReferenceId;
  bool? IsFromMobileAPP;
  bool? JobWorkManufacturing;

  String? ContractorId;
  String? ReferenceId;
  InventoryModel();
  factory InventoryModel.fromJson(Map<String, dynamic> json) =>
      _$InventoryModelFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$InventoryModelToJson(this);
}

@JsonSerializable(explicitToJson: true) //C# =>  InventoryAdjustment
class InventoryAdjustmentModel extends BaseEntity {
  String? InventoryId;
  String? ProductVariantId;
  double? Adjustment;
  int? InventoryStatus;
  double? ReceivedQuantity;
  double? ReceivedPrice;
  double? UnitConversionQty;
  String? UnitConversionId;
  double? InvBookQty;
  String? CustomerWarranty;
  String? CompanyWarranty;
  String? DealerWarranty;
  String? ReceivePurchaseOrderId;
  String? WarehouseLocationId;
  String? BatchType;
  String? ReferenceId;
  bool? QcRequired;
  String? ProductionGrade;

  double? BookFGQuantity;
  double? BookRMQuantity;
  String? ManufacturingOrderId;
  String? ManufacturingProductId;
  String? ManufacturingProductVariantId;
  List<ProductBatchNoBM>? ProductBatchNoList;
  List<ProductBatchNoBM>? KitProductBatchNoList;

  ProductVariantInfoVM? ProductVariantInfo;
  String? ParentProductVariantId;
  double? AddProductSerial;
  String? ItemDescription;
  double? LandingCost;
  InventoryAdjustmentModel();

  factory InventoryAdjustmentModel.fromJson(Map<String, dynamic> json) =>
      _$InventoryAdjustmentModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$InventoryAdjustmentModelToJson(this);
}

@JsonSerializable() //C# =>  ProductVariantInfo
class ProductVariantInfoVM {
  String? ProductId;
  String? ProductVariantId;
  bool? IsForTrackInventory;
  bool? IsForTrackSerialNo;
  bool? IsKitProduct;
  bool? IsForBatchNo;
  ProductVariantInfoVM();

  factory ProductVariantInfoVM.fromJson(Map<String, dynamic> json) =>
      _$ProductVariantInfoVMFromJson(json);

  Map<String, dynamic> toJson() => _$ProductVariantInfoVMToJson(this);
}

@JsonSerializable(explicitToJson: true) //C# =>  ProductBatchNo
class ProductBatchNoBM extends BaseEntity {
  String? Status;
  String? InventoryId;
  String? IssueProductBatchNo;
  int? AutoBatchNo;
  String? InventoryAdjustmentId;
  String? ProductVariantId;
  String? BatchNo;
  String? CreatedDate1;
  DateTime? ManufacturingDate;
  DateTime? ExpiringDate;
  DateTime? ReceivedDate;
  double? Price;
  double? Quantity;
  double? ReceivedQty;
  double? AvailableQty;
  String? ProductBatchNoId;
  int? InventoryStatus;
  String? TenantId;
  String? WarehouseId;
  String? WarehouseLocationId;
  String? TransferDetailId;
  String? IssuesTransferBatchId;
  double? UnitConversionQty;
  String? UnitConversionId;
  bool? selected = false;
  bool? IsInstallMaterial;
  double? LandingCost;
  ProductBatchNoBM();

  factory ProductBatchNoBM.fromJson(Map<String, dynamic> json) =>
      _$ProductBatchNoBMFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ProductBatchNoBMToJson(this);
}

@JsonSerializable() //C# =>  PalletizeIds
class PalletizeIdsVM {
  String? PalletizeId;
  PalletizeIdsVM();

  factory PalletizeIdsVM.fromJson(Map<String, dynamic> json) =>
      _$PalletizeIdsVMFromJson(json);

  Map<String, dynamic> toJson() => _$PalletizeIdsVMToJson(this);
}

@JsonSerializable() //C# =>  POIds
class POIdsVM {
  String? Id;
  POIdsVM();

  factory POIdsVM.fromJson(Map<String, dynamic> json) =>
      _$POIdsVMFromJson(json);

  Map<String, dynamic> toJson() => _$POIdsVMToJson(this);
}

@JsonSerializable() //C# =>  WareHouseList changed
class WareHouseListVM {
  String? Id;
  String? WarehouseName;
  String? get Name => WarehouseName;
  String? ReferenceId;
  bool? IsSiteWarehouse;
  bool? IsDisable;

  WareHouseListVM();

  factory WareHouseListVM.fromJson(Map<String, dynamic> json) =>
      _$WareHouseListVMFromJson(json);

  Map<String, dynamic> toJson() => _$WareHouseListVMToJson(this);
}

@JsonSerializable() //C# =>  InventoryStcokSearch
class InventoryStcokSearch {
  String? PurchaseOrderID;
  String? WarehouseID;
  String? ProductVariantId;
  String? OrderId;
  String? BOMId;

  InventoryStcokSearch();

  factory InventoryStcokSearch.fromJson(Map<String, dynamic> json) =>
      _$InventoryStcokSearchFromJson(json);

  Map<String, dynamic> toJson() => _$InventoryStcokSearchToJson(this);
}

@JsonSerializable() //C# =>  StockTransferData
class StockTransferData {
  String? Name;
  String? ProductCategory;
  String? ProductUom;

  String? WarehouseCode;
  String? LocationCode;
  String? ProductCode;
  String? WarehouseId;
  String? ProductVariantId;
  String? ProductId;
  String? UnitOfMeasurement;
  double? CurrentStock;
  double? TotalBookStock;
  double? TotalOrderBookStock;
  List<ApplicableUom>? _ApplicableUomList;
  List<ApplicableUom>? get ApplicableUomList => _ApplicableUomList;
  int? UOMDecimalPoint;

  StockTransferData();

  factory StockTransferData.fromJson(Map<String, dynamic> json) =>
      _$StockTransferDataFromJson(json);

  Map<String, dynamic> toJson() => _$StockTransferDataToJson(this);
}

@JsonSerializable() //C# =>  ApprovalObjects
class ApprovalObjects extends BaseEntity {
  String? ObjectId;
  String? ObjectType;
  bool? ApprovalStatus;
  DateTime? ApprovalDate;
  String? Comments;
  String? ApprovedBy;
  String? Status;
  String? DocumentId;
  String? ApprovalWorkFlowId;
  String? ApprovalValue;
  bool? IsSendBack;
  bool? IsCancelled;
  String? AssignTo;
  String? BranchId;
  bool? ReApproval;
  String? ReSubmittedById;
  String? ApprovedSource;
  ApprovalObjects();

  factory ApprovalObjects.fromJson(Map<String, dynamic> json) =>
      _$ApprovalObjectsFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ApprovalObjectsToJson(this);
}

@JsonSerializable() //C# =>  PaymentRequestDataTableViewModel
class PaymentRequestDataTableViewModel extends DatatableCommon {
  String? Id;
  DateTime? CreatedDate;
  String? PaymentRequestPrifix;
  int? PaymentRequestNo;
  double? RequestedAmount;
  double? RequestedPercentage;
  double? ApprovedAmount;
  double? ApprovedPercentage;
  String? RequestType;
  String? ReferenceId;
  String? ApprovedByName;
  DateTime? ApprovedDate;
  String? Description;
  String? StatusName;
  String? StatusId;
  String? BranchId;
  String? ApprovedBy;
  double? TotalOrderAmount;
  String? OrderType;
  String? ReferenceOrderNo;
  bool? IsAuthorized;
  String? WorkFlowId;
  String? PaymentEntryId;
  String? ApprovedStatusId;
  String? PendingStatusId;
  String? EntityName;
  String? ContactName;
  String? ContactNo;
  String? FullAddress;
  double? OrderDueAmount;
  String? PartyAccountName;
  String? PartyAccountId;
  String? ProjectName;
  String? ActualOrderType;
  double? ActualRemainingAmount;
  bool? IsPaid;
  String? ConvertedReferenceNo;
  String? ConvertedEntityName;
  String? ConvertedContactName;
  String? ConvertedContactNo;
  String? ProjectId;
  String? ApprovedSystemMsg;
  String? EmailId;

  PaymentRequestDataTableViewModel();

  @override
  Map<String, dynamic> toJson() =>
      _$PaymentRequestDataTableViewModelToJson(this);

  factory PaymentRequestDataTableViewModel.fromJson(
          Map<String, dynamic> json) =>
      _$PaymentRequestDataTableViewModelFromJson(json);
}

@JsonSerializable() //C# =>  Product_Variant_Data_MP
class Product_Variant_Data_MP {
  String? ProductId;
  String? ProductCategoryId;
  String? ProductAttributeVariantId;
  String? ProductVariantId;
  String? ProductName;
  String? Name;
  String? ProductCategoryName;
  Product_Variant_Data_MP();

  factory Product_Variant_Data_MP.fromJson(Map<String, dynamic> json) =>
      _$Product_Variant_Data_MPFromJson(json);

  Map<String, dynamic> toJson() => _$Product_Variant_Data_MPToJson(this);
}

@JsonSerializable() //C# =>  LeavesRequestt
class LeavesRequestt {
  String? BranchId;
  DateTime? FromDate;
  DateTime? ToDate;
  String? LeaveID;
  String? EmployeeId;
  String? LeaveType;
  String? LeavePeriod;
  String? EmpGender;
  String? LeaveTypeName;
  DateTime? endOfDate;
  LeavesRequestt();

  factory LeavesRequestt.fromJson(Map<String, dynamic> json) =>
      _$LeavesRequesttFromJson(json);

  Map<String, dynamic> toJson() => _$LeavesRequesttToJson(this);
}

@JsonSerializable() //C# =>  LeavesBalance
class LeavesBalanceVM {
  String? ID;
  String? Name;
  String? Value;
  String? ActualLeaves;
  String? EmployeeId;
  LeavesBalanceVM();

  factory LeavesBalanceVM.fromJson(Map<String, dynamic> json) =>
      _$LeavesBalanceVMFromJson(json);

  Map<String, dynamic> toJson() => _$LeavesBalanceVMToJson(this);
}

@JsonSerializable() // LeavesSearch same name as C#
class LeavesSearch extends DataTableSearch {
  String? EmployeeId;
  String? Designation;
  String? Department;
  DateTime? FromDate;
  DateTime? ToDate;
  String? BranchId;
  bool? IsFromMobileAPP;
  String? CommonSearch;
  List<String>? userrole;
  String? SearchStatus;

  String? LeaveType;
  String? LeaveTypeName;

  String? LeavePeriod;
  String? LeavePeriodName;
  String? LeaveDW;
  DateTime? LeaveDate;
  String? EmployeeName;

  LeavesSearch();

  @override
  Map<String, dynamic> toJson() => _$LeavesSearchToJson(this);

  factory LeavesSearch.fromJson(Map<String, dynamic> json) =>
      _$LeavesSearchFromJson(json);
}

@JsonSerializable() // LeavesList same name as C#
class LeavesList extends DatatableCommon {
  String? BranchId;
  String? Id;
  String? FullName;
  String? FirstName;
  String? LastName;
  DateTime? FromDate;
  DateTime? ToDate;
  String? Designation;
  String? Department;
  double? ActualLeaves;
  String? LeaveType;
  String? LeaveTypeName;
  String? ApprovedBy;
  String? ApprovedByName;
  String? LeavePeriodId;
  String? LeavePeriod;
  String? Comments;
  String? EmployeeId;
  String? StatusName;
  String? StatusId;
  String? CreatedDate;
  String? UpdatedDate;
  int? Order;
  String? FromdateString;
  String? TodateString;
  String? LeaveApprovedBy;
  bool? IsAuthorized;
  String? WorkFlowId;
  String? isLeaveStatusChange;
  String? LeaveStatus;
  String? IsApprovedByParent;
  List<int?>? History;
  String? ReportingManagerId;
  double? NoofHoliDays;
  double? NoofOffDays;
  bool? IsSandwichLeave;
  String? LookupItemId;
  String? UserId;
  bool? IsCancelLeave;
  int? ApprovalStatus;
  String? ApprovalStatusHistory;
  String? ApprovedByHistory;

  LeavesList();

  @override
  Map<String, dynamic> toJson() => _$LeavesListToJson(this);

  factory LeavesList.fromJson(Map<String, dynamic> json) =>
      _$LeavesListFromJson(json);
}

@JsonSerializable(explicitToJson: true) // Leaves same name as C#
class Leaves extends BaseEntity {
  DateTime? FromDate;
  DateTime? ToDate;
  double? ActualLeaves;
  String? LeaveType;
  String? ApprovedBy;
  String? Comments;
  String? StatusId;
  String? EmployeeId;
  String? LeavePeriodId;
  double? NoofOffDays;
  double? NoofHoliDays;
  bool? IsSandwichLeave;
  String? TenantId;

  Leaves();

  @override
  Map<String, dynamic> toJson() => _$LeavesToJson(this);

  factory Leaves.fromJson(Map<String, dynamic> json) => _$LeavesFromJson(json);
}

@JsonSerializable() //C# =>  StatusRoleRights
class StatusRoleRights {
  String? Status;
  int? ProcessForId;
  String? ProductLineId;
  String? RightCode;
  String? StatusRightId;
  String? RoleRightsId;
  String? RoleId;
  String? StatusName;
  StatusRoleRights();

  factory StatusRoleRights.fromJson(Map<String, dynamic> json) =>
      _$StatusRoleRightsFromJson(json);

  Map<String, dynamic> toJson() => _$StatusRoleRightsToJson(this);
}

@JsonSerializable() //C# =>  PaymentRequest
class PaymentRequest extends BaseEntity {
  String? PaymentRequestPrifix;
  int? PaymentRequestNo;
  double? RequestedAmount;
  double? RequestedPercentage;
  double? ApprovedAmount;
  double? ApprovedPercentage;
  String? RequestType;
  String? ReferenceId;
  String? ApprovedBy;
  DateTime? ApprovedDate;
  String? Description;
  String? StatusId;
  String? BranchId;
  String? OrderType;
  String? PartyAccountId;
  PaymentRequest();

  factory PaymentRequest.fromJson(Map<String, dynamic> json) =>
      _$PaymentRequestFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$PaymentRequestToJson(this);
}

@JsonSerializable() //C# =>  Expense
class Expense extends BaseEntity {
  String? ExpenseName;
  String? Description;
  DateTime? ExpenseDate;
  String? AccountsHead;
  double? Amount;
  double? Km;
  double? RatePerKm;
  bool? Status;
  String? ApprovedBy;
  double? ApprovedAmount;
  DateTime? ApprovedDate;
  String? ApprovedComment;
  DateTime? BillDate;
  String? FileName;
  String? OriginalFileName;
  String? BranchId;
  String? BusinessId;
  String? PaymentTypeID;
  double? Quantity;
  String? Reference;
  String? ExpenseLookupId;
  String? ExpenseCategoryId;
  String? ParentCategoryId;
  bool? IsSubmitted;
  String? strExpenseDate;
  String? AccountHeadName;
  String? EDate;
  String? BDate;
  String? OrderId;
  double? Balance;
  String? TripId;
  String? ExpenseAccountId;
  String? PaymentAccountId;
  String? PaymentEntryId;
  double? SettledAmount;
  bool? PaymentStatus;
  String? EmployeeId;
  bool? AllowSave;
  String? ExpensePrefix;
  int? ExpenseNo;
  Expense();

  factory Expense.fromJson(Map<String, dynamic> json) =>
      _$ExpenseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ExpenseToJson(this);
}

@JsonSerializable() //C# =>  HistoryDetails
class HistoryDetails {
  String? Name;
  String? StatusName;
  String? UpdatedDate;
  String? Comments;
  bool? ApprovalStatus;
  String? ApprovalValue;
  String? PaidStatusName;
  bool? IsSendBack;
  String? FieldName;
  String? ExpenseIsSubmited;
  HistoryDetails();

  factory HistoryDetails.fromJson(Map<String, dynamic> json) =>
      _$HistoryDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$HistoryDetailsToJson(this);
}

@JsonSerializable() //C# =>  LeavesCount
class LeavesCount {
  double? NDaysRequest;
  double? NOffDays;
  double? NOfHolidays;
  double? ActualDayRequest;
  bool? dataAviabilityFlag;
  bool? BalanceFlag;
  bool? IsSandwichLeaveApply;
  String? EmpGender;
  String? LeaveTypeName;
  List<LeavesBalanceVM>? LeavesBalance;
  double? AvailableBalance;
  LeavesCount();

  factory LeavesCount.fromJson(Map<String, dynamic> json) =>
      _$LeavesCountFromJson(json);

  Map<String, dynamic> toJson() => _$LeavesCountToJson(this);
}

@JsonSerializable() //Not in c# created for Leave
class GMR {
  String? Gender;
  String? MaritalStatus;
  String? Roles;

  GMR();
  factory GMR.fromJson(Map<String, dynamic> json) => _$GMRFromJson(json);

  Map<String, dynamic> toJson() => _$GMRToJson(this);
}

@JsonSerializable() //C# => PurchaseRequisitionList
class PurchaseRequisitionList extends DatatableCommon {
  String? AssignTo;
  String? VendorId;
  int? PurchaseRequisitionNo;
  String? PurchaseRequisitionPrefix;
  String? PurchaseRequisitionPrefixNo;
  String? BranchId;
  String? EmailId;
  String? VendorName;
  DateTime? RequestedDate;
  String? Type;
  String? Id;
  String? Status;
  String? StatusName;
  String? FullAddress;
  String? ColorCode;
  String? CreatedBy;
  String? ApprovedBy;
  String? AssignToName;
  String? OrderPrefix;
  String? Note;
  int? PrPOCreated;
  DateTime? RequiredOn;
  String? OrderId;
  String? OrderType;
  String? CustomerName;
  String? ConvertOrderType;
  String? ProductLineId;
  String? CategoryId;
  String? ProjectBillingAddress;
  String? ProjectShippingAddress;
  String? CustomerEmailId;
  String? CustomerContactNo;
  String? OrderNumber;
  String? ReferenceId;
  bool? IsPrRFQCreated;
  String? ShippingContactNo;
  String? ShippingConsigneeName;
  String? ProjectId;
  String? EntityLocationId;
  bool? IsProjectExists;
  bool? IsApprovalExists;
  String? SubCategoryId;

  PurchaseRequisitionList();
  factory PurchaseRequisitionList.fromJson(Map<String, dynamic> json) =>
      _$PurchaseRequisitionListFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$PurchaseRequisitionListToJson(this);
}

@JsonSerializable() //C# => RequestedProductList
class RequestedProductList {
  String? ManufacturingOrderId;
  String? ManufacturingProductId;
  String? ProductVariantId;
  String? MaterialRequisitionId;
  String? Id;
  double? Rate;
  String? AssignTo;
  String? UnitConversionId;
  double? Quantity;
  String? UnitConversionUOM;
  String? ProductName;
  String? MaterialRequisitionPrefixNo;
  String? ReferenceId;
  String? WarehouseId;
  String? ProductLineId;
  String? ProductCategory;
  String? ProductCategoryId;
  String? Status;
  String? ProductId;
  double? ApprovedMOQuantity;
  double? ApprovedPRQuantity;
  double? ApprovedQuantity;
  double? RequiredQty;
  double? DispatchedQty;
  bool? IsForTrackInventory;
  bool? IsForProduction;
  double? UnitConversionQty;
  double? BookedQty;
  double? TotalOrderBookStock;
  bool? IsShowMake;
  List<MakeData>? _GroupSpecificationList;
  double? AvailableQty;
  String? UnitOfMeasurement;
  String? Specification;
  String? VendorId;
  String? EntityName;
  String? AssignToName;
  String? Remarks;
  bool? PRExist;
  double? TotalAvailableQuantity;
  double? TotalPurchaseQuantity;
  String? WarehouseLocationId;
  String? BiReferenceId;
  double? PRQty;
  double? MoQuantity;
  double? RFQQty;
  double? POQty;
  double? CopyQuantity;
  double? CopyApprovedPRQuantity;
  double? CopyApprovedMOQuantity;
  int? UOMDecimalPoint;
  String? ProductUOMId;
  String? ConvertedUOM;
  String? ItemDescription;
  String? ContactName;
  String? TaxPercentage;
  DateTime? RequiredOn;
  String? OrderNo;
  double? TotalPRPurchaseQuantity;
  double? TotalPRAvailableQuantity;
  int? DocCount;
  String? ContactNo;
  double? ProjectQty;
  String? CategoryId;
  String? SubCategoryId;
  String? EntityLocationId;

  RequestedProductList();
  factory RequestedProductList.fromJson(Map<String, dynamic> json) =>
      _$RequestedProductListFromJson(json);

  Map<String, dynamic> toJson() => _$RequestedProductListToJson(this);
}

@JsonSerializable() //C# => MakeData
class MakeData {
  String? ManufacturingOrderId;
  String? ManufacturingProductId;
  String? ManufacturingProductVariantId;
  String? ProductAttributeVariantId;
  String? Specification;
  String? ProductId;
  String? MakeId;
  String? MakeName;
  String? VariantName;
  int? DefaultMake;
  double? CurrentStock;
  double? AvailableQty;
  double? TotalOrderBookStock;
  double? BookedQty;
  String? UnitOfMeasurement;
  double? Qty;
  bool? IsShowMake;

  MakeData();
  factory MakeData.fromJson(Map<String, dynamic> json) =>
      _$MakeDataFromJson(json);

  Map<String, dynamic> toJson() => _$MakeDataToJson(this);
}

@JsonSerializable() // not in c# PurchaseRequested
class PurchaseRequested {
  List<RequestedProductList>? RequestedProduct;
  PurchaseRequisitionList? PurchaseRequisition;
  PurchaseRequested();

  factory PurchaseRequested.fromJson(Map<String, dynamic> json) =>
      _$PurchaseRequestedFromJson(json);

  Map<String, dynamic> toJson() => _$PurchaseRequestedToJson(this);
}

@JsonSerializable()
class GroupList {
  int? DataGroupId;
  String? GroupName;

  GroupList();
  factory GroupList.fromJson(Map<String, dynamic> json) =>
      _$GroupListFromJson(json);

  Map<String, dynamic> toJson() => _$GroupListToJson(this);
}

@JsonSerializable()
class ReportList extends DatatableCommon {
  int? DataReportId;
  String? ReportUrl;
  String? ReportName;
  String? Description;
  bool? IsFavourite;
  ReportList();
  factory ReportList.fromJson(Map<String, dynamic> json) =>
      _$ReportListFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ReportListToJson(this);
}

@JsonSerializable()
class ReportGroupSearch extends DataTableSearch {
  bool? IsFavourite;
  String? ReportName;
  int? DataReportGroupId;
  String? TenantId;

  ReportGroupSearch();
  factory ReportGroupSearch.fromJson(Map<String, dynamic> json) =>
      _$ReportGroupSearchFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ReportGroupSearchToJson(this);
}

@JsonSerializable() // ManufacturingOrderViewModel same name as C#
class ManufacturingOrderViewModel extends DatatableCommon {
  String? Id;
  String? ManufacturingOrderNumber;
  String? CustomerOrderNo;
  double? Quantity;
  String? ProductName;
  String? Status;
  String? ColorCode;
  String? ProductionStatus;
  String? Total;
  int? TotalQuantity;
  int? produced;
  int? InProgress;
  int? PendingQty;
  int? TotalInProgress;
  int? TotalPendingQuantity;
  String? UnitConversionId;
  String? CONumber;
  double? ProducedQty;
  double? InProgressQty;
  DateTime? CreatedDate;
  String? CreatedByName;
  DateTime? ScheduledDate;
  DateTime? EndDate;
  DateTime? ProductionStartDate;
  DateTime? ProductionEndDate;
  String? MOUOM;
  String? StartBarcode;
  String? EndBarcode;
  bool? IsForTrackSerialNo;
  bool? IsFollowingAssemblyLine;
  bool? IsProductionStarted;
  bool? IsLooseMaterial;
  double? RGQuantity;
  int? NotesCount;
  String? AdditionalFieldAns;
  ManufacturingOrderViewModel();
  factory ManufacturingOrderViewModel.fromJson(Map<String, dynamic> json) =>
      _$ManufacturingOrderViewModelFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$ManufacturingOrderViewModelToJson(this);
}

@JsonSerializable(explicitToJson: true) //same as ManufacturingOrderSearch in C#
class ManufacturingOrderSearch extends DataTableSearch {
  String? BranchId;
  String? OrderNo;
  String? ProcessStatus;
  List<ViewAdditinalFieldDetails>? AdditionalField;
  ManufacturingOrderSearch();
  @override
  Map<String, dynamic> toJson() => _$ManufacturingOrderSearchToJson(this);
  factory ManufacturingOrderSearch.fromJson(Map<String, dynamic> json) =>
      _$ManufacturingOrderSearchFromJson(json);
}

@JsonSerializable() // same as ManufacturingDataGetAll in C#
class ManufacturingDataGetAll {
  ManufacturingOrderDataVM? ManufacturingOrderData;
  List<ManufacturingReuestProductData>? lstRequestProduct;
  List<AdditionalFieldAnswerList>? AdditionalFields;
  List<WorkCenterInfo>? ProductionRecord;
  List<ManufacturingBarcodeList>? BarcodeList;
  List<MRTransactionListVM>? MRTransactionList;
  List<ApplicableUom>? ManufacturingProductUOM;
  ManufacturingBarcodeFormat? BarcodeFormat;
  List<IDValuePair>? ProductionGrades;
  List<IDValuePair>? ReWorkCentersList;
  ManufacturingDataGetAll();
  factory ManufacturingDataGetAll.fromJson(Map<String, dynamic> json) =>
      _$ManufacturingDataGetAllFromJson(json);

  Map<String, dynamic> toJson() => _$ManufacturingDataGetAllToJson(this);
}

@JsonSerializable() // same as ManufacturingOrderDataVM in C#
class ManufacturingOrderDataVM {
  String? Id;
  String? ProductId;
  String? ProductVariantId;
  String? BOMId;
  String? BranchId;
  String? OrderId;
  String? ManufacturingOrderPrefix;
  int? ManufacturingOrderNo;
  String? ManufacturingOrderNumber;
  String? Warehouse;
  String? WarehouseLocationId;
  String? CustomerOrderNo;
  double? Quantity;
  bool? IsAutoTransfer;
  String? ProductName;
  String? Status;
  DateTime? ScheduledDateString;
  String? RawMaterialLocation;
  String? FinishedMaterialLocation;
  String? RoutingId;
  String? ProductLineId;
  String? ColorCode;
  String? ManufacturingOrderStatus;
  String? UnitConversionId;
  String? RoutingName;
  bool? IsProductionStarted;
  bool? IsParallelize;
  int? ParallelCount;
  DateTime? EndDate;
  DateTime? ProductionStartDate;
  int? RequestedQty;
  double? BookedQuantity;
  bool? IsSerialNoAssigned;
  DateTime? ProductionEndDate;
  String? BarcodePrintId;
  bool? IsForTrackSerialNo;
  double? ProducedQty;
  double? InProgressQty;
  bool? IsFollowingAssemblyLine;
  String? ScheduledDate;
  String? MoUomId;
  String? MOUOM;
  double? TotalScrapQuantity;
  String? ScrapWarehouseLocationId;
  String? QCFormId;
  String? WorkCenterId;
  bool? GradeProduction;
  int? MoSerialNoQty;
  bool? JobSequence;
  bool? FgSendForApproval;
  bool? IsLooseMaterial;
  String? MOSerialNoLabel;
  String? BarcodeSeriesId;
  bool? IsAutoPalletizing;
  String? PalletSeriesId;
  double? PalletCapacity;
  double? TotalRGQuantity;
  String? ItemDescription;
  ManufacturingOrderDataVM();
  factory ManufacturingOrderDataVM.fromJson(Map<String, dynamic> json) =>
      _$ManufacturingOrderDataVMFromJson(json);

  Map<String, dynamic> toJson() => _$ManufacturingOrderDataVMToJson(this);
}

@JsonSerializable() // same as ManufacturingReuestProductData in C#
class ManufacturingReuestProductData {
  String? Id;
  String? GroupVariantProductId;
  double? RequiredQuantity;
  double? PendingQuantity;
  double? RequestedQuantity;
  double? ReceiveQuantity;
  double? ReturnQuantity;
  double? ScrapQuantity;
  double? ConsumedQuantity;
  double? AvailableQuantity;
  double? BookedQuantity;
  String? ProductName;
  String? UnitOfMeasurementstring;
  String? UnitConversionUOM;
  String? UnitConversionId;
  String? ProductVariantId;
  double? Quantity;
  double? RequestedQty;
  bool? Approved;
  double? ApprovedQty;
  bool? IsForProduction;
  String? ProductId;
  double? PerProductRequiredQty;
  double? UnitConversionQty;
  String? ManufacturingOrderId;
  String? MakeId;
  bool? IsShowMake;
  List<MakeData>? _GroupSpecificationList;
  List<MakeManufacturingData>? _MakeManufacturingData;
  String? Specification;
  List<ApplicableUom>? _ApplicableUomList;
  double? ReturnWCQuantity;
  int? UOMDecimalPoint;
  ManufacturingReuestProductData();
  factory ManufacturingReuestProductData.fromJson(Map<String, dynamic> json) =>
      _$ManufacturingReuestProductDataFromJson(json);

  Map<String, dynamic> toJson() => _$ManufacturingReuestProductDataToJson(this);
}

@JsonSerializable() // same as WorkCenterInfo in C#
class WorkCenterInfo {
  String? Id;
  String? Name;
  double? TodaysQuantity;
  double? YesterdayQuantity;
  double? CompletedQty;
  String? QCForm;
  String? Description;
  String? QCFormId;
  String? CheckListFormId;
  String? TemplateId;
  double? Pass;
  double? Fail;
  String? ManufacturingAssignees;
  int? RoutingNo;
  String? RoutingId;
  int? SequenceNo;
  double? ProducedQty;
  double? InProgressQty;
  bool? IsForTrackSerialNo;
  double? ApprovedCompletedQty;
  bool? AllowOverdueProduction;
  String? EnclosureQCFormId;
  bool? AutoComplete;
  String? ProductionType;
  bool? GradeProduction;
  bool? IsReWorkCenter;
  bool? IsJobWork;
  bool? JobSequence;
  bool? FgSendForApproval;
  String? NextWorkCenterId;
  int? MaxSequenceNo;
  bool? IsLooseMaterial;
  bool? IsReWorkRouting;
  bool? IsRoutingAutoPalletizing;
  bool? IsDefaultBarcodeFiling;
  double? TotalRGQuantity;
  WorkCenterInfo();
  factory WorkCenterInfo.fromJson(Map<String, dynamic> json) =>
      _$WorkCenterInfoFromJson(json);

  Map<String, dynamic> toJson() => _$WorkCenterInfoToJson(this);
}

@JsonSerializable() // same as ManufacturingBarcodeList in C#
class ManufacturingBarcodeList {
  String? Id;
  String? Barcode;
  ManufacturingBarcodeList();
  factory ManufacturingBarcodeList.fromJson(Map<String, dynamic> json) =>
      _$ManufacturingBarcodeListFromJson(json);

  Map<String, dynamic> toJson() => _$ManufacturingBarcodeListToJson(this);
}

@JsonSerializable() // same as ManufacturingBarcodeFormat in C#
class ManufacturingBarcodeFormat {
  String? Format;
  int? Start;
  int? End;
  ManufacturingBarcodeFormat();
  factory ManufacturingBarcodeFormat.fromJson(Map<String, dynamic> json) =>
      _$ManufacturingBarcodeFormatFromJson(json);

  Map<String, dynamic> toJson() => _$ManufacturingBarcodeFormatToJson(this);
}

@JsonSerializable() // same as MakeManufacturingData in C#
class MakeManufacturingData {
  String? Specification;
  double? TotalAdjustment;
  String? ProductVariantId;
  String? ProductId;
  String? VariantName;
  String? ManufacturingProductId;
  String? ManufacturingMakeProductId;
  double? RequestedQuantity;
  double? ApprovedQty;
  double? ReturnQuantity;
  double? ConsumedQuantity;
  double? ScrapQuantity;
  double? AvailableQuantity;
  double? ReceiveQuantity;
  MakeManufacturingData();
  factory MakeManufacturingData.fromJson(Map<String, dynamic> json) =>
      _$MakeManufacturingDataFromJson(json);

  Map<String, dynamic> toJson() => _$MakeManufacturingDataToJson(this);
}

@JsonSerializable() // same as MODRP in C#
class MODRP {
  List<RoutingDRPViewModel>? RoutingData;
  List<IDValuePair>? NextBarcodeSequence;
  List<IDValuePair>? PalletizeSequence;
  MODRP();
  factory MODRP.fromJson(Map<String, dynamic> json) => _$MODRPFromJson(json);

  Map<String, dynamic> toJson() => _$MODRPToJson(this);
}

@JsonSerializable() // same as RoutingDRPViewModel in C#
class RoutingDRPViewModel {
  String? ID;
  String? Name;
  bool? IsRoutingAutoPalletizing;
  bool? AllowOverdueProduction;
  RoutingDRPViewModel();
  factory RoutingDRPViewModel.fromJson(Map<String, dynamic> json) =>
      _$RoutingDRPViewModelFromJson(json);

  Map<String, dynamic> toJson() => _$RoutingDRPViewModelToJson(this);
}

@JsonSerializable() // same as PRTransactionList in C#
class PRTransactionList {
  String? Id;
  String? PRPrefixNo;
  String? StatusName;
  String? ColorCode;
  String? RequestedBy;
  String? RequestedDate;
  String? ApprovedBy;
  PRTransactionList();
  factory PRTransactionList.fromJson(Map<String, dynamic> json) =>
      _$PRTransactionListFromJson(json);

  Map<String, dynamic> toJson() => _$PRTransactionListToJson(this);
}

@JsonSerializable() // same as ProductSerialListViewModal in C#
class ProductSerialListViewModal {
  List<ProductInventoryListVM>? ProductInventoryList;
  List<ProductBatchNoListVM>? ProductBatchNoList;
  ProductSerialListViewModal();
  factory ProductSerialListViewModal.fromJson(Map<String, dynamic> json) =>
      _$ProductSerialListViewModalFromJson(json);

  Map<String, dynamic> toJson() => _$ProductSerialListViewModalToJson(this);
}

@JsonSerializable() // Changed ProductInventoryList in C#
class ProductInventoryListVM {
  String? Id;
  String? ProductId;
  String? ProductCategoryId;
  String? ProductVariantId;
  int? variantno;
  String? ProductCode;
  String? ProductName;
  String? InventoryId;
  String? ProductSerialNo;
  String? ProductCategory;
  String? BatchNo;
  String? Pallet;
  DateTime? ExpiryDate;
  int? Adjustment;
  int? ProductSerialCount;
  String? ExpiryDateString;
  bool? isForTrackInventory;
  int? PalletCount;
  int? PendingProductSerial;
  int? InventoryAdjustment;
  double? Quantity;
  int? Order;
  bool? IsKitProduct;
  String? GroupVariantId;
  bool? ProductSerialCheck;
  //  List<ProductInventoryList> KitProductList ;
  int? MOTransferStock;
  bool? IsDocumentExist;

  String? Status;
  bool? AssestAssigned;
  String? ProductBatchNoId;

  ProductInventoryListVM();
  factory ProductInventoryListVM.fromJson(Map<String, dynamic> json) =>
      _$ProductInventoryListVMFromJson(json);

  Map<String, dynamic> toJson() => _$ProductInventoryListVMToJson(this);
}

@JsonSerializable() // Changed ProductBatchNoList in C#
class ProductBatchNoListVM {
  String? ProductName;
  String? ProductCategory;
  ProductBatchNoListVM();
  factory ProductBatchNoListVM.fromJson(Map<String, dynamic> json) =>
      _$ProductBatchNoListVMFromJson(json);

  Map<String, dynamic> toJson() => _$ProductBatchNoListVMToJson(this);
}

@JsonSerializable() // Changed ProductSerial in C#
class ProductSerial extends BaseEntity {
  String? ProductSerialNo;
  String? ProductVariantId;
  String? BatchNo;
  DateTime? ExpiryDate;
  String? InventoryId;
  String? Pallet;
  int? Order;
  String? ParentVariantId;
  bool? IsReplaced;
  String? ProductBatchNoId;
  String? QcInwardId;
  bool? ProductSerialCheck;
  String? Status;
  bool? AddProductBatchNo;
  String? InventoryAdjustmentId;
  ProductSerial();
  factory ProductSerial.fromJson(Map<String, dynamic> json) =>
      _$ProductSerialFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ProductSerialToJson(this);
}

@JsonSerializable() // same as SearchSubProject in C#
class SearchSubProject extends DataTableSearch {
  String? OrderId;
  String? OrderNumber;
  String? Name;
  String? ContactNo;
  String? ProjectTitle;
  String? SubCategory;
  SearchSubProject();
  factory SearchSubProject.fromJson(Map<String, dynamic> json) =>
      _$SearchSubProjectFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SearchSubProjectToJson(this);
}

@JsonSerializable() // same as SubProjectList in C#
class SubProjectList {
  String? OrderNumber;
  String? ContactName;
  String? ContactNumber;
  String? BusinessName;
  String? FullAddress;
  String? CreatedByName;
  String? AdditionalFieldAns;
  DateTime? CreatedDate;
  DateTime? OrderDate;
  String? Id;
  int? IsApprovalPending;
  String? SubCategoryId;
  String? CategoryId;
  String? Process;
  String? StatusName;
  String? ProjectTitle;
  String? ColorCode;
  String? Category;
  String? SubCategory;
  SubProjectList();

  factory SubProjectList.fromJson(Map<String, dynamic> json) =>
      _$SubProjectListFromJson(json);

  Map<String, dynamic> toJson() => _$SubProjectListToJson(this);
}

@JsonSerializable() // same as UserTrackingViewModel in C#
class UserTrackingViewModel {
  String? Id;
  String? UserId;
  double? Latitude;
  double? Longitude;
  int? Type;
  DateTime? Date;
  double? TotalSpendMinutes;
  String? UserName;
  String? Address;
  String? DeviceInfo;
  String? EmployeeCode;
  String? EmployeeName;

  UserTrackingViewModel();

  factory UserTrackingViewModel.fromJson(Map<String, dynamic> json) =>
      _$UserTrackingViewModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserTrackingViewModelToJson(this);
}

@JsonSerializable()
class AddressComponent {
  String? long_name;
  String? short_name;
  List<dynamic>? types;

  AddressComponent();
  Map<String, dynamic> toJson() => _$AddressComponentToJson(this);

  factory AddressComponent.fromJson(Map<String, dynamic> json) =>
      _$AddressComponentFromJson(json);
}

@JsonSerializable() // same as EntityDetails in C#
class EntityDetails {
  String? Id;
  String? EntityName;
  String? SearchCompanyName;
  String? EntityCode;
  String? RegistrationNo;
  String? ContactName;
  String? ContactNo;
  String? AlternateNo;
  String? TaxNo;
  String? Email;
  String? CompAddress;
  String? FullAddress;
  String? CustomerName;
  String? BankName;
  String? BranchName;
  String? AccountType;
  String? AccountNo;
  int? Leads;
  int? Orders;
  int? CustomerOrder;
  double? LostRevenue;
  int? Opportunities;
  double? Revenue;
  double? DueAmt;
  DateTime? LastOrderDate;
  double? TotalAmount;
  int? PendingComplaints;
  int? InprogressComplaints;
  int? ResolveComplaints;
  String? MSMENo;
  EntityDetails();
  Map<String, dynamic> toJson() => _$EntityDetailsToJson(this);

  factory EntityDetails.fromJson(Map<String, dynamic> json) =>
      _$EntityDetailsFromJson(json);
}

@JsonSerializable() // C# name same EntitySearch
class EntitySearch extends DataTableSearch {
  String? EntityId;
  String? BusinessNo;
  String? EntityName;
  String? BusinessName;
  String? ContactName;
  String? CityId;
  String? StateId;
  String? RegistrationNo;
  String? EntityCode;
  String? BranchId;
  String? EntityType;
  String? ContactNo;
  String? ProductCategoryId;
  String? ProductLineId;
  String? SourceBy;
  bool? ISKEYCustomer;
  String? ISKEYCustomerString;
  String? CustomerCategoryId;
  String? CustomerSubCategoryId;
  String? ProductId;
  String? ProductVariantId;
  String? CustomerType;
  String? QuickSearch;
  String? Role;
  String? SortBy;
  String? SortOrder;
  bool? IsGST;
  bool? IsCustomerRegistration;
  String? TerritoryId;
  String? SearchByLocation;
  int? ApprovalStatus;
  String? AccountManagerId;
  List<ViewAdditinalFieldDetails>? AdditionalField;
  String? ZoneId;
  List<String>? VendorType;
  String? TaxNo;
  EntitySearch();

  @override
  Map<String, dynamic> toJson() => _$EntitySearchToJson(this);

  factory EntitySearch.fromJson(Map<String, dynamic> json) =>
      _$EntitySearchFromJson(json);
}

@JsonSerializable() // same as C#  name EntityList, CustomerList(merged in this)
class EntityList extends DatatableCommon {
  String? Id;
  String? EntityName;
  String? EntityCode;
  String? RegistrationNo;
  String? Address1;
  String? Address2;
  String? Zipcode;
  String? City;
  String? CityId;
  String? CityName;
  String? StateID;
  String? State;
  String? District;
  String? Taluka;
  String? SDistrict;
  String? STaluka;
  String? Country;
  String? ContactName;
  String? ContactNo;
  String? AlternateNo;
  int? Salutation;
  String? TaxNo;
  String? EmailId;
  String? CompAddress;
  String? FullAddress;
  String? EntityType;
  //  List<BranchList> aBranchList ;
  //  List<String> ProductCategoryList ;
  String? ProductCategories;
  String? ProductName;
  String? ProductCategoryId;
  String? EntityId;
  String? ProductCategory;
  String? ReferenceId;
  bool? IsManufacture;
  int? EntityNo;
  String? CustomerName;
  String? Description;
  bool? MSME;
  int? Rating;
  String? CompanyName;
  String? DistrictName;
  String? TalukaName;
  String? SourceBy;
  String? SalesCommissionId;
  String? CommissionName;
  String? ProductLineName;
  String? CustomerSubCategoryName;
  String? CustomerCategoryName;
  String? EntityPrefixNo;
  String? UserId;
  String? InvoiceDue;
  double? CreditLimit;
  String? ShortName;
  String? ParentAccountId;
  String? ProductLineId;
  String? CustomerCategoryId;
  String? CustomerSubCategoryId;
  String? AccountManagerId;
  String? AccountManagerName;
  String? ProductVariantId;
  String? CustomerType;
  bool? IsActive;
  bool? ISKEYCustomer;
  String? CreatedBy;
  DateTime? CreatedDate;
  String? MappedUser;
  bool? IsAuthorized;
  bool? ApprovalStatus;
  String? WorkFlowId;
  String? StatusName;
  String? ParentId;
  List<String>? VendorType;
  String? VendorTypeName;
  String? LocationId;
  bool? IsCompany;
  String? DealerCompanyId;
  String? GroupNameId;
  bool? IsJobWork;
  String? DeactivateReason;
  String? SearchCompanyName;
  String? Name;
  String? Phone1;
  String? Phone2;
  String? Email;
  String? GSTNumber;
  String? EntityLocationId;
  EntityList();

  @override
  Map<String, dynamic> toJson() => _$EntityListToJson(this);

  factory EntityList.fromJson(Map<String, dynamic> json) =>
      _$EntityListFromJson(json);
}

@JsonSerializable()
class ProductSerialTrackSearch extends DataTableSearch {
  DateTime? InventoryDate;
  String? SerialNo;
  String? CustomerName;
  String? OrderNo;
  String? ProductName;
  bool? IsSearch;
  String? InvoiceNo;
  String? CustomerId;

  ProductSerialTrackSearch();
  @override
  Map<String, dynamic> toJson() => _$ProductSerialTrackSearchToJson(this);

  factory ProductSerialTrackSearch.fromJson(Map<String, dynamic> json) =>
      _$ProductSerialTrackSearchFromJson(json);
}

@JsonSerializable()
class ProductSerialTrackList extends DatatableCommon {
  String? Id;
  String? ProductName;
  String? OrderNo;
  int? Qty;
  DateTime? OrderDate;
  String? CustomerName;
  String? ProductVariantId;
  String? ProductSerialNo;
  String? Status;
  String? OrderDateString;
  String? CompanyWarrantyDue;
  String? CustomerWarrantyDue;
  String? InvoiceNo;
  String? PONumber;
  bool? IsDispatch;
  bool? IsReplaced;
  int? InventoryStatus;
  String? WarehouseName;
  bool? IsTransferStock;
  bool? IsReturn;
  bool? IsOpenStock;
  String? AssemblingDisassemblingId;
  String? ManufacturingOrder;
  String? SalesOrderID;
  String? PurchaseOrderID;
  String? WareHouseLocation;
  int? ReplacementType;
  String? WareHouseLocationFullName;
  String? statusName;
  String? statusColor;
  String? QcStatus;
  String? DCNReceiveId;
  String? InventoryReferenceId;

  ProductSerialTrackList();
  @override
  Map<String, dynamic> toJson() => _$ProductSerialTrackListToJson(this);

  factory ProductSerialTrackList.fromJson(Map<String, dynamic> json) =>
      _$ProductSerialTrackListFromJson(json);
}

@JsonSerializable()
class WorkOrderNumber {
  String? OrderId;
  String? Id;
  String? WorkOrderId;
  String? ProductLineId;
  String? WorkOrderNo;
  String? get Name => WorkOrderNo;
  DateTime? WorkOrderDate;
  DateTime? CompletionDate;
  String? CategoryId;
  String? SubCategoryId;
  String? CircleName;
  int? TotalBeneficiary;
  int? TotalNewBeneficiary;
  int? TotalContractorAssigned;
  int? TotalInstallerAssigned;
  WorkOrderNumber();

  Map<String, dynamic> toJson() => _$WorkOrderNumberToJson(this);
  factory WorkOrderNumber.fromJson(Map<String, dynamic> json) =>
      _$WorkOrderNumberFromJson(json);
}

@JsonSerializable()
class GenerateSerialNoModel {
  String? Pallet;
  String? Prefix;
  int? Start;
  int? End;
  int? Padding;
  GenerateSerialNoModel();

  Map<String, dynamic> toJson() => _$GenerateSerialNoModelToJson(this);
  factory GenerateSerialNoModel.fromJson(Map<String, dynamic> json) =>
      _$GenerateSerialNoModelFromJson(json);
}

@JsonSerializable()
class PalletWiseGroup {
  String? GroupName;
  int GroupQuantity = 0;
  int Index = 0; // use for managing the serial no
  List<String> SerialNoList = [];
  PalletWiseGroup();

  Map<String, dynamic> toJson() => _$PalletWiseGroupToJson(this);
  factory PalletWiseGroup.fromJson(Map<String, dynamic> json) =>
      _$PalletWiseGroupFromJson(json);
}

@JsonSerializable()
class BreakTime extends BaseEntity {
  String? UserId;
  DateTime? StartTime;
  DateTime? EndTime;
  String? TimeSheetId;
  BreakTime();

  @override
  Map<String, dynamic> toJson() => _$BreakTimeToJson(this);
  factory BreakTime.fromJson(Map<String, dynamic> json) =>
      _$BreakTimeFromJson(json);
}

@JsonSerializable(explicitToJson: true) // TimeSheetViewModel same name as C#
class TimeSheetViewModel {
  String? Id;
  bool? IsDelete;
  String? CreatedBy;
  DateTime? CreatedDate;
  String? UpdatedBy;
  DateTime? UpdatedDate;
  String? UserId;
  DateTime? CheckIn;
  DateTime? CheckOut;
  String? CheckInLocation;
  String? CheckOutLocation;
  String? LateComing;
  String? OverTimeStatus;
  String? OverTimeHours;
  String? OverTimeComments;
  String? EmployeeId;
  DateTime? Date;
  String? DateString;
  double? CheckinLatitude;
  double? CheckinLongitude;
  double? CheckoutLatitude;
  double? CheckoutLongitude;
  String? Comments;
  String? ShiftId;
  String? BiometricId;
  DateTime? AttendanceDate;
  DateTime? CommentsDate;
  String? TotalWorkingHours;
  String? TotalBreakHours;
  List<TaskListModel>? TaskList;
  List<TaskListModel>? ListOfBreaks;
  List<UserShiftViewModel>? UserShiftList;
  List<TimeSheetViewModel>? AllTimeSheetList;

  TimeSheetViewModel();

  Map<String, dynamic> toJson() => _$TimeSheetViewModelToJson(this);

  factory TimeSheetViewModel.fromJson(Map<String, dynamic> json) =>
      _$TimeSheetViewModelFromJson(json);
}

@JsonSerializable() // TimeSheetData same name as C#
class UserShiftViewModel {
  String? Id;
  String? EmployeeId;
  String? UserId;
  String? StartTime;
  String? EndTime;
  DateTime? StartDateTime;
  DateTime? EndDateTime;
  String? ShiftCode;
  String? ShiftName;
  String? get Name => ShiftName;
  UserShiftViewModel();

  Map<String, dynamic> toJson() => _$UserShiftViewModelToJson(this);

  factory UserShiftViewModel.fromJson(Map<String, dynamic> json) =>
      _$UserShiftViewModelFromJson(json);
}

@JsonSerializable() // QcInwardSearch same name as C#

class QcInwardSearch extends DataTableSearch {
  String? BranchId;
  String? ReferenceId;
  String? OrderNo;
  String? EntityName;
  String? GRN;
  String? Product;
  String? Status;
  QcInwardSearch();
  @override
  Map<String, dynamic> toJson() => _$QcInwardSearchToJson(this);

  factory QcInwardSearch.fromJson(Map<String, dynamic> json) =>
      _$QcInwardSearchFromJson(json);
}

@JsonSerializable() // QcInwardDatatableList same name as C#
class QcInwardDatatableList extends DatatableCommon {
  String? Id;
  String? QcFormId;
  String? ReferenceId;
  String? InventoryId;
  String? InventoryAdjustmentId;
  String? ProductVariantId;
  String? WarehouseName;
  String? Vendor;
  String? OrderNumber;
  String? OrderDate;
  String? ProductVariantName;
  String? InvoiceNumber;
  String? Uom;
  String? Status;
  String? QcType;
  int? UOMDecimalPoint;
  double? Qty;
  double? PassedQty;
  double? FailedQty;
  double? GRNQty;
  double? ReturnQty;
  String? StatusLabel;
  String get colorCode {
    var color = '';
    if (Status == 'Pending') {
      color = '#444444';
    } else if (Status == 'Failed') {
      color = '#dd4b39';
    } else if (Status == 'Passed') {
      color = '#00a65a';
    } else if (Status == 'In-Process') {
      color = '#f39c12';
    } else if (Status == 'Completed') {
      color = '#00a65a';
    } else {
      color = '';
    }
    return color;
  }

  String? TemplateId;
  QcInwardDatatableList();
  @override
  Map<String, dynamic> toJson() => _$QcInwardDatatableListToJson(this);

  factory QcInwardDatatableList.fromJson(Map<String, dynamic> json) =>
      _$QcInwardDatatableListFromJson(json);
}

@JsonSerializable() // QCHistoryDetails same name as C#
class QCHistoryDetails {
  String? QCBy;
  String? Status;
  double? QcQty;
  double? PassedQty;
  double? FailedQty;
  String? UpdatedDate;
  QCHistoryDetails();
  Map<String, dynamic> toJson() => _$QCHistoryDetailsToJson(this);
  factory QCHistoryDetails.fromJson(Map<String, dynamic> json) =>
      _$QCHistoryDetailsFromJson(json);
}

@JsonSerializable(explicitToJson: true)
// MaterialRequisitionModel same name as C#
class MaterialRequisitionModel {
  MaterialRequisitionBM? MaterialRequisition;
  bool? CopyMr;
  bool? IsExistingMR;
  String? ExistingMRId;
  List<RequestedProductBM>? RequestedProduct;

  MaterialRequisitionModel();
  Map<String, dynamic> toJson() => _$MaterialRequisitionModelToJson(this);
  factory MaterialRequisitionModel.fromJson(Map<String, dynamic> json) =>
      _$MaterialRequisitionModelFromJson(json);
}

@JsonSerializable()
class MaterialRequisitionBM extends BaseEntity {
  //C# name => MaterialRequisition
  String? ReferenceId;
  String? WarehouseId;
  int? MaterialRequisitionNo;
  String? MaterialRequisitionPrefix;
  String? BranchId;
  String? Status;
  DateTime? DispatchDate;
  DateTime? RequiredOn;
  String? MRType;
  String? Remark;
  String? ProductLineId;
  String? CategoryId;
  String? SubCategoryId;
  bool? MrStatus;
  MaterialRequisitionBM();
  factory MaterialRequisitionBM.fromJson(Map<String, dynamic> json) =>
      _$MaterialRequisitionBMFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$MaterialRequisitionBMToJson(this);
}

@JsonSerializable() //C# name => RequestedProduct
class RequestedProductBM {
  String? MaterialRequisitionId;
  String? ProductVariantId;
  String? UnitConversionId;
  double? Quantity;
  double? ApprovedQuantity;
  double? Rate;
  String? ProductName;
  String? Remarks;
  double? ApprovedPRQuantity;
  double? ApprovedMOQuantity;
  bool? IsShowMake;
  String? Assignto;
  String? POIndentId;
  String? RFQIndentId;
  bool? IsPOCancelled;
  String? RemoveProductVariantId;
  String? ItemDescription;
  RequestedProductBM();

  factory RequestedProductBM.fromJson(Map<String, dynamic> json) =>
      _$RequestedProductBMFromJson(json);

  Map<String, dynamic> toJson() => _$RequestedProductBMToJson(this);
}

@JsonSerializable() // MRTransactionList same name as C#
class MRTransactionList {
  String? Id;
  String? MaterialRequisitionPrefixNo;
  String? WarehouseName;
  String? StatusName;
  String? ColorCode;
  String? RequestedBy;
  String? RequestedDate;
  String? ApprovedBy;

  MRTransactionList();
  Map<String, dynamic> toJson() => _$MRTransactionListToJson(this);
  factory MRTransactionList.fromJson(Map<String, dynamic> json) =>
      _$MRTransactionListFromJson(json);
}

@JsonSerializable() // MaterialRequisitionList same name as C#

class MaterialRequisitionList extends DatatableCommon {
  String? ReferenceId;
  String? ManufacturingOrderId;
  String? WarehouseId;
  int? MaterialRequisitionNo;
  String? MaterialRequisitionPrefix;
  String? MaterialRequisitionPrefixNo;
  String? BranchId;
  String? OrderName;
  String? BoldOrderName;
  String? WarehouseName;
  String? WarehouseCode;
  String? CustomerOrderNo;
  String? ManufacturingOrderNo;
  String? BranchName;
  String? EntityId;
  DateTime? ApprovalDate;
  bool? ApprovalStatus;
  String? CustomerOrderId;
  DateTime? RequestedDate;
  String? Type;
  String? Id;
  String? Status;
  String? StatusName;
  String? ProductName;
  String? ColorCode;
  String? CreatedBy;
  String? ApprovedBy;
  DateTime? RequiredOn;
  String? CurrencySign;
  String? CoOrderID;
  double? TotalAmount;
  double? PaidAmount;
  double? DueAmount;
  String? PaymentTermsName;
  String? OrderType;
  String? ManufacturingProductName;
  bool? IsPOCreated;
  bool? DisableMRDelete;
  bool? IsMrMO;
  String? MRType;
  String? Remark;
  bool? AllowOverdueProduction;
  String? ProjectBillingAddress;
  String? ProjectShippingAddress;
  String? LogoUrl;
  String? ProductLineId;
  String? CategoryId;
  String? SubCategoryId;
  String? ProductLineName;
  String? CategoryName;
  int? IsApprovalPending;
  int? ApprovalLevel;
  String? ApprovalRole;
  String? ApprovalUser;
  String? SubCategoryName;

  String? WarehouseLocationId;
  MaterialRequisitionList();
  @override
  Map<String, dynamic> toJson() => _$MaterialRequisitionListToJson(this);
  factory MaterialRequisitionList.fromJson(Map<String, dynamic> json) =>
      _$MaterialRequisitionListFromJson(json);
}

@JsonSerializable() // GetRequestedProducts is a method name returning Object
class GetRequestedProducts {
  MaterialRequisitionList? MaterialRequest;
  List<RequestedProductList>? RequestedProduct;
  LastApprovalDetailsModel? LastApprovalDetails;
  String? SelectedCheckBox;
  GetRequestedProducts();
  Map<String, dynamic> toJson() => _$GetRequestedProductsToJson(this);
  factory GetRequestedProducts.fromJson(Map<String, dynamic> json) =>
      _$GetRequestedProductsFromJson(json);
}

@JsonSerializable() // MaterialReqSearch is a method name returning Object
class MaterialReqSearch extends DataTableSearch {
  String? MaterialReqNo;
  String? OrderNo;
  DateTime? FromDate;
  DateTime? ToDate;
  String? BranchId;
  String? Status;
  String? Requestedby;
  String? ProductLineId;
  String? CategoryId;
  String? SubCategoryId;
  MaterialReqSearch();
  @override
  Map<String, dynamic> toJson() => _$MaterialReqSearchToJson(this);
  factory MaterialReqSearch.fromJson(Map<String, dynamic> json) =>
      _$MaterialReqSearchFromJson(json);
}

@JsonSerializable() // UserCategories is a method name returning Object
class UserCategories extends BaseEntity {
  String? UserId;
  String? CategoryId;
  UserCategories();
  @override
  Map<String, dynamic> toJson() => _$UserCategoriesToJson(this);
  factory UserCategories.fromJson(Map<String, dynamic> json) =>
      _$UserCategoriesFromJson(json);
}

@JsonSerializable() // WareHouseList is a method name returning Object

class WareHouseList {
  String? Id;
  String? WarehouseName;
  String? get Name => WarehouseName;
  String? ReferenceId;
  bool? IsSiteWarehouse;
  bool? IsDisable;
  WareHouseList();

  Map<String, dynamic> toJson() => _$WareHouseListToJson(this);
  factory WareHouseList.fromJson(Map<String, dynamic> json) =>
      _$WareHouseListFromJson(json);
}

@JsonSerializable() // same as QcFormDetails  in C#
class QcFormDetails {
  SurveyInformation? QcFormData;
  QcProductDetailsVM? QcProductDetails;
  QcFormDetails();

  Map<String, dynamic> toJson() => _$QcFormDetailsToJson(this);
  factory QcFormDetails.fromJson(Map<String, dynamic> json) =>
      _$QcFormDetailsFromJson(json);
}

@JsonSerializable() // Changed as QcProductDetails in C#
class QcProductDetailsVM {
  String? QcInwardId;
  double? PassedQty;
  double? FailedQty;
  bool? QcCheck;
  String? QcCheckBy;
  DateTime? QcCheckDate;
  QcProductDetailsVM();
  Map<String, dynamic> toJson() => _$QcProductDetailsVMToJson(this);
  factory QcProductDetailsVM.fromJson(Map<String, dynamic> json) =>
      _$QcProductDetailsVMFromJson(json);
}

@JsonSerializable() // same as QcFormData in C#
class QcFormData {
  List<SurveyAnswer>? QuestList;
  QcProductDetailsVM? QcProductDetails;
  int? QcInwardType;

  QcFormData();
  Map<String, dynamic> toJson() => _$QcFormDataToJson(this);
  factory QcFormData.fromJson(Map<String, dynamic> json) =>
      _$QcFormDataFromJson(json);
}

@JsonSerializable() // same as SurveyDocumentViewModel in C#
class SurveyDocumentViewModel {
  String? JobId;
  String? ReferenceId;
  String? QuestionId;
  SurveyDocumentViewModel();
  Map<String, dynamic> toJson() => _$SurveyDocumentViewModelToJson(this);
  factory SurveyDocumentViewModel.fromJson(Map<String, dynamic> json) =>
      _$SurveyDocumentViewModelFromJson(json);
}

@JsonSerializable()
class ExpenseBookingMappedPOViewModel {
  String? Id;
  bool? IsDelete;
  String? CreatedBy;
  DateTime? CreatedDate;
  String? UpdatedBy;
  DateTime? UpdatedDate;
  String? POId;
  String? ExpenseBookingId;
  double? Percentage;
  double? AllocatedAmount;
  String? OrderNo;
  double? OrderAmount;
  ExpenseBookingMappedPOViewModel();
  Map<String, dynamic> toJson() =>
      _$ExpenseBookingMappedPOViewModelToJson(this);
  factory ExpenseBookingMappedPOViewModel.fromJson(Map<String, dynamic> json) =>
      _$ExpenseBookingMappedPOViewModelFromJson(json);
}

@JsonSerializable() //  C# model Name => AddConsumerNoData
class AddConsumerNoDataVM {
  String? FieldName;
  String? Answer;
  int? AnswerCount;

  AddConsumerNoDataVM();
  Map<String, dynamic> toJson() => _$AddConsumerNoDataVMToJson(this);
  factory AddConsumerNoDataVM.fromJson(Map<String, dynamic> json) =>
      _$AddConsumerNoDataVMFromJson(json);
}

@JsonSerializable() // Model which is used in GetEntityList API in Inventory Controller
class GetEntityListVM {
  String? EntityId;
  String? Email;
  String? Address1;
  String? Address2;
  String? City;
  String? ContactName;
  String? ContactNo;
  String? Country;
  String? State;
  String? District;
  String? Taluka;
  String? Zipcode;
  String? RegistrationNo;
  String? EntityCode;
  String? EntityName;
  String? get Name => EntityName ?? ContactName;
  String? TaxNo;
  String? SearchCompanyName;
  String? EntityType;

  GetEntityListVM();
  Map<String, dynamic> toJson() => _$GetEntityListVMToJson(this);
  factory GetEntityListVM.fromJson(Map<String, dynamic> json) =>
      _$GetEntityListVMFromJson(json);
}

@JsonSerializable()
class getFlagValue {
  String? ProductLine;
  String? Category;
  String? SubCategory;

  getFlagValue();
  Map<String, dynamic> toJson() => _$getFlagValueToJson(this);
  factory getFlagValue.fromJson(Map<String, dynamic> json) =>
      _$getFlagValueFromJson(json);
}

@JsonSerializable()
class MainDocumentLibrary extends DatatableCommon {
  String? Id;
  String? Type;
  String? TenantId;
  String? ParentId;
  String? Name;
  String? Src;
  String? UniqueDocumentName;
  String? CreatedBy;
  DateTime? CreatedDate;
  int? FileInsideFolder = 0;

  MainDocumentLibrary();
  Map<String, dynamic> toJson() => _$MainDocumentLibraryToJson(this);
  factory MainDocumentLibrary.fromJson(Map<String, dynamic> json) =>
      _$MainDocumentLibraryFromJson(json);
}

@JsonSerializable()
class SearchDocumentLibrary extends DataTableSearch {
  String? Type;
  String? TenantId;
  String? ParentId;
  SearchDocumentLibrary();

  factory SearchDocumentLibrary.fromJson(Map<String, dynamic> json) =>
      _$SearchDocumentLibraryFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SearchDocumentLibraryToJson(this);
}

@JsonSerializable()
class DownloadFiles {
  String? name;
  String? type;

  DownloadFiles();
  Map<String, dynamic> toJson() => _$DownloadFilesToJson(this);
  factory DownloadFiles.fromJson(Map<String, dynamic> json) =>
      _$DownloadFilesFromJson(json);
}

@JsonSerializable()
class CallLogList extends DatatableCommon {
  String? Id;
  DateTime? CallDateTime;
  DateTime? NextCallDateTime;
  String? CallDescription;
  String? CallStatus;
  String? CallStatusName;
  String? LeadPrefixNo;
  String? CustomerName;
  String? CreatedByName;
  CallLogList();

  factory CallLogList.fromJson(Map<String, dynamic> json) =>
      _$CallLogListFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$CallLogListToJson(this);
}

@JsonSerializable()
class CallLogSearch extends DataTableSearch {
  String? Id;
  String? ReferenceId;
  CallLogSearch();

  factory CallLogSearch.fromJson(Map<String, dynamic> json) =>
      _$CallLogSearchFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$CallLogSearchToJson(this);
}

@JsonSerializable() // LeadList same name as C#
class CheckLeadList extends DatatableCommon {
  String? CreatedBy;
  String? Id;
  int? LeadNo = 0;
  String? CompanyName;
  String? EntityName;
  String? CompanyId;
  String? EntityId;
  String? RightCode;
  String? Email;
  String? ContactName;
  String? ContactNo;
  String? AlternateNo;
  // String? FullAddress = null;
  String? Country;
  String? State;
  String? District;
  String? Taluka;
  String? City;
  String? Quality;
  String? DealerName;
  String? LeadAssignees;
  String? AdditionalFieldAns;
  String? AdditionalFieldKilowattAns;
  String? LostReason;
  String? Address1;
  String? Address2;
  String? Zipcode;
  String? AboutUs;
  String? LeadStatus;
  String? AssignTo;
  String? LeadSourceOther;
  String? CurrencyId;
  double? LeadAmount;
  String? Description;
  String? Category;
  String? CategoryName;
  String? LeadStatusName;
  String? SearchCompanyName;
  String? ProductCategoryId;
  String? LeadQualityId;
  String? ColorCode;
  String? DealerId;
  DateTime? CreatedDate;
  DateTime? LeadDate;
  String? CreatedDateDateString;
  String? FullCustomerName;
  String? CurrencySign;
  String? LeadPrefix;
  String? TaxNo;
  String? RegistrationNo;
  String? LeadPrefixNo;
  String? LostReasonName;
  String? DistrictName;
  String? CityName;
  String? CountryName;
  String? StateName;
  String? FullAddress;
  String? CustomerReference;
  String? CustomerReferenceName;
  String? CustomerName;
  bool? IsOpportunity;
  String? SubCategory;
  String? Process;
  DateTime? EstimateClosingDate;
  String? CreatedByName;
  String? SubCategoryName;
  String? ProductLine;
  // LastApprovalDetail? LastApprovalDetails = null;
  String? TerritoryId;
  bool? IsDisableFields;
  DateTime? NextFollowUpDate;
  String? TaskCategoryId;
  String? ProjectNumber;
  int? Salutation;
  DateTime? NextActivityDate;
  String? ConvertedLeadNo;
  String? AccountManagerId;
  String? AccountManagerName;
  // DuplicateLeadStatusType? DuplicateLeadStatus = null;
  bool? IsDuplicateLead;
  int? NotesCount = 0;
  String? BillingCompanyId;
  int? IsApprovalPending;
  CheckLeadList();
  factory CheckLeadList.fromJson(Map<String, dynamic> json) =>
      _$CheckLeadListFromJson(json);
  @override
  Map<String, dynamic> toJson() => _$CheckLeadListToJson(this);
}

@JsonSerializable() // DPROrderProcessList same name as C#
class DPROrderProcessList {
  String? Id;
  String? ProcessName;
  double? TotalComponents;
  String? UOM;
  String? UnitOfMeasurement;
  double? Completed;
  double? Balance;
  double? BaselineAskingRate;
  double? RequiredAskingRate;
  String? TodaysCompletion;
  String? Remark;
  String? PlannedStartDate;
  String? PlannedEndDate;
  String? ActualStartDate;
  String? ActualEndDate;
  double? TargetByDPRdate;
  String? ParentProcessName;
  DPROrderProcessList();

  Map<String, dynamic> toJson() => _$DPROrderProcessListToJson(this);

  factory DPROrderProcessList.fromJson(Map<String, dynamic> json) =>
      _$DPROrderProcessListFromJson(json);
}

@JsonSerializable() // WorkerDataForApp same name as C#
class WorkerProjectsList {
  String? OrderId;
  String? ProjectTitle;
  String? CustomerName;
  String? ProjectNo;
  WorkerProjectsList();

  Map<String, dynamic> toJson() => _$WorkerProjectsListToJson(this);

  factory WorkerProjectsList.fromJson(Map<String, dynamic> json) =>
      _$WorkerProjectsListFromJson(json);
}

@JsonSerializable() // WorkerDataForApp same name as C#
class WorkerDataForApp {
  String? WorkerId;
  String? Image;
  String? WorkerNumber;
  String? FirstName;
  String? LastName;
  String? FullName;
  String? Gender;
  DateTime? PunchInTime;
  DateTime? PunchOutTime;
  bool? IsPresent;
  bool? IsSelected;
  String? Designation;
  String? WorkerAttendanceId;
  WorkerDataForApp();

  Map<String, dynamic> toJson() => _$WorkerDataForAppToJson(this);

  factory WorkerDataForApp.fromJson(Map<String, dynamic> json) =>
      _$WorkerDataForAppFromJson(json);
}

@JsonSerializable() // WorkerAttendanceVM same name as C#
class WorkerAttendanceVM {
  String? Status;
  String? CreatedBy;
  DateTime? AttendanceDateTime;
  String? ReferenceId;
  List<String>? WorkerIds;
  WorkerAttendanceVM();

  Map<String, dynamic> toJson() => _$WorkerAttendanceVMToJson(this);

  factory WorkerAttendanceVM.fromJson(Map<String, dynamic> json) =>
      _$WorkerAttendanceVMFromJson(json);
}

@JsonSerializable() // WorkerAttendance same name as C#
class WorkerAttendance {
  String? Id;
  String? WorkerId;
  String? ReferenceId;
  String? UpdatedBy;
  DateTime? CheckIn;
  DateTime? CheckOut;
  WorkerAttendance();

  Map<String, dynamic> toJson() => _$WorkerAttendanceToJson(this);

  factory WorkerAttendance.fromJson(Map<String, dynamic> json) =>
      _$WorkerAttendanceFromJson(json);
}

@JsonSerializable() // InventoryReceivedModalInfo same name as C#
class InventoryReceivedModalInfo {
  String? Id;
  String? InventoryId;
  String? ReceivedBy;
  DateTime? ReceivedDate;
  String? ImageName;
  String? ImageTitle;
  String? ImageType;
  String? ReceivedDate1;
  bool? OwnData;
  String? UploadBy;
  InventoryReceivedModalInfo();

  Map<String, dynamic> toJson() => _$InventoryReceivedModalInfoToJson(this);

  factory InventoryReceivedModalInfo.fromJson(Map<String, dynamic> json) =>
      _$InventoryReceivedModalInfoFromJson(json);
}

@JsonSerializable() // RegularizationSearch same name as C#
class RegularizationSearch extends DataTableSearch {
  String? EmployeeId;
  String? Designation;
  String? Department;
  DateTime? FromDate;
  DateTime? ToDate;
  String? BranchId;
  bool? IsFromMobileAPP;
  String? CommonSearch;
  List<String>? UserRole;
  String? SearchStatus;
  String? EmployeeName;
  String? QuickSearch;
  String? QuickSearchStatus;
  String? ApprovalLevel;

  RegularizationSearch();

  @override
  Map<String, dynamic> toJson() => _$RegularizationSearchToJson(this);

  factory RegularizationSearch.fromJson(Map<String, dynamic> json) =>
      _$RegularizationSearchFromJson(json);
}

@JsonSerializable() // RegularizationList same name as C#
class RegularizationList extends DatatableCommon {
  String? BranchId;
  String? Id;
  String? FullName;
  String? FirstName;
  String? LastName;
  DateTime? Date;
  DateTime? FromDate;
  DateTime? ToDate;
  String? Designation;
  String? Department;
  String? ApprovedBy;
  String? ApprovedByName;
  String? Comments;
  String? EmployeeId;
  String? StatusName;
  String? StatusId;
  String? CreatedDate;
  String? UpdatedDate;
  int? Order;
  String? LeaveApprovedBy;
  bool? IsAuthorized;
  String? WorkFlowId;
  String? IsApprovedByParent;
  List<int>? History;
  String? ReportingManagerId;
  String? RegularizationStatus;
  String? LookupItemId;
  String? UserId;
  bool? IsCancelLeave;
  int? ApprovalStatus;
  String? ApprovalStatusHistory;
  String? ApprovedByHistory;
  DateTime? OldCheckIn;
  DateTime? OldCheckOut;
  DateTime? NewCheckIn;
  DateTime? NewCheckOut;
  String? Day;
  bool? IsTimeSheetData;
  String? IsOnLeave;

  RegularizationList();

  @override
  Map<String, dynamic> toJson() => _$RegularizationListToJson(this);
  factory RegularizationList.fromJson(Map<String, dynamic> json) =>
      _$RegularizationListFromJson(json);
}

@JsonSerializable() // Regularization same name as C#
class Regularization extends BaseEntity {
  DateTime? FromDate;
  DateTime? ToDate;
  String? ApprovedBy;
  String? StatusId;
  String? EmployeeId;
  String? TenantId;
  Regularization();

  @override
  Map<String, dynamic> toJson() => _$RegularizationToJson(this);

  factory Regularization.fromJson(Map<String, dynamic> json) =>
      _$RegularizationFromJson(json);
}

@JsonSerializable() // RegularizationPreDataMapping same name as C#
class RegularizationPreDataMapping extends BaseEntity {
  String? Id;
  DateTime? FromDate;
  DateTime? ToDate;
  String? EmployeeId;
  String? ReferenceId;
  String? ApprovedBy;
  String? StatusId;
  String? Comments;
  String? TenantId;
  DateTime? OldCheckIn;
  DateTime? OldCheckOut;
  DateTime? NewCheckIn;
  DateTime? NewCheckOut;
  RegularizationPreDataMapping();

  @override
  Map<String, dynamic> toJson() => _$RegularizationPreDataMappingToJson(this);

  factory RegularizationPreDataMapping.fromJson(Map<String, dynamic> json) =>
      _$RegularizationPreDataMappingFromJson(json);
}

@JsonSerializable() // SaveRegularizationRequest same name as C#
class SaveRegularizationRequest  {
  Regularization? regularization;
  List<RegularizationPreDataMapping>? regularizationPreDataMapping;
  SaveRegularizationRequest();

  Map<String, dynamic> toJson() => _$SaveRegularizationRequestToJson(this);

  factory SaveRegularizationRequest.fromJson(Map<String, dynamic> json) =>
      _$SaveRegularizationRequestFromJson(json);
}

@JsonSerializable() // EmmployeeTimeSheet same name as C#
class EmmployeeTimeSheet {
  DateTime? CheckIn;
  DateTime? CheckOut;
  DateTime? DayDate;
  double? ActualLeaveCount;
  bool? IsHoliday;
  bool? IsOffDay;
  String? HolidayName;
  String? LeaveType;
  String? TotalWorkingHours;
  String? ExpectedWorkingHours;
  String? MinHalfDayHours;
  String? MinFullDayHours;
  EmmployeeTimeSheet();

  Map<String, dynamic> toJson() => _$EmmployeeTimeSheetToJson(this);

  factory EmmployeeTimeSheet.fromJson(Map<String, dynamic> json) =>
      _$EmmployeeTimeSheetFromJson(json);
}

@JsonSerializable() // GetFileFolderList same name as C#
class GetFileFolderList {
  String? Id;
  String? Type;
  String? ParentId;
  String? Name;
  String? Src;
  String? UniqueDocumentName;
  String? CreatedBy;
  DateTime? CreatedDate;
  GetFileFolderList();

  Map<String, dynamic> toJson() => _$GetFileFolderListToJson(this);

  factory GetFileFolderList.fromJson(Map<String, dynamic> json) =>
      _$GetFileFolderListFromJson(json);
}

@JsonSerializable() // GetWBSActivityNameByProject same name as C#
class GetWBSActivityNameByProject {
  String? OrderProcessId;
  String? ProcessStatusId;
  String? ProcessName;
  String? ParentProcessName;
  GetWBSActivityNameByProject();

  Map<String, dynamic> toJson() => _$GetWBSActivityNameByProjectToJson(this);

  factory GetWBSActivityNameByProject.fromJson(Map<String, dynamic> json) =>
      _$GetWBSActivityNameByProjectFromJson(json);
}