// ignore_for_file: constant_identifier_names

import 'package:get/get.dart';
import 'package:octabees/Middlewares/reinit_values_middleware.dart';
import 'package:octabees/Modules/Approvals/Views/detail_approval_view.dart';
import 'package:octabees/Modules/Approvals/Views/list_approvals_view.dart';
import 'package:octabees/Modules/Authentication/Binding/login_binding.dart';
import 'package:octabees/Modules/Authentication/View/company_code_view.dart';
import 'package:octabees/Modules/Authentication/View/login_view.dart';
import 'package:octabees/Modules/Authentication/View/splashscreen.dart';
import 'package:octabees/Modules/Authentication/View/user_location_View.dart';
import 'package:octabees/Modules/CheckInCheckOut/View/check_in_check_out_view_new.dart';
import 'package:octabees/Modules/Complaints/Binding/edit_complaint_binding.dart';
import 'package:octabees/Modules/Complaints/Binding/list_complaint_binding.dart';
import 'package:octabees/Modules/Complaints/View/edit_complaint_view.dart';
import 'package:octabees/Modules/Complaints/View/list_complaint_view.dart';
import 'package:octabees/Modules/Customer/View/edit_customer_view.dart';
import 'package:octabees/Modules/Customer/View/list_customer_view.dart';
import 'package:octabees/Modules/Customer/View/view_entity_view.dart';
import 'package:octabees/Modules/DPR/Binding/edit_dpr_binding.dart';
import 'package:octabees/Modules/DPR/Binding/list_dpr_binding.dart';
import 'package:octabees/Modules/DPR/View/edit_dpr_view.dart';
import 'package:octabees/Modules/DPR/View/list_dpr_view.dart';
import 'package:octabees/Modules/DashboardBiReports/DashboardNew.dart';
import 'package:octabees/Modules/DashboardBiReports/reports.dart';
import 'package:octabees/Modules/Expense/expense_edit/Binding/edit_expense_binding.dart';
import 'package:octabees/Modules/Expense/expense_edit/View/edit_expense_view.dart';
import 'package:octabees/Modules/Expense/payment_request_add/Binding/add_payment_request_binding.dart';
import 'package:octabees/Modules/Expense/payment_request_add/View/add_payment_request_view.dart';
import 'package:octabees/Modules/Job/Binding/related_job_binding.dart';
import 'package:octabees/Modules/Job/Binding/view_job_binding.dart';
import 'package:octabees/Modules/Job/View/list_job_view.dart';
import 'package:octabees/Modules/Job/View/related_jobs_view.dart';
import 'package:octabees/Modules/Job/View/survey_form_view.dart';
import 'package:octabees/Modules/Layout/Binding/layout_binding.dart';
import 'package:octabees/Modules/Layout/View/layout_view.dart';
import 'package:octabees/Modules/Layout/View/settings_view.dart';
import 'package:octabees/Modules/Lead/Binding/edit_lead_binding.dart';
import 'package:octabees/Modules/Lead/Binding/list_lead_binding.dart';
import 'package:octabees/Modules/Lead/Binding/view_lead_binding.dart';
import 'package:octabees/Modules/Lead/View/edit_lead_view.dart';
import 'package:octabees/Modules/Lead/View/list_lead_view.dart';
import 'package:octabees/Modules/Lead/View/view_lead_view.dart';
import 'package:octabees/Modules/Leave/View/edit_leave_view.dart';
import 'package:octabees/Modules/Leave/View/list_leave_view.dart';
import 'package:octabees/Modules/ManufacturingOrder/View/list_manufacturingOrder_view.dart';
import 'package:octabees/Modules/ManufacturingOrder/View/view_manufacturingOrder_view.dart';
import 'package:octabees/Modules/MaterialRequisition/View/edit_material_requisition_view.dart';
import 'package:octabees/Modules/MaterialRequisition/View/list_material_requisition_view.dart';
import 'package:octabees/Modules/MaterialRequisition/View/view_material_requisition_view.dart';
import 'package:octabees/Modules/Materials/Bindings/inventory_binding.dart';
import 'package:octabees/Modules/Materials/View/details_inventory_view.dart';
import 'package:octabees/Modules/Materials/View/inventory_view.dart';
import 'package:octabees/Modules/Materials/View/qc_Inward_view.dart';
import 'package:octabees/Modules/Order/Binding/list_order_binding.dart';
import 'package:octabees/Modules/Order/Binding/order_binding.dart';
import 'package:octabees/Modules/Order/View/edit_order_view.dart';
import 'package:octabees/Modules/Order/View/list_order_view.dart';
import 'package:octabees/Modules/Order/View/list_subproject_view.dart';
import 'package:octabees/Modules/Order/View/view_order_view.dart';
import 'package:octabees/Modules/Regularization/View/list_regularization_view.dart';
import 'package:octabees/Modules/TrackSerial/serial_track_view.dart';

import '../Authentication/View/forgotpassword.dart';
import '../DocumentLibrary/View/documents_library_view.dart';
import '../Expense/expense_list/Binding/expense_binding.dart';
import '../Expense/expense_list/View/expense_list_view.dart';
import '../Job/Binding/create_job_binding.dart';
import '../Job/Binding/list_job_binding.dart';
import '../Job/Binding/survey_form_binding.dart';
import '../Job/View/create_job_view.dart';
import '../Job/View/view_job_view.dart';
import '../Layout/View/profile_calendar_view.dart';
import '../Leave/Binding/edit_leave_binding.dart';
import '../Order/Binding/edit_order_binding.dart';
import '../Regularization/Binding/edit_regularization_binding.dart';
import '../Regularization/Binding/list_regularization_binding.dart';
import '../Regularization/View/edit_regularization_view.dart';
import '../WorkerAttendance/View/worker_attendance_view.dart';

abstract class _Paths {
  static const HOME = '/';

  static const LOGIN = '/login';
  static const DASHBOARD = '/dashboard';
  static const FORGOTPASSWORD = '/ForgotPassword';
  static const LAYOUT = '/Layout';
  static const COMPANYCODE = '/CompanyCode';
  static const LEAD = '/Leads';
  static const VIEW_LEAD = '/View/';
  static const EDIT_LEAD = '/Edit/';
  static const CheckInCheckOut = '/CheckInCheckOut';
  static const Task = '/Task';
  static const VIEW_JOB = '/ViewJOB/';
  static const CREATE_TASK = '/CreateTask/';
  static const SURVEY_FORM = '/SurveyForm/';
  static const Reschedule_Job = '/RescheduleJob/';
  static const Related_Job = '/Related_Job/';
  static const DPR = '/DPR';
  static const Edit_DPR = '/Edit_DPR/';
  static const Expense = '/Expense';
  static const EditExpense = '/EditExpense/';
  static const UserLocationMessage = '/UserLocationMessage';
  static const Order = '/Order';
  static const VIEW_ORDER = '/ViewORDER/';
  static const WBS_Date = '/WBS_Date/';
  static const Complaint = '/Complaint';
  static const EditComplaint = '/EditComplaint/';
  static const QuickTask = '/QuickTask';
  static const EditOrder = '/EditOrder';
  static const Approvals = '/Approvals';
  static const Inventory = '/Inventory';
  static const InventoryDetails = '/InventoryDetails';
  static const ApprovalDetail = '/ApprovalDetail';
  static const Leave = '/Leave';
  static const Edit_Leave = '/Edit_Leave/';
  static const REPORTS = '/Reports';
  static const ManufacturingOrder = '/ManufacturingOrder';
  static const ManufacturingOrderView = '/ManufacturingOrderView/';
  static const SUBPROJECTLIST = '/SubProject/';
  static const EditCustomer = '/EditCustomer';
  static const Customer = '/Customer';
  static const ViewEntity = '/ViewEntity/';
  static const TrackSerial = '/TrackSerial';
  static const QCInward = '/QCInward';
  static const Settings = '/Settings';
  static const Calendar = '/Calendar';
  static const MaterialRequisition = '/MaterialRequisition';
  static const ViewMaterialRequisition = '/ViewMR/';
  static const EditMaterialRequisition = '/EditMR';
  static const ProjectInventory = '/Materials';
  static const DocumentLibraryMain = '/DocumentLibraryMain';
  static const AddPaymentRequest = '/AddPaymentRequest/';
  static const WorkerAttendance = '/WorkerAttendance';
  static const Regularization = '/Regularization';
  static const EditRegularization = '/EditRegularization/';
}

abstract class Routes {
  static const HOME = _Paths.HOME;

  static const LOGIN = _Paths.LOGIN;
  static const UserLocationMessage = _Paths.UserLocationMessage;
  static const DASHBOARD = _Paths.LAYOUT + _Paths.DASHBOARD;
  static const FORGOTPASSWORD = _Paths.FORGOTPASSWORD;
  static const LAYOUT = _Paths.LAYOUT;
  static const COMPANYCODE = _Paths.COMPANYCODE;
  static const LEAD = _Paths.LAYOUT + _Paths.LEAD;
  static const VIEW_LEAD = LEAD + _Paths.VIEW_LEAD;
  static const EDIT_LEAD = LEAD + _Paths.EDIT_LEAD;
  static const CheckInCheckOut = _Paths.LAYOUT + _Paths.CheckInCheckOut;
  static const Task = _Paths.LAYOUT + _Paths.Task;
  static const VIEW_JOB = Task + _Paths.VIEW_JOB;
  static const CREATE_TASK = Task + _Paths.CREATE_TASK;
  static const SURVEY_FORM = _Paths.SURVEY_FORM;
  static const Reschedule_Job = _Paths.Reschedule_Job;
  static const Related_Job = _Paths.Related_Job;
  static const DPR = _Paths.LAYOUT + _Paths.DPR;
  static const Edit_DPR = DPR + _Paths.Edit_DPR;
  static const Expense = _Paths.LAYOUT + _Paths.Expense;
  static const EditExpense =
      _Paths.LAYOUT + _Paths.Expense + _Paths.EditExpense;
  static const Order = _Paths.LAYOUT + _Paths.Order;
  static const VIEW_ORDER = Order + _Paths.VIEW_ORDER;
  static const WBS_Date = _Paths.WBS_Date;
  static const Complaint = _Paths.LAYOUT + _Paths.Complaint;
  static const EditComplaint =
      _Paths.LAYOUT + _Paths.Complaint + _Paths.EditComplaint;
  static const QuickTask = _Paths.QuickTask;
  static const EditOrder = Order + _Paths.EditOrder;
  static const Approvals = _Paths.LAYOUT + _Paths.Approvals;
  static const Inventory = _Paths.LAYOUT + _Paths.Inventory;
  static const InventoryDetails = Inventory + _Paths.InventoryDetails;
  static const ApprovalDetail = Approvals + _Paths.ApprovalDetail;
  static const Leave = _Paths.LAYOUT + _Paths.Leave;
  static const Edit_Leave = Leave + _Paths.Edit_Leave;
  static const REPORTS = _Paths.LAYOUT + _Paths.REPORTS;
  static const ManufacturingOrder = _Paths.LAYOUT + _Paths.ManufacturingOrder;
  static const ManufacturingOrderView =
      ManufacturingOrder + _Paths.ManufacturingOrderView;
  static const SUBPROJECTLIST = VIEW_ORDER + _Paths.SUBPROJECTLIST;
  static const EditCustomer = _Paths.EditCustomer;
  static const Customer = _Paths.LAYOUT + _Paths.Customer;
  static const ViewEntity = Customer + _Paths.ViewEntity;
  static const TrackSerial = _Paths.LAYOUT + _Paths.TrackSerial;
  static const QCInward = Inventory + _Paths.QCInward;
  static const Settings = _Paths.LAYOUT + _Paths.Settings;
  static const Calendar = _Paths.LAYOUT + _Paths.Calendar;
  static const MaterialRequisition = _Paths.LAYOUT + _Paths.MaterialRequisition;
  static const ViewMaterialRequisition =
      MaterialRequisition + _Paths.ViewMaterialRequisition;
  static const EditMaterialRequisition =
      MaterialRequisition + _Paths.EditMaterialRequisition;
  static const ProjectInventory = VIEW_ORDER + _Paths.Inventory;
  static const DocumentLibraryMain = _Paths.LAYOUT + _Paths.DocumentLibraryMain;
  static const AddPaymentRequest = _Paths.LAYOUT + _Paths.Expense + _Paths.AddPaymentRequest;
  static const WorkerAttendance = _Paths.LAYOUT + _Paths.WorkerAttendance;
  static const Regularization = _Paths.LAYOUT + _Paths.Regularization;
  static const EditRegularization = Regularization + _Paths.EditRegularization;
  Routes._();
}

///TODO: always add middlewares: [ReInitValuesMiddleware()] for page transition,
/// do not add it for login related as it will reinitialize and if not found it will logged the user
//as it reinitialize the values to static variables if got empty some how

class AppPages {
  AppPages._();

  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.UserLocationMessage,
      page: () => const UserLocation(),
      bindings: const [],
      participatesInRootNavigator: true,
      preventDuplicates: true,
    ),
    GetPage(
      name: _Paths.HOME,
      page: () => const SplashScreenPage(),
      bindings: const [],
      participatesInRootNavigator: true,
      preventDuplicates: true,
    ),
    GetPage(
      name: _Paths.COMPANYCODE,
      page: () => const CompanyCodePage(),
      bindings: [LoginBinding()],
    ),
    GetPage(
      // middlewares: [
      //   //only enter this route when not authed
      //   EnsureNotAuthedMiddleware(),
      // ],
      name: _Paths.LOGIN,
      page: () => const LogInPage(),
      bindings: [LoginBinding()],
    ),
    GetPage(
      name: _Paths.FORGOTPASSWORD,
      page: () => const ForgotPasswordPage(),
    ),
    GetPage(
      name: _Paths.LAYOUT,
      page: () => const LayoutPage(),
      middlewares: [ReInitValuesMiddleware()],
      bindings: [LayoutBinding()],
      children: [
        GetPage(
          name: _Paths.DASHBOARD,
          page: () => const Dashboard(),
          middlewares: [ReInitValuesMiddleware()],
        ),
        GetPage(
          name: _Paths.LEAD,
          page: () => const ViewLeadList(),
          bindings: [LeadBinding()],
          middlewares: [ReInitValuesMiddleware()],
          children: [
            GetPage(
              name: _Paths.VIEW_LEAD,
              middlewares: [ReInitValuesMiddleware()],
              page: () => const LeadView(),
              arguments: const ['LeadId'],
              bindings: [LeadViewBinding()],
            ),
            GetPage(
              name: _Paths.EDIT_LEAD,
              middlewares: [ReInitValuesMiddleware()],
              page: () => const EditLead(),
              arguments: const ['LeadId'],
              bindings: [EditLeadBinding()],
            ),
          ],
        ),
        GetPage(
          name: _Paths.CheckInCheckOut,
          middlewares: [ReInitValuesMiddleware()],
          page: () => const CheckInCheckOutViewNew(),
        ),
        GetPage(
          name: _Paths.WorkerAttendance,
          middlewares: [ReInitValuesMiddleware()],
          page: () => const WorkerAttendanceView(),
        ),
        GetPage(
            name: _Paths.Regularization,
            middlewares: [ReInitValuesMiddleware()],
            page: () => const RegularizationList_View(),
            arguments: const [],
            bindings: [RegularizationListBinding()],
            children: [
              GetPage(
                name: _Paths.EditRegularization,
                middlewares: [ReInitValuesMiddleware()],
                page: () => const EditRegularizationView(),
                arguments: const ['Id'],
                bindings: [EditRegularizationBinding()],
              ),
            ]
            ),
        GetPage(
          name: _Paths.Task,
          middlewares: [ReInitValuesMiddleware()],
          page: () => const JobListView(),
          bindings: [JobListBinding()],
          children: [
            GetPage(
              name: _Paths.VIEW_JOB,
              middlewares: [ReInitValuesMiddleware()],
              page: () => const JobView(),
              arguments: const ['TaskId'],
              bindings: [JobViewBinding()],
            ),
            GetPage(
              name: _Paths.CREATE_TASK,
              middlewares: [ReInitValuesMiddleware()],
              page: () => const CreteJobView(),
              arguments: const [],
              bindings: [CreateJobBinding()],
            ),
          ],
        ),
        GetPage(
            name: _Paths.DPR,
            middlewares: [ReInitValuesMiddleware()],
            page: () => const DPRList_View(),
            arguments: const [],
            bindings: [DPRListBinding()],
            children: [
              GetPage(
                name: _Paths.Edit_DPR,
                middlewares: [ReInitValuesMiddleware()],
                page: () => const EditDprView(),
                arguments: const ['Id'],
                bindings: [EditDPRBinding()],
              ),
            ]),
        GetPage(
            name: _Paths.Expense,
            middlewares: [ReInitValuesMiddleware()],
            page: () => const ExpenseList(),
            bindings: [ExpenseBinding()],
            children: [
              GetPage(
                name: _Paths.EditExpense,
                middlewares: [ReInitValuesMiddleware()],
                page: () => const EditExpense(),
                arguments: const ['Id'],
                bindings: [EditExpenseBinding()],
              ),
              GetPage(
                name: _Paths.AddPaymentRequest,
                middlewares: [ReInitValuesMiddleware()],
                page: () => const AddPaymentRequest(),
                arguments: const ['Id'],
                bindings: [AddPaymentRequestBinding()],
              ),
            ]),
        GetPage(
          name: _Paths.Order,
          middlewares: [ReInitValuesMiddleware()],
          page: () => const OrderListView(),
          arguments: const [],
          bindings: [OrderListBinding()],
          children: [
            GetPage(
                name: _Paths.VIEW_ORDER,
                middlewares: [ReInitValuesMiddleware()],
                page: () => const OrderView(),
                arguments: const ['OrderId'],
                bindings: [OrderBinding()],
                children: [
                  GetPage(
                    middlewares: [ReInitValuesMiddleware()],
                    name: _Paths.ProjectInventory,
                    page: () => const InventoryOperation(),
                  ),
                  GetPage(
                    middlewares: [ReInitValuesMiddleware()],
                    name: _Paths.SUBPROJECTLIST,
                    page: () => const ListSubProject(),
                    arguments: const ['subProjectId'],
                  ),
                ]),
            GetPage(
              name: _Paths.EditOrder,
              middlewares: [ReInitValuesMiddleware()],
              page: () => const EditOrder(),
              bindings: [EditOrderBinding()],
            ),
          ],
        ),
        GetPage(
            name: _Paths.Complaint,
            middlewares: [ReInitValuesMiddleware()],
            page: () => const ComplaintListView(),
            bindings: [ComplaintListBinding()],
            children: [
              GetPage(
                name: _Paths.EditComplaint,
                middlewares: [ReInitValuesMiddleware()],
                page: () => const EditComplaintView(),
                arguments: const ['Id'],
                bindings: [EditComplaintBinding()],
              ),
            ]),
        GetPage(
            name: _Paths.Approvals,
            middlewares: [ReInitValuesMiddleware()],
            page: () => const ListOfApprovals(),
            children: [
              GetPage(
                name: _Paths.ApprovalDetail,
                middlewares: [ReInitValuesMiddleware()],
                page: () => const ApprovalDetail(),
              )
            ]),
        GetPage(
          name: _Paths.Inventory,
          middlewares: [ReInitValuesMiddleware()],
          page: () => const InventoryOperation(),
          bindings: [InventoryBinding()],
          children: [
            GetPage(
              name: _Paths.InventoryDetails,
              middlewares: [ReInitValuesMiddleware()],
              page: () => const InventoryDetails(),
            ),
            GetPage(
              name: _Paths.QCInward,
              page: () => const QCListing(),
            ),
          ],
        ),
        GetPage(
            name: _Paths.Leave,
            middlewares: [ReInitValuesMiddleware()],
            page: () => const ViewLeaveList(),
            bindings: const [],
            children: [
              GetPage(
                name: _Paths.Edit_Leave,
                middlewares: [ReInitValuesMiddleware()],
                page: () => const EditLeave(),
                arguments: const ['LeaveId'],
                bindings: [EditLeaveBinding()],
              ),
            ]),
        GetPage(
          name: _Paths.REPORTS,
          middlewares: [ReInitValuesMiddleware()],
          page: () => const Reports(),
        ),
        GetPage(
            name: _Paths.ManufacturingOrder,
            middlewares: [ReInitValuesMiddleware()],
            page: () => const ViewManufacturingOrderList(),
            children: [
              GetPage(
                name: _Paths.ManufacturingOrderView,
                middlewares: [ReInitValuesMiddleware()],
                page: () => const ManufacturingOrderView(),
              ),
            ]),
        GetPage(
            name: _Paths.Customer,
            middlewares: [ReInitValuesMiddleware()],
            page: () => const CustomerList(),
            children: [
              GetPage(
                name: _Paths.ViewEntity,
                middlewares: [ReInitValuesMiddleware()],
                page: () => const EntityView(),
              ),
            ]),
        GetPage(
          name: _Paths.TrackSerial,
          middlewares: [ReInitValuesMiddleware()],
          page: () => const SerialTrackView(),
        ),
        GetPage(
          name: _Paths.Settings,
          page: () => const Settings(),
        ),
        
        GetPage(
          name: _Paths.Calendar,
          page: () =>  const ProfileCalendar(),
        ),
        GetPage(
            name: _Paths.MaterialRequisition,
            page: () => const MaterialRequisitionListView(),
            children: [
              GetPage(
                name: _Paths.EditMaterialRequisition,
                page: () => const EditMaterialRequisition(),
              ),
              GetPage(
                name: _Paths.ViewMaterialRequisition,
                page: () => const ViewMaterialRequisition(),
              ),
            ]),
        GetPage(
          name: _Paths.DocumentLibraryMain,
          page: () => const DocumentLibraryMainPage(),
        ),
      ],
    ),
    GetPage(
      name: _Paths.SURVEY_FORM,
      middlewares: [ReInitValuesMiddleware()],
      page: () => const SurveyFormView(),
      arguments: const ['Id', 'CategoryId'],
      bindings: [SurveryFormBinding()],
    ),
    GetPage(
      name: _Paths.Related_Job,
      middlewares: [ReInitValuesMiddleware()],
      page: () => const RelatedJobView(),
      arguments: const ['Id'],
      bindings: [RelatedJobBinding()],
    ),
    GetPage(
      name: _Paths.EditCustomer,
      middlewares: [ReInitValuesMiddleware()],
      page: () => const EditCustomer(),
      bindings: const [],
    ),
  ];
}
