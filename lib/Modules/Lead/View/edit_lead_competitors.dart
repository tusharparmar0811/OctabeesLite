// import 'dart:developer';
// import 'package:flutter/material.dart';
// import 'package:octabees/Model/Lead/LeadModel.dart';
// import 'package:octabees/Services/LeadService.dart';
//
// import '../../../Services/LeadService.dart';
// import 'AddCompetitorPage.dart';
//
// List<CompetitorDataListModel>? _competitorData;
//
// class EditLeadCompetitors extends StatefulWidget {
//   EditLeadCompetitors({Key? key, required this.LeadId}) : super(key: key);
//   final String LeadId;
//
//   @override
//   State<EditLeadCompetitors> createState() => _EditLeadCompetitorsState();
// }
//
// class _EditLeadCompetitorsState extends State<EditLeadCompetitors> {
//   Future<List<CompetitorDataListModel>?>? EditCompetitorListing;
//
//   void initState() {
//     if (widget.LeadId != '') {
//       EditCompetitorListing = GetLeadCompetitorsList(widget.LeadId);
//     }
//     setState(() {});
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: SingleChildScrollView(
//           child: Column(
//             children: [
//               FutureBuilder(
//                 future: EditCompetitorListing,
//                 builder: (context,
//                     AsyncSnapshot<List<CompetitorDataListModel>?> snapshot) {
//                   switch (snapshot.connectionState) {
//                     case ConnectionState.none:
//                       return EditLeadCompetitorList(
//                           EditCompetitorDataList: null);
//                     case ConnectionState.waiting:
//                       return Center(child: CircularProgressIndicator.adaptive());
//                     default:
//                       if (snapshot.hasError) {
//                         log('ErroFutureLeadList: ${snapshot.error}');
//                         return Center(child: Text("There Is Some Error"));
//                       } else {
//                         _competitorData = snapshot.data;
//                         return _competitorData != null
//                             ? _competitorData!.length > 0
//                                 ? ListView.builder(
//                                     itemCount: _competitorData?.length,
//                                     shrinkWrap: true,
//                                     itemBuilder:
//                                         (BuildContext context, int index) {
//                                       return EditLeadCompetitorList(
//                                         EditCompetitorDataList:
//                                             _competitorData?[index],
//                                       );
//                                     },
//                                   )
//                                 : Center(
//                                     child: Text("No competitor Available"),
//                                   )
//                             : Center(
//                                 child: Text("No competitors Available"),
//                               );
//                       }
//                   }
//                 },
//               ),
//             ],
//           ),
//         ),
//         floatingActionButton: FloatingActionButton(
//           onPressed: () {
//             competitorDetails = new CompetitorDetails();
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => AddCompetitorPage(LeadId: widget.LeadId ),
//               ),
//             );
//             // });
//           },
//           child: Icon(Icons.add, size: 40.0, color: Colors.black),
//         ),
//       ),
//     );
//   }
// }
//
// class EditLeadCompetitorList extends StatefulWidget {
//   final CompetitorDataListModel? EditCompetitorDataList;
//
//   EditLeadCompetitorList({Key? key, required this.EditCompetitorDataList})
//       : super(key: key);
//
//   @override
//   State<EditLeadCompetitorList> createState() => _EditLeadCompetitorListState();
// }
//
// class _EditLeadCompetitorListState extends State<EditLeadCompetitorList> {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.all(10),
//       child: Card(
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(15.0),
//         ),
//         elevation: 10,
//         color: Colors.white,
//         child: ListTile(
//           trailing: Container(
//             child: Padding(
//               padding: const EdgeInsets.all(2.0),
//               child: Text(
//                 "${widget.EditCompetitorDataList?.Amount ?? ''}",
//                 style: TextStyle(
//                   fontWeight: FontWeight.w600,
//                   // color: ShowWon ? Colors.green : Colors.red,
//                 ),
//               ),
//             ),
//             decoration: BoxDecoration(
//                 borderRadius: BorderRadius.all(Radius.circular(5)),
//                 color: Colors.grey),
//           ),
//           title: RichText(
//             text: TextSpan(
//               style: TextStyle(color: Colors.black, fontSize: 18.0),
//               children: [
//                 TextSpan(
//                     text:
//                         "${widget.EditCompetitorDataList?.CompetitorName ?? ''}"),
//                 // if (ShowWon)
//                 //   TextSpan(
//                 //     text: '\nWon',
//                 //     style: TextStyle(
//                 //       color: Colors.green,
//                 //       fontWeight: FontWeight.bold,
//                 //     ),
//                 //   ),
//               ],
//             ),
//           ),
//           subtitle: Text(
//             "${widget.EditCompetitorDataList?.Remarks ?? ''}",
//             style: TextStyle(fontSize: 15.0, color: Colors.grey),
//           ),
//         ),
//       ),
//
//     );
//   }
// }
