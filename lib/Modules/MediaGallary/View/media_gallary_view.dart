// ignore_for_file: use_build_context_synchronously

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:octabees/Modules/MediaGallary/Controller/media_gallary_controller.dart';
import 'package:octabees/Modules/Others/app_constants.dart';
import 'package:octabees/Modules/Others/common.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/extension.dart';
import 'package:octabees/Modules/Others/style.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../all_models.dart';

MediaGallaryController mediaGalleryController =
    Get.put(MediaGallaryController());

class ImagesBuilder extends StatelessWidget {
  const ImagesBuilder({super.key, this.padding = const EdgeInsets.all(0.0)});
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Visibility(
        visible: mediaGalleryController.showRight && KBasicInfoId.hasValue,
        child: Container(
          padding: padding,
          child: CollapsibleCard(
            addLabel: 'Upload',
            showAddButton: !kIsApprovalPending.value &&
                (kIsDisableFields.isFalse || hasRole('Administrator')) &&
                mediaGalleryController.addRight &&
                kShowAddMedia.isTrue &&
                KBasicInfoId.hasValue,
            onPressedIconButton: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddImagePopup()),
              );
              mediaGalleryController.isForCustomer.value = false;
              mediaGalleryController.documentTypeId.value = '';
              mediaGalleryController.itemDescription.value = '';
            },
            header: 'Media Gallery',
            textStyle: stCCNonExpandedHeaderTextStyle,
            onExpansionChanged: (val) {
              if (val) {
                mediaGalleryController.checkRights();
                mediaGalleryController.getPhotos();
              } else {
                mediaGalleryController.documentsList.clear();
              }
            },
            child: mediaGalleryController.showPhotosLoading.value
                ? const Center(child: CircularProgressIndicator.adaptive())
                : mediaGalleryController.documentsList.isNotEmpty
                    ? ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: mediaGalleryController.documentsList.length,
                        shrinkWrap: true,
                        itemBuilder: (BuildContext context, int index) {
                          var parent =
                              mediaGalleryController.documentsList[index];
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Theme(
                                data: Theme.of(context)
                                    .copyWith(dividerColor: Colors.transparent),
                                child: ExpansionTile(
                                  maintainState: true,
                                  childrenPadding: EdgeInsets.zero,
                                  leading: Text(
                                    '${parent.DocumentList?.length}',
                                    textAlign: TextAlign.end,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.blue),
                                  ),
                                  title: Text(
                                    parent.Name ?? '',
                                  ),
                                  children: [
                                    buildChildImages(parent, context),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      )
                    : Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text('No Records Found'.tr),
                      ),
          ),
        ),
      ),
    );
  }

  buildChildImages(DocumentViewModelList parent, BuildContext context) {
    ScrollController documentController = ScrollController();
    if ((parent.DocumentList ?? []).isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text('No Records Found'.tr),
      );
    } else {
      return SizedBox(
        height: (parent.DocumentList ?? []).isEmpty ? 50 : 180.0,
        child: (parent.DocumentList ?? []).isEmpty
            ? Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text('No Records Found'.tr),
              )
            : Scrollbar(
                controller: documentController,
                radius: const Radius.circular(10),
                interactive: true,
                thumbVisibility: true,
                child: ListView(
                  controller: documentController,
                  physics: const BouncingScrollPhysics(),
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  children: (parent.DocumentList ?? []).map(
                    (item) {
                      // int index = (parent.DocumentList ?? []).indexOf(item);
                      var imageUrl =
                          '$kMediaLocation${item.UniqueImageName ?? ""}${item.ImageType ?? ""}';
                      if (isVideo(item.ImageType)) {
                        imageUrl = '${KURL}images/PlayImage.png';
                      }
                      return GestureDetector(
                        onTap: () async {
                          var path = Uri.parse(
                              '$kMediaLocation${item.UniqueImageName ?? ""}${item.ImageType ?? ""}');
                          if (isImage(item.ImageType)) {
                            Get.to(() => ImageZoomPage(
                                  imageUrl: imageUrl,
                                ));
                          } else {
                            await launchUrl(path,
                                mode: LaunchMode.externalApplication);
                          }
                        },
                        child: Container(
                          alignment: Alignment.center,
                          width: 120,
                          padding: const EdgeInsets.all(5),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              AspectRatio(
                                aspectRatio: 16 / 9,
                                child: CachedNetworkImage(
                                  imageUrl: imageUrl,
                                  // getIconByExtension(item.DocumentType ?? ''),
                                  progressIndicatorBuilder:
                                      (context, url, downloadProgress) =>
                                          const Center(
                                    child: CupertinoActivityIndicator(),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      const Icon(Icons.error),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8),
                                child: Text(
                                  item.ImageName ?? '',
                                  softWrap: false,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Visibility(
                                    visible:
                                        mediaGalleryController.deleteRight &&
                                            kShowDeleteMedia.isTrue &&
                                            KBasicInfoId.hasValue,
                                    child: OutlinedButton(
                                      onPressed: () {
                                        mediaGalleryController
                                            .deleteImage(item.Id);
                                      },
                                      style: ButtonStyle(
                                        minimumSize: MaterialStateProperty.all(
                                            const Size(0, 30)),
                                        overlayColor: MaterialStateProperty.all(
                                            Colors.transparent),
                                        shape: MaterialStateProperty.all(
                                            RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(5.0),
                                        )),
                                        side: MaterialStateProperty.all(
                                          const BorderSide(
                                              color: Colors.blue, width: 0.5),
                                        ),
                                      ),
                                      child: const Icon(
                                        LineAwesome.trash_alt,
                                        size: 15,
                                        color: Colors.blue,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 3),
                                    child: OutlinedButton(
                                      onPressed: () {
                                        _showMyDialog(
                                            context, item.ImageDescription);
                                      },
                                      style: ButtonStyle(
                                        minimumSize: MaterialStateProperty.all(
                                            const Size(0, 30)),
                                        overlayColor: MaterialStateProperty.all(
                                            Colors.transparent),
                                        shape: MaterialStateProperty.all(
                                            RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(5.0),
                                        )),
                                        side: MaterialStateProperty.all(
                                          const BorderSide(
                                              color: Colors.blue, width: 0.5),
                                        ),
                                      ),
                                      child: Icon(
                                        item.ImageDescription.isEmpty
                                            ? LineAwesome.comment_alt_solid
                                            : LineAwesome.comment_dots_solid,
                                        size: 15,
                                        color: Colors.blue,
                                      ),
                                    ),
                                  ),
                                  // const SizedBox(width: 10),
                                  // OutlinedButton(
                                  //   child: const Icon(
                                  //     LineAwesome.download_solid,
                                  //     size: 15,
                                  //     color: Colors.blue,
                                  //   ),
                                  //   onPressed: () async {
                                  //     var path = Uri.parse(
                                  //         '$documentLocation${item.UniqueImageName ?? ""}${item.ImageType ?? ""}');
                                  //     await launchUrl(path,
                                  //         mode: LaunchMode.externalApplication);
                                  //   },
                                  //   style: ButtonStyle(
                                  //     minimumSize: MaterialStateProperty.all(
                                  //         const Size(0, 30)),
                                  //     overlayColor: MaterialStateProperty.all(
                                  //         Colors.transparent),
                                  //     shape: MaterialStateProperty.all(
                                  //         RoundedRectangleBorder(
                                  //       borderRadius:
                                  //           BorderRadius.circular(5.0),
                                  //     )),
                                  //     side: MaterialStateProperty.all(
                                  //       const BorderSide(
                                  //           color: Colors.blue, width: 0.5),
                                  //     ),
                                  //   ),
                                  // ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ).toList(),
                ),
              ),
      );
    }
  }

  buildTypeWise(DocumentListVM child, context) {
    var imageType = child.ImageType.toString();
    var url = '$kMediaLocation/${child.UniqueImageName}${child.ImageType}';
    var tag = child.UniqueImageName ?? '';
    if (!'.mp4,.avi,.mkv,.mov,.webm,.3gp'.contains(imageType.toLowerCase())) {
      return GestureDetector(
        onTap: () async {
          try {
            await launchUrl(Uri.parse(url),
                mode: LaunchMode.externalApplication);
          } catch (ex) {
            showToastMessage('Error While Opening');
          }
        },
        child: Card(
          shape: stCardShape,
          elevation: 5,
          color: Colors.white,
          margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
          child: CommonImageBuilder(url: url, tag: tag),
        ),
      );
    } else {
      return const Center(
        child: Icon(FontAwesome.house_medical_circle_check_solid),
      );
    }
  }
}

class ShowDocumentFullScreen extends StatefulWidget {
  const ShowDocumentFullScreen(
      {super.key, required this.url, required this.type, required this.tag});
  final String url;
  final String type;
  final String tag;
  @override
  State<ShowDocumentFullScreen> createState() => _ShowDocumentFullScreenState();
}

class _ShowDocumentFullScreenState extends State<ShowDocumentFullScreen> {
  final _transformationController = TransformationController();
  late TapDownDetails _doubleTapDetails;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: GestureDetector(
        onDoubleTapDown: _handleDoubleTapDown,
        onDoubleTap: _handleDoubleTap,
        child: Scaffold(
          floatingActionButton: FloatingActionButton(
            backgroundColor: Colors.transparent,
            clipBehavior: Clip.none,
            elevation: 0,
            hoverColor: Colors.transparent,
            hoverElevation: 0,
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Icon(
              Icons.cancel_outlined,
              size: 50,
              color: Colors.black,
            ),
          ),
          backgroundColor: Colors.blue.shade100,
          body: SizedBox(
            width: double.maxFinite,
            height: double.maxFinite,
            child: Hero(
              tag: widget.tag,
              child: Center(
                child: InteractiveViewer(
                  maxScale: 30,
                  transformationController: _transformationController,
                  clipBehavior: Clip.none,
                  child: Image.network(widget.url),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _handleDoubleTapDown(TapDownDetails details) {
    _doubleTapDetails = details;
  }

  void _handleDoubleTap() {
    if (_transformationController.value != Matrix4.identity()) {
      _transformationController.value = Matrix4.identity();
    } else {
      final position = _doubleTapDetails.localPosition;
      // For a 3x zoom
      _transformationController.value = Matrix4.identity()
        // ..translate(-position.dx * 2, -position.dy * 2)
        // ..scale(3.0);
        // Fox a 2x zoom
        // ..translate(-200.0, 0.0)
        ..translate(-position.dx, -position.dy)
        ..scale(2.0);
    }
  }
}

class AddImagePopup extends StatefulWidget {
  const AddImagePopup({super.key});

  @override
  State<AddImagePopup> createState() => _AddImagePopupState();
}

class _AddImagePopupState extends State<AddImagePopup> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: commonAppBar('Upload Media'),
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          physics: const BouncingScrollPhysics(),
          child: Card(
            margin: const EdgeInsets.all(10.0),
            shape: stCardShape,
            elevation: 10,
            child: Container(
              margin: const EdgeInsets.all(10.0),
              color: Colors.white,
              padding: const EdgeInsets.all(10.0),
              child: Column(
                children: [
                  CommonDropDown(
                    value: '',
                    label: 'Media Type',
                    dropDownElements: mediaGalleryController.mediaTypeList,
                    onChanged: (dynamic newValue) {
                      if (newValue != null) {
                        mediaGalleryController.documentTypeId.value =
                            newValue.ID;
                      }
                    },
                  ),
                  CommonTextField(
                    value: '',
                    label: 'Description',
                    maxLine: 3,
                    onChanged: (dynamic newValue) {
                      mediaGalleryController.itemDescription.value = newValue;
                    },
                  ),
                  // if (kOrderType.toLowerCase() != 'lead')
                  //   FormBuilderSwitch(
                  //     name: 'For Customer',
                  //     title: const Text(
                  //       'For Customer',
                  //       style: TextStyle(color: Colors.blue),
                  //     ),
                  //   ),

                  const SizedBox(
                    height: 10,
                  ),
                  _ButtonForUpload(
                    iconData: Icons.camera_alt,
                    textString: 'Take a Picture',
                    onPressed: () async {
                      RxInt showUploaded = 0.obs;
                      RxInt showTotal = 1.obs;
                      showpercent(showUploaded, showTotal);
                      bool returnToBackScreen = await mediaGalleryController
                          .openCameraAndUpload(
                              onSendProgress: (int uploaded, int total) {
                        showUploaded.value = uploaded;
                        showTotal.value = total;
                        showUploaded.refresh();
                      });
                      Navigator.pop(context);
                      if (returnToBackScreen) {
                        Navigator.pop(context);
                      }
                    },
                  ),
                  _ButtonForUpload(
                    iconData: Icons.file_upload_sharp,
                    textString: 'Upload Photos From Gallery',
                    onPressed: () async {
                      RxInt showUploaded = 0.obs;
                      RxInt showTotal = 1.obs;
                      showpercent(showUploaded, showTotal);
                      bool returnToBackScreen = await mediaGalleryController
                          .uploadFromGallery(
                              onSendProgress: (int uploaded, int total) {
                        showUploaded.value = uploaded;
                        showTotal.value = total;
                        showUploaded.refresh();
                      });
                      Navigator.pop(context);
                      if (returnToBackScreen) {
                        Navigator.pop(context);
                      }
                    },
                  ),
                  _ButtonForUpload(
                    iconData: Icons.file_open,
                    textString: 'Upload From Files',
                    onPressed: () async {
                      RxInt showUploaded = 0.obs;
                      RxInt showTotal = 1.obs;
                      showpercent(showUploaded, showTotal);
                      bool returnToBackScreen = await mediaGalleryController
                          .uploadfile(
                              onSendProgress: (int uploaded, int total) {
                        showUploaded.value = uploaded;
                        showTotal.value = total;
                        showUploaded.refresh();
                      });
                      Navigator.pop(context);
                      if (returnToBackScreen) {
                        Navigator.pop(context);
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ButtonForUpload extends StatelessWidget {
  final Function()? onPressed;
  final String textString;
  final IconData? iconData;
  const _ButtonForUpload(
      {this.onPressed, required this.textString, this.iconData});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: const EdgeInsets.all(5),
      child: ElevatedButton(
        onPressed: onPressed,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: IconWithText(
            textString,
            padding: const EdgeInsets.all(0.0),
            iconSize: 20,
            icon: iconData,
            iconColor: Colors.white,
            style: const TextStyle(color: Colors.white, fontSize: 15),
          ),
        ),
      ),
    );
  }
}

Future<void> _showMyDialog(BuildContext context, String? description) async {
  return showDialog<void>(
    context: context,
    barrierDismissible: true, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Description'),
        content: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          dragStartBehavior: DragStartBehavior.start,
          physics: const BouncingScrollPhysics(),
          child: Text(
            description.isEmpty ? 'Not Available' : (description ?? ''),
            style: description.isEmpty
                ? const TextStyle(color: Colors.grey)
                : null,
          ),
        ),
        actions: <Widget>[
          TextButton(
            child: const Text('OK'),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}
