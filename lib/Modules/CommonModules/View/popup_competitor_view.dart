import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:octabees/Modules/Others/style.dart';

import '../Controller/popup_competitor_controller.dart';

late CompetitorController _controller;

class CompetitorPopUp extends StatefulWidget {
  const CompetitorPopUp({super.key});

  @override
  State<CompetitorPopUp> createState() => _CompetitorPopUpState();
}

class _CompetitorPopUpState extends State<CompetitorPopUp> {
  @override
  void initState() {
    _controller = Get.put(CompetitorController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar(
          'Competitor Menu',

          // bottom: PreferredSize(
          //     child: Obx(() {
          //       return Container(
          //         decoration: BoxDecoration(
          //           border: Border(
          //             bottom: BorderSide(
          //               color: Colors.grey[100]!,
          //               width: 1.0,
          //             ),
          //           ),
          //         ),
          //         padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          //         height: kToolbarHeight,
          //         child: TextFormField(
          //           controller: _controller.quickSearch.value,
          //           textAlignVertical: TextAlignVertical.bottom,
          //           maxLines: 1,
          //           style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          //           onFieldSubmitted: (textValue) {
          //             _controller.quickSearch.value.text = textValue;

          //             _controller.getCompetitorNames(
          //                 _controller.quickSearch.value.text.toString());
          //           },
          //           onChanged: (textValue) {
          //             // Future.delayed(const Duration(seconds: 1), () {
          //             if (textValue.length > 2) {
          //               // _controller.quickSearch.value.text = textValue;
          //               _controller.getCompetitorNames(
          //                   _controller.quickSearch.value.text.toString());
          //             } else if (_controller.quickSearch.value.text.isEmpty) {
          //               _controller.quickSearch.value.text = '';
          //               _controller.competitorNameList.clear();
          //               _controller.competitorNameList.refresh();
          //             }
          //             // });
          //           },
          //           decoration: InputDecoration(
          //             fillColor: Colors.grey[100],
          //             filled: true,
          //             hintText: 'Search Competitor',
          //             prefixIcon: Icon(
          //               FontAwesome.magnifying_glass,
          //               color: Colors.grey[500],
          //             ),
          //             suffixIcon: (_controller.quickSearch.value.text == '')
          //                 ? null
          //                 : GestureDetector(
          //                     onTap: () {
          //                       _controller.quickSearch.value.text = '';

          //                       // _RefreshCompetitor();
          //                       _controller.getCompetitorNames(_controller
          //                           .quickSearch.value.text
          //                           .toString());
          //                     },
          //                     child: Icon(
          //                       FontAwesome.xmark,
          //                       color: Colors.grey[500],
          //                     ),
          //                   ),
          //             focusedBorder: UnderlineInputBorder(
          //                 borderRadius:
          //                     const BorderRadius.all(Radius.circular(5.0)),
          //                 borderSide: BorderSide(color: Colors.grey[200]!)),
          //             enabledBorder: UnderlineInputBorder(
          //               borderRadius:
          //                   const BorderRadius.all(Radius.circular(5.0)),
          //               borderSide: BorderSide(color: Colors.grey[200]!),
          //             ),
          //           ),
          //         ),
          //       );
          //     }),
          //       preferredSize: const Size.fromHeight(kToolbarHeight)),
        ),
        body: Obx(() {
          if (_controller.competitorNameList.isEmpty) {
            return Center(child: Text('No Records Found'.tr));
          } else {
            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              physics: const BouncingScrollPhysics(),
              child: ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _controller.competitorNameList.length,
                shrinkWrap: true,
                itemBuilder: (BuildContext context, int index) {
                  var item = _controller.competitorNameList[index];
                  return GestureDetector(
                    onTap: () {
                      Get.back(result: item);
                    },
                    child: Card(
                      shape: stCardShape,
                      child: ListTile(
                        title: Text(item.CompetitorName ?? ''),
                      ),
                    ),
                  );
                },
              ),
            );
          }
        }),
      ),
    );
  }
}
