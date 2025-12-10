// ignore_for_file: non_constant_identifier_names, prefer_typing_uninitialized_variables

import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/DashboardBiReports/reports_controller.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:octabees/Services/storage_service.dart' as _str;
import 'package:octabees/all_models.dart';

import '../Others/app_constants.dart' as _const;

// final CookieManager _cookieManager = CookieManager.instance();
var ReportDashboardList;
late ReportsController _controller;
late ScrollController scrollController;
var lazyLoadOn = false;
var searchController = TextEditingController().obs;

class Reports extends StatefulWidget {
  const Reports({super.key});

  @override
  State<Reports> createState() => _ReportsState();
}

class _ReportsState extends State<Reports> {
  @override
  void initState() {
    _controller = Get.put(ReportsController());
    super.initState();
  }

  @override
  void dispose() {
    searchController.value.text = '';

    Get.delete<ReportsController>();
    super.dispose();
  }

  goToSearchPage() async {
    var item = GroupList();
    item.GroupName = 'Search';
    _controller.clearListParam();
    await Get.to(() => SelectedReportList(
          Selected: item,
          autofocusSearch: true,
        ));
    searchController.value.text = '';
    _controller.searchReport = null;
    _controller.selectedItem = GroupList();
    searchController.refresh();
    _const.KIsLoading.value = false;
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      bottom: false,
      child: Scaffold(
        appBar: commonAppBar('Reports'),
        body: Obx(
          () {
            return Container(
              padding: const EdgeInsets.all(10),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    Card(
                      shape: stCardShapeMini,
                      elevation: 5,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: CommonTextField(
                          controller: searchController.value,
                          hintText: 'Search',
                          icons: const Icon(Icons.search),
                          onTap: () async {
                            await goToSearchPage();
                          },
                          onFieldSubmitted: (asd) async {
                            await goToSearchPage();
                          },
                          onIconTap: () async {
                            await goToSearchPage();
                          },
                        ),
                      ),
                    ),
                    ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: _controller.reportGroupList.length,
                      itemBuilder: (BuildContext context, int index) {
                        var item = _controller.reportGroupList[index];

                        return GestureDetector(
                          onTap: () async {
                            searchController.value.text = '';
                            _controller.selectedItem = item;
                            await _controller.clearListParam();
                            await _controller.getReportList();
                            await Get.to(
                                () => SelectedReportList(Selected: item));
                            await _controller.clearListParam();
                            searchController.value.text = '';
                            _controller.searchReport = null;
                            _controller.selectedItem = GroupList();
                            searchController.refresh();
                            _const.KIsLoading.value = false;
                          },
                          child: Card(
                            shape: stCardShapeMini,
                            elevation: 5,
                            child: Padding(
                              padding: const EdgeInsets.all(15.0),
                              child: Text(item.GroupName ?? '',
                                  style: const TextStyle(fontSize: 15)),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class SelectedReportList extends StatefulWidget {
  const SelectedReportList(
      {super.key, required this.Selected, this.autofocusSearch = false});
  final GroupList Selected;
  final bool autofocusSearch;
  @override
  State<SelectedReportList> createState() => _SelectedReportListState();
}

class _SelectedReportListState extends State<SelectedReportList> {
  late InAppWebViewController webView;
  final size = Get.size;
  RxBool showReports = false.obs;
  int? ReportId;
  Future<void> _scrollListener() async {
    if (scrollController.position.extentAfter < 30) {
      if (!lazyLoadOn) {
        lazyLoadOn = true;
        // await Future.delayed(Duration(seconds: 5));
        await _controller.onLazyLoad();
        lazyLoadOn = false;
      }
    }
  }

  @override
  void initState() {
    scrollController = ScrollController()..addListener(_scrollListener);
    if (GetPlatform.isAndroid) {
      InAppWebViewController.setWebContentsDebuggingEnabled(true);
    }
    super.initState();
  }

  @override
  void dispose() {
    scrollController.removeListener(_scrollListener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        _const.KIsLoading.value = false;
        if (showReports.isFalse) {
          ReportId = null;
          Get.back();
          return true;
        } else {
          showReports.value = false;
          ReportId = null;
          return false;
        }
      },
      child: Scaffold(
        appBar: commonAppBar(widget.Selected.GroupName ?? ''),
        body: LoadingModel(
          bottom: false,
          child: Stack(
            children: [
              InAppWebView(
                initialFile: 'assets/webViewPlus/report.html',
                initialSettings: InAppWebViewSettings(
                  useShouldOverrideUrlLoading:
                      GetPlatform.isAndroid ? true : false,
                  allowsBackForwardNavigationGestures: false,
                  cacheMode: CacheMode.LOAD_NO_CACHE,
                ),
                onWebViewCreated: (InAppWebViewController controller) {
                  webView = controller;
                  controller.addJavaScriptHandler(
                      handlerName: 'CancelLoadingHandler',
                      callback: (args) {
                        _const.KIsLoading.value = false;
                        _const.KIsLoading.refresh();
                      });
                },
                onJsAlert: (InAppWebViewController controller,
                    JsAlertRequest request) async {
                  log(request.message.toString());
                  return null;
                },
                onAjaxProgress: (controller, ajaxRequest) async {
                  print('AJAX Progress: $ajaxRequest');
                  return Future.value(AjaxRequestAction.PROCEED);

                  // Add your own logic here based on the progress
                },
                onLoadStart:
                    (InAppWebViewController controller, WebUri? url) async {},
                onReceivedError: (InAppWebViewController controller,
                    WebResourceRequest request, WebResourceError error) {
                  log(error.toString());
                },
                onLoadStop:
                    (InAppWebViewController controller, WebUri? url) async {
                  // controller.addUserScript(userScript: userScript);
                  await setVariables(url);
                },
                onReceivedHttpError: (InAppWebViewController controller,
                    WebResourceRequest request, WebResourceResponse response) {
                  log(response.toString());
                },
                onConsoleMessage: (InAppWebViewController controller,
                    ConsoleMessage message) async {
                  log(message.toString());
                },
              ),
              Obx(
                () {
                  return Visibility(
                    visible: !showReports.value,
                    child: Container(
                      color: const Color(0xFFE8EAF6),
                      padding: const EdgeInsets.all(5),
                      child: Column(
                        children: [
                          // if (widget.autofocusSearch)
                          Card(
                            shape: stCardShapeMini,
                            elevation: 5,
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: CommonTextField(
                                controller: searchController.value,
                                onChanged: (String? value) {
                                  _controller.searchReport = value;
                                },
                                hintText: 'Search',
                                autoFocus: widget.autofocusSearch,
                                icons: const Icon(Icons.search),
                                onIconTap: () async {
                                  await _controller.clearListParam();
                                  await _controller.getReportList();
                                },
                              ),
                            ),
                          ),
                          if (_controller.reportList.isEmpty)
                            const Expanded(
                              child: Center(child: Text('No Records Found')),
                            )
                          else
                            Expanded(
                              child: ListView.builder(
                                physics: const AlwaysScrollableScrollPhysics(),
                                shrinkWrap: true,
                                controller: scrollController,
                                itemCount: _controller.reportList.length,
                                itemBuilder: (BuildContext context, int index) {
                                  var item = _controller.reportList[index];
                                  return Card(
                                    shape: stCardShape,
                                    elevation: 5,
                                    child: ListTile(
                                      onTap: () async {
                                        _const.KIsLoading.value = true;
                                        Future.delayed(
                                            const Duration(seconds: 1), () {
                                          showReports.value = true;
                                        });

                                        ReportId = item.DataReportId;

                                        await webView.callAsyncJavaScript(
                                            functionBody: 'generateReport(' +
                                                ReportId.toString() +
                                                ')');
                                        showReports.refresh();
                                        _controller.update();
                                      },
                                      minLeadingWidth: 0.0,
                                      minVerticalPadding: 0.0,
                                      contentPadding: stPaddingZero,
                                      leading: SizedBox(
                                        height: double.maxFinite,
                                        child: IconButton(
                                          icon: Icon(
                                            (item.IsFavourite ?? false)
                                                ? LineAwesome.star_solid
                                                : LineAwesome.star,
                                            color: Colors.amber,
                                          ),
                                          onPressed: () async {
                                            _const.KIsLoading.value = true;

                                            if (item.IsFavourite == true) {
                                              showAlertDialog('Confirmation !',
                                                  'Are you sure want to Remove From Favourite?',
                                                  confirmText: 'Yes',
                                                  cancelText: 'No',
                                                  cancelColor: Colors.red,
                                                  onConfirm: () async {
                                                Get.back();
                                                await _controller
                                                    .removeFavourites(
                                                        item.DataReportId);

                                                await _controller.refreshList();
                                              });
                                              await _controller
                                                  .removeFavourites(
                                                      item.DataReportId);
                                            } else {
                                              await _controller.addFavourites(
                                                  item.DataReportId);
                                              await _controller.refreshList();
                                            }
                                            _controller.reportList.refresh();
                                            _const.KIsLoading.value = false;
                                          },
                                        ),
                                      ),
                                      title: Container(
                                        padding:
                                            !IsNullOrEmpty(item.Description)
                                                ? const EdgeInsets.fromLTRB(
                                                    0, 8, 8, 0)
                                                : null,
                                        child: Text(item.ReportName ?? '',
                                            style: const TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold)),
                                      ),
                                      subtitle: !IsNullOrEmpty(item.Description)
                                          ? Padding(
                                              padding: const EdgeInsets.only(
                                                  right: 8, bottom: 8, top: 5),
                                              child: Text(
                                                item.Description ?? '',
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            )
                                          : null,
                                    ),
                                  );
                                },
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  setVariables(url) async {
    var values = await GetCookiesToSetInJs(url, ReportId);
    await webView.callAsyncJavaScript(
        functionBody: 'SetCookie(' + jsonEncode(values) + ');');

    // sessionTimer.cancel();
    // // duration reset's to a specific time
    // sessionTimer = Timer(const Duration(seconds: 3), () {
    //   _const.KIsLoading.value = false;
    //   _const.KIsLoading.refresh();
    //   sessionTimer.cancel();
    // });
  }
}

Future<Object> GetCookiesToSetInJs(url, int? ReportId) async {
  var localStorage = _str.Storage();
  // from this function all the data from dart to html is happening
  var JsonDataToPass = {};
  String TenantId = await localStorage.getItem('TenantId');
  String TenantCode = await localStorage.getItem('TenantCode');
  String Token = await localStorage.getItem('token');
  String UserRole = await localStorage.getItem('userRole');
  String BranchId = await localStorage.getItem('BranchId');
  String UserId = await localStorage.getItem('userId');
  String URL = await localStorage.getItem('TenantAPIURL');
  String UserProductLines = await localStorage.getItem('UserProductLines');
  String TimezoneId = await localStorage.getItem('TimezoneId');
  String TenantBIURL = await localStorage.getItem('TenantBIURL');
  String CurrencyFormat = await localStorage.getItem('CurrencyFormat');

  // await _cookieManager.setCookie(url: url, name: 'TenantId', value: TenantId);
  // await _cookieManager.setCookie(
  //     url: url, name: 'TenantCode', value: TenantCode);
  // await _cookieManager.setCookie(url: url, name: 'token', value: Token);
  // await _cookieManager.setCookie(url: url, name: 'userRole', value: UserRole);
  // await _cookieManager.setCookie(url: url, name: 'BranchId', value: BranchId);
  // await _cookieManager.setCookie(url: url, name: 'userId', value: UserId);
  // await _cookieManager.setCookie(
  //     url: url, name: 'UserProductLines', value: UserProductLines);
  // await _cookieManager.setCookie(
  //     url: url, name: 'TimezoneId', value: TimezoneId);
  // await _cookieManager.setCookie(
  //     url: url, name: 'CurrencyFormat', value: CurrencyFormat);

  JsonDataToPass = {
    'TenantId': TenantId,
    'TenantCode': TenantCode,
    'URL': URL,
    'UserRole': UserRole,
    'BranchId': BranchId,
    'UserId': UserId,
    'token': Token,
    'UserProductLines': UserProductLines,
    'TenantBIURL': TenantBIURL,
    'TimezoneId': TimezoneId,
    'CurrencyFormat': CurrencyFormat,
    'ReportId': ReportId ?? '0',
    'basicInfoId': _const.KBasicInfoId.value,
    'ProjectCOId': null,
  };

  return JsonDataToPass;
}
