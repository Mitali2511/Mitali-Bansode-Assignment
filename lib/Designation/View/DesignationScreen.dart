import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:mitali_bansode_assignment/Designation/Controller/DesignationController.dart';
import 'package:mitali_bansode_assignment/Designation/Model/DesignationModel.dart';
import 'package:mitali_bansode_assignment/Designation/View/AddDesignationScreen.dart';
import 'package:mitali_bansode_assignment/Extensions/Extensions.dart';

class DesignationScreen extends StatelessWidget {
  DesignationScreen({super.key});

  final designationController = Get.put(DesignationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Designation", style: TextStyle(color: Colors.black),),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              children: [
                // Search Bar
                Flexible(
                  child: TextField(
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.search),
                      hintText: "Search Designation",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    onChanged: (value) {},

                  ),
                ),

                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.file_upload_outlined),),

                IconButton(
                  onPressed: () {
                    Get.to(()=> const AddDesignationScreen());
                  },
                  icon: const Icon(Icons.add),
                )

              ],
            ),

            20.toHeight,

            Obx(() {
              if (designationController.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (designationController.errorMessage.isNotEmpty) {
                return Center(child: Text(designationController.errorMessage.value));
              }
              return Expanded(
                  child: Stack(
                    children: [
                      CustomScrollView(
                        controller: designationController.scrollController,
                        slivers: <Widget>[
                          SliverList(
                            delegate: SliverChildBuilderDelegate(
                              childCount: designationController.designationList.length,
                                  (context, index) {
                                DesignationListDataModel listItem = designationController.designationList[index];
                                return Card(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14, vertical: 8),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment: MainAxisAlignment
                                          .start,
                                      crossAxisAlignment: CrossAxisAlignment
                                          .start,
                                      children: [

                                        // Designation
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment
                                              .spaceBetween,

                                          children: [
                                            Text(listItem.firstName ?? ''),

                                            Row(
                                              children: [
                                                Container(
                                                  padding: const EdgeInsets.all(5),
                                                  color: Colors.blue[100],
                                                  child: const Icon(
                                                    Icons.person_2_outlined,
                                                    size: 20,
                                                    color: Colors.blue,),
                                                ),

                                                5.toWidth,

                                                Container(
                                                  padding: const EdgeInsets.all(8),
                                                  color: Colors.grey[100],
                                                  child: const Icon(Icons.edit,
                                                      color: Colors.grey,
                                                      size: 20),
                                                ),

                                                5.toWidth,

                                                Container(
                                                  padding: const EdgeInsets.all(8),
                                                  color: Colors.red[100],
                                                  child: GestureDetector(
                                                    onTap: () {

                                                      Get.defaultDialog(
                                                        title: 'Delete Designation',
                                                        middleText: "Are you sure, you want to delete this designation ? ",
                                                        textConfirm: "Delete",
                                                        textCancel: "Cancel",
                                                        confirmTextColor: Colors.white,
                                                        onConfirm: () {
                                                          Get.back();
                                                          designationController.deleteDesignation(id: listItem.id ?? 0, index: index);
                                                        },
                                                        onCancel: () {},
                                                      );
                                                    },
                                                    child: const Icon(
                                                        Icons.delete_outline,
                                                        color: Colors.red,
                                                        size: 20),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),

                                        Column(
                                          mainAxisAlignment: MainAxisAlignment
                                              .start,
                                          crossAxisAlignment: CrossAxisAlignment
                                              .start,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            10.toHeight,

                                            // Notice Period
                                            Flexible(
                                              child: Container(
                                                padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
                                                color: Colors.grey[300],
                                                child: RichText(text: TextSpan(
                                                  text: "Notice Period: ",
                                                  style: TextStyle(
                                                      color: Colors.grey[700]),
                                                  children:  [
                                                    TextSpan(
                                                      text: listItem.id?.toString(),
                                                      style: const TextStyle(
                                                          color: Colors.black),
                                                    ),
                                                  ],
                                                )),
                                              ),
                                            ),

                                            10.toHeight,

                                            // Divider
                                            Divider(
                                              color: Colors.blue[100],
                                              thickness: 1,
                                            ),

                                            10.toHeight,

                                            Row(
                                              mainAxisSize: MainAxisSize.min,
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              children: [
                                                const Text("Employee Count: "),
                                                8.toWidth,
                                                CircleAvatar(
                                                  backgroundColor: Colors
                                                      .blue[100],
                                                  radius: 12,
                                                  child: const Text("06"),
                                                )
                                              ],
                                            ),


                                          ],
                                        ),

                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),

                      // Loading
                      Center(
                        child: designationController.isScrollLoading.value
                            ? const Column(
                          mainAxisAlignment:
                          MainAxisAlignment.end,
                          children: [
                            // Indicator
                            CircularProgressIndicator(),

                            SizedBox(
                              height: 5,
                            ),

                            Text(
                              "Loading...",
                            ),
                          ],
                        ) : Container(),
                      ),
                    ],
                  ));
            }),

            // Expanded(
            //   child: ListView.builder(
            //     itemCount: 10,
            //     itemBuilder: (context, index) {
            //       return Card(
            //         child: Padding(
            //           padding: const EdgeInsets.symmetric(
            //               horizontal: 14, vertical: 8),
            //           child: Column(
            //             mainAxisSize: MainAxisSize.min,
            //             mainAxisAlignment: MainAxisAlignment.start,
            //             crossAxisAlignment: CrossAxisAlignment.start,
            //             children: [
            //
            //               // Designation
            //               Row(
            //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //
            //                 children: [
            //                   const Text("Business Development"),
            //
            //                   Row(
            //                     children: [
            //                       Container(
            //                         padding: const EdgeInsets.all(5),
            //                         color: Colors.blue[100],
            //                         child: const Icon(
            //                           Icons.person_2_outlined, size: 20,
            //                           color: Colors.blue,),
            //                       ),
            //
            //                       5.toWidth,
            //
            //                       Container(
            //                         padding: const EdgeInsets.all(8),
            //                         color: Colors.grey[100],
            //                         child: const Icon(
            //                             Icons.edit, color: Colors.grey,
            //                             size: 20),
            //                       ),
            //
            //                       5.toWidth,
            //
            //                       Container(
            //                         padding: const EdgeInsets.all(8),
            //                         color: Colors.red[100],
            //                         child: const Icon(
            //                             Icons.delete_outline, color: Colors.red,
            //                             size: 20),
            //                       ),
            //                     ],
            //                   ),
            //                 ],
            //               ),
            //
            //
            //               Column(
            //                 mainAxisAlignment: MainAxisAlignment.start,
            //                 crossAxisAlignment: CrossAxisAlignment.start,
            //                 mainAxisSize: MainAxisSize.min,
            //                 children: [
            //                   10.toHeight,
            //                   // Notice Period
            //                   Flexible(
            //                     child: Container(
            //                       padding: const EdgeInsets.symmetric(
            //                           vertical: 4.0, horizontal: 8.0),
            //                       color: Colors.grey[300],
            //                       child: RichText(text: TextSpan(
            //                         text: "Notice Period: ",
            //                         style: TextStyle(color: Colors.grey[600]),
            //                         children: [
            //                           const TextSpan(
            //                             text: "90 Days",
            //                             style: TextStyle(color: Colors.black),
            //                           ),
            //                         ],
            //                       )),
            //                     ),
            //                   ),
            //
            //                   10.toHeight,
            //
            //                   // Divider
            //                   Divider(
            //                     color: Colors.blue[100],
            //                     thickness: 1,
            //                   ),
            //
            //                   10.toHeight,
            //
            //                   Row(
            //                     mainAxisSize: MainAxisSize.min,
            //                     mainAxisAlignment: MainAxisAlignment.start,
            //                     crossAxisAlignment: CrossAxisAlignment.center,
            //                     children: [
            //                       const Text("Employee Count: "),
            //                       8.toWidth,
            //                       CircleAvatar(
            //                         backgroundColor: Colors.blue[100],
            //                         radius: 12,
            //                         child: const Text("06"),
            //                       )
            //                     ],
            //                   ),
            //
            //
            //                 ],
            //               ),
            //
            //             ],
            //           ),
            //         ),
            //       );
            //     },),
            // ),

          ],
        ),
      ),
    );
  }
}
