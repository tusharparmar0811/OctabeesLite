import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octabees/Modules/Others/style.dart';

import '../../../all_models.dart';
import '../../Others/common.dart';
import '../../Others/common_widgets.dart';

RxList<CompetitorDataListModel> competitorList =
    <CompetitorDataListModel>[].obs;

class CompetitorTab extends StatelessWidget {
  const CompetitorTab({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: Set Rights Here
    bool viewRigths =
        checkRightWithVisibility('Lead', 'LEAD_Competitor', 'VIEW');
    return Obx(
      () => CollapsibleCard(
        textStyle: stCCNonExpandedHeaderTextStyle,
        visible: viewRigths,
        header: 'Competitors'.tr,
        onExpansionChanged: (expanded) {
          if (expanded) {}
        },
        child: competitorList.isNotEmpty
            ? ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                separatorBuilder: (BuildContext context, int index) =>
                    const Divider(),
                itemCount: competitorList.length,
                shrinkWrap: true,
                itemBuilder: (BuildContext context, int index) {
                  return competitorDataListing(
                      competitorList[index], null, null);
                },
              )
            : Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.all(8.0),
                child: Text('No Records Found'.tr),
              ),
      ),
    );
  }
}

Widget competitorDataListing(
    CompetitorDataListModel competitorItem, Function? edit, Function? delete) {
  bool showWon =
      competitorItem.IsOrderAssigned.toString().toLowerCase() == 'true'
          ? true
          : false;

  return ListTile(
    title: RichText(
      text: TextSpan(
        style: const TextStyle(color: Colors.black),
        children: [
          TextSpan(text: competitorItem.CompetitorName ?? ''),
          if (showWon)
            const TextSpan(
              text: '\nWon',
              style: TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
        ],
      ),
    ),
    subtitle: Text(competitorItem.Remarks ?? ''),
    trailing: Padding(
      padding: const EdgeInsets.all(2.0),
      child: Text(
        "${competitorItem.Amount ?? ''}",
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: showWon ? Colors.green : Colors.red,
        ),
      ),
    ),
  );
}
