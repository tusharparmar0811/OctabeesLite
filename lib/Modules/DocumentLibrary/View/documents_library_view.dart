import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Others/app_constants.dart';
import '../../Others/common.dart';
import '../../Others/common_widgets.dart';
import '../../Others/style.dart';
import '../Controller/documents_library_controller.dart';

late DocumentLibraryMainController _controller;

class DocumentLibraryMainPage extends StatefulWidget {
  const DocumentLibraryMainPage({super.key});

  @override
  State<DocumentLibraryMainPage> createState() =>
      _DocumentLibraryMainPageState();
}

class _DocumentLibraryMainPageState extends State<DocumentLibraryMainPage> {
  goBackward() {
    KIsLoading.value = true;
    if (_controller.parentIdList.isEmpty) {
      _controller.getFolderList();
      KIsLoading.value = false;
      // return true;
    } else if (_controller.parentIdList.length == 1) {
      _controller.parentIdList.removeLast();
      _controller.getDocumentList();
    } else {
      _controller.parentIdList.removeLast();
      _controller.getFileListById(null);
    }
    KIsLoading.value = false;
    return false;
  }

  @override
  void initState() {
    _controller = Get.put(DocumentLibraryMainController());
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _controller.getFolderList();
    return const DocumentLibraryBuilder();
  }
}

class DocumentLibraryBuilder extends StatelessWidget {
  const DocumentLibraryBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: _controller.getFAB(),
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
                      Get.back();
                    },
                  icon: Icon(
                    Icons.arrow_back,
                    color:
                        _controller.parentIdList.isEmpty ? Colors.black : null,
                  )),
              title: const Text(
                'Document Libraries',
                style: TextStyle(
                    fontSize: 18.0, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Obx(() {
          if (_controller.isDocumentLoadig.isTrue) {
            return const Center(child: CircularProgressIndicator.adaptive());
          } 
          else {
            return _controller.folderList.isEmpty
                ? const Center(
                    child: Text('No Records Found'),
                  )
                : SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        if (_controller.search.ParentId.hasValue)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              InkWell(
                                onTap: (){
                                  _controller.backButton();
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Container(
                                     decoration: BoxDecoration(
                                        border: Border.all(color: const Color.fromARGB(200, 168, 165, 165), width: 3),
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                     child: const Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Icon(Icons.keyboard_double_arrow_left_rounded, size: 18, color: Colors.black),
                                              SizedBox(width: 4),
                                              Text('BACK', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color.fromARGB(198, 56, 55, 55))),
                                            ],
                                          ),
                                  ),
                                ),
                              ), 
                              // InkWell(
                              //   onTap: (){
                              //     _controller.downloadFiles();
                              //   },
                              //   child: Padding(
                              //     padding: const EdgeInsets.all(8.0),
                              //     child: Container(
                              //        decoration: BoxDecoration(
                              //           border: Border.all(color: const Color.fromARGB(255, 73, 71, 71), width: 3),
                              //           borderRadius: BorderRadius.circular(5),
                              //         ),
                              //        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              //        child: const Row(
                              //             mainAxisAlignment: MainAxisAlignment.center,
                              //               children: [
                              //                 Icon(Icons.download, size: 18, color: Colors.black),
                              //                 SizedBox(width: 4),
                              //                 Text('DOWNLOAD', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color:   Colors.black)),
                              //               ],
                              //             ),
                              //     ),
                              //   ),
                              // )
                            ],
                          ),
                          ListView(
                            physics: const BouncingScrollPhysics(),
                            shrinkWrap: true,
                            children: _controller.folderList
                                .map(
                                  (element) => GestureDetector(
                                    onTap: () async {
                                      if (element.Type?.toLowerCase() ==
                                          'folder') {
                                        if (!_controller.parentIdList
                                            .contains(element)) {
                                          _controller.search.Type = '';
                                          _controller.search.ParentId =
                                              element.Id;
                                          _controller.parentFolderId = element.Id.value;
                                          _controller.parentFolderIdList.add(element.Id.value);
                                          await _controller.getFolderList();
                                        }
                                      } else {
                                        try {
                                          var path =
                                              '$kDocumentLocation/${element.UniqueDocumentName}${element.Type}';
                                          launchUrl(Uri.parse(path),
                                              mode: LaunchMode
                                                  .externalApplication);
                                        } catch (ex) {
                                          showToastMessage(
                                              'Unable To Open File');
                                        }
                                      }
                                    },
                                    child: Card(
                                      shape: stCardShape,
                                      elevation: 10,
                                      child: ListTile(
                                        // trailing: Visibility(
                                        //   visible:
                                        //       IsNullOrEmpty(element.ParentId) &&
                                        //           element.Type?.toLowerCase() ==
                                        //               'folder',
                                        //   child: Container(
                                        //       height: 20,
                                        //       width: 20,
                                        //       decoration: const BoxDecoration(
                                        //           // border: Border.all(
                                        //           //   color: Colors.red.shade500,
                                        //           // ),
                                        //           color: Colors.grey,
                                        //           borderRadius:
                                        //               BorderRadius.all(
                                        //                   Radius.circular(20))),
                                        //       child: Center(
                                        //         child: Text(
                                        //           element.FileInsideFolder
                                        //               .toString(),
                                        //           style: const TextStyle(
                                        //               color: Colors.white),
                                        //         ),
                                        //       )),
                                        // ),
                                        leading: CachedNetworkImage(
                                          height: 40,
                                          width: 40,
                                          imageUrl: getIconByExtension(
                                              element.Type ?? ''),
                                          progressIndicatorBuilder: (context,
                                                  url, downloadProgress) =>
                                              Center(
                                                  child:
                                                      LinearProgressIndicator(
                                            color: Colors.grey.shade100,
                                            backgroundColor: Colors.transparent,
                                            minHeight: 50,
                                          )),
                                          errorWidget: (context, url, error) =>
                                              const Icon(Icons.error),
                                        ),
                                        title: Text(element.Name ?? ''),
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                      ],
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
