// ignore_for_file: file_names

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Others/app_constants.dart';
import '../../Others/common.dart';
import '../Controller/documents_controller.dart';

late DocumentLibraryController documentTabController;

class DocumentLibrary extends StatefulWidget {
  const DocumentLibrary({
    super.key,
    this.padding = EdgeInsets.zero,
    this.callback,
  });

  final EdgeInsetsGeometry padding;

  final Function? callback;

  @override
  State<DocumentLibrary> createState() => _DocumentLibraryState();
}

class _DocumentLibraryState extends State<DocumentLibrary> {
  @override
  void initState() {
    // bool isControllerInitialize = Get.isRegistered<DocumentLibraryController>();
    // if (!isControllerInitialize) {
    documentTabController = Get.put(DocumentLibraryController());
    // }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Visibility(
        visible: !IsNullOrEmpty(KBasicInfoId.value) &&
            documentTabController.showRight.value,
        child: Container(
          padding: widget.padding,
          child: GestureDetector(
            onTap: () async {
              documentTabController.folderPath.value = '/';
              documentTabController.parentIdList.clear();
              await documentTabController.refreshList();
              await Get.to(() => const ShowFolderList());
              if (documentTabController.isDocumentUploaded &&
                  widget.callback != null) {
                widget.callback!();
              }
            },
            child: const CommonTab(label: 'Documents'),
          ),
        ),
      ),
    );
  }
}

class ShowFolderList extends StatefulWidget {
  const ShowFolderList({super.key});

  @override
  State<ShowFolderList> createState() => _ShowFolderListState();
}

class _ShowFolderListState extends State<ShowFolderList> {
  goBackward() {
    KIsLoading.value = true;
    if (documentTabController.parentIdList.isEmpty) {
      KIsLoading.value = false;
      return true;
    } else if (documentTabController.parentIdList.length == 1) {
      documentTabController.parentIdList.removeLast();
      documentTabController.getDocumentList();
    } else {
      documentTabController.parentIdList.removeLast();
      documentTabController.getFileListById();
    }
    KIsLoading.value = false;
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      bottom: false,
      child: Obx(() {
        if (documentTabController.parentIdList.isNotEmpty) {
          documentTabController.folderPath.value =
              documentTabController.parentIdList.isEmpty
                  ? '/'
                  : documentTabController.parentIdList
                      .map((e) => ' / ${e.DocumentName}')
                      .toList()
                      .join();
        } else {
          documentTabController.folderPath.value = '/';
        }
        if (GetPlatform.isIOS) {
          return GestureDetector(
            onHorizontalDragUpdate: (details) {
              int sensitivity = 50; // Integers().iosSwipeSensitivity;
              if (details.delta.dx > sensitivity) {
                //SWIPE FROM RIGHT DETECTION
                goBackward();
              }
            },
            child: const DocumentBuilder(),
          );
        } else {
          return WillPopScope(
            onWillPop: () async {
              return goBackward();
            },
            child: const DocumentBuilder(),
          );
        }
      }),
    );
  }
}

class DocumentBuilder extends StatelessWidget {
  const DocumentBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: documentTabController.getFAB(),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(double.maxFinite),
        child: Container(
          padding: EdgeInsets.only(top: GetPlatform.isIOS ? 60 : 20),
          color: Colors.white,
          child: Obx(
            () => ListTile(
              contentPadding: stPaddingZero,
              leading: IconButton(
                  onPressed: () {
                    if (documentTabController.parentIdList.isEmpty) {
                      Get.back();
                    } else if (documentTabController.parentIdList.length == 1) {
                      documentTabController.parentIdList.removeLast();
                      documentTabController.getDocumentList();
                    } else {
                      documentTabController.parentIdList.removeLast();
                      documentTabController.getFileListById();
                    }
                  },
                  icon: Icon(
                    Icons.arrow_back,
                    color: documentTabController.parentIdList.isEmpty
                        ? Colors.black
                        : null,
                  )),
              title: Text(
                documentTabController.folderPath.value,
                style: const TextStyle(
                    fontSize: 18.0, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Obx(() {
          if (documentTabController.isDocumentLoadig.isTrue) {
            return const Center(child: CircularProgressIndicator.adaptive());
          } else {
            return documentTabController.folderList.isEmpty
                ? const Center(
                    child: Text('No Records Found'),
                  )
                : SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    physics: const BouncingScrollPhysics(),
                    child: ListView(
                      physics: const BouncingScrollPhysics(),
                      shrinkWrap: true,
                      children: documentTabController.folderList
                          .map(
                            (element) => GestureDetector(
                              onTap: () async {
                                if (element.DocumentType?.toLowerCase() ==
                                    'folder') {
                                  if (!documentTabController.parentIdList
                                      .contains(element)) {
                                    documentTabController.parentIdList
                                        .add(element);
                                    // documentController.folderPath.value +=
                                    //     ' ${element.DocumentName} /';
                                    await documentTabController
                                        .getFileListById();
                                  }
                                } else {
                                  try {
                                    var path =
                                        '$kDocumentLocation/${element.UniqueDocumentName}${element.DocumentType}';
                                    launchUrl(Uri.parse(path),
                                        mode: LaunchMode.externalApplication);
                                  } catch (ex) {
                                    showToastMessage('Unable To Open File');
                                  }
                                }
                              },
                              child: Card(
                                shape: stCardShape,
                                elevation: 10,
                                child: ListTile(
                                  trailing: Visibility(
                                    visible: IsNullOrEmpty(element.ParentId) &&
                                        element.DocumentType?.toLowerCase() ==
                                            'folder',
                                    child: Container(
                                        height: 20,
                                        width: 20,
                                        decoration: const BoxDecoration(
                                            // border: Border.all(
                                            //   color: Colors.red.shade500,
                                            // ),
                                            color: Colors.grey,
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(20))),
                                        child: Center(
                                          child: Text(
                                            element.FileInsideFolder.toString(),
                                            style: const TextStyle(
                                                color: Colors.white),
                                          ),
                                        )),
                                  ),
                                  leading: CachedNetworkImage(
                                    height: 40,
                                    width: 40,
                                    imageUrl: getIconByExtension(
                                        element.DocumentType ?? ''),
                                    progressIndicatorBuilder:
                                        (context, url, downloadProgress) =>
                                            Center(
                                                child: LinearProgressIndicator(
                                      color: Colors.grey.shade100,
                                      backgroundColor: Colors.transparent,
                                      minHeight: 50,
                                    )),
                                    errorWidget: (context, url, error) =>
                                        const Icon(Icons.error),
                                  ),
                                  title: Text(element.DocumentName ?? ''),
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  );
          }
        }),
      ),
      bottomNavigationBar: !kShowAddDocument.value
          ? Padding(
              padding: GetPlatform.isIOS ? stPaddingBottom20 : stPaddingZero,
              child: const Text(
                'This section is only used in View mode.',
                style: TextStyle(color: Colors.blueGrey),
                textAlign: TextAlign.center,
              ),
            )
          : const SizedBox.shrink(),
    );
  }
}
