import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:mitali_bansode_assignment/Designation/Repository/DesignationRepository.dart';
import 'package:mitali_bansode_assignment/CommonModel/ResponseResultModel.dart';
import 'package:mitali_bansode_assignment/Helper/APIsLoaderHelper.dart';
import '../Model/DesignationModel.dart';

class DesignationController extends GetxController {

  @override
  void onInit() async {
    super.onInit();

    // Show Loader
    isLoading(true);

    // Fetch Designation Data List
    await fetchDesignationList();

    // Stop Loader
    isLoading(false);

    // Initialize scrollController
    scrollController = ScrollController();

    // Scroll controller listener
    scrollController.addListener(() async{

      if (scrollController.position.pixels == scrollController.position.maxScrollExtent) {

          isScrollLoading(true);

          if (lastPage > listPageNumber) {
            pageIncrement();

            await fetchDesignationList(isLoadMore: true);
          }

          isScrollLoading(false);

      }

    });
  }

  // Observable states
  RxBool isLoading = false.obs;
  RxList<DesignationListDataModel> designationList = <DesignationListDataModel>[].obs;
  var errorMessage = ''.obs;

  // Pagination
  int lastPage = 1;
  String totalRecords = "0";
  int listPageNumber = 1;
  RxBool isScrollLoading = false.obs;
  late ScrollController scrollController;

  // Fetch data
  Future<void> fetchDesignationList({bool isLoadMore = false}) async {
    try {

      ResponseResultModel<DesignationListModel> response =
      await DesignationRepository.getDesignationList(
        page: listPageNumber.toString(),
      );

      if (response.isSuccess) {
        lastPage = response.data?.totalPages ?? 1;

        totalRecords = response.data?.total.toString() ?? '';

        if(isLoadMore){
          designationList.value.addAll(response.data?.data ?? []);
        }
        else{
          designationList(response.data?.data ?? []);
        }

      } else {
        errorMessage.value = response.error ?? "Something went wrong";
      }

    } catch (e, st) {

      errorMessage.value = "Unexpected error occurred";
    }
  }

  // Page Increament
  void pageIncrement() {
    if(lastPage >= listPageNumber){
      listPageNumber++;
    }
    update();
  }

  // Delete
  Future<void> deleteDesignation({required int id, required int index}) async {
    try {
      APIsLoaderHelper.showApisLoader(barrierDismissible: false);

      await Future.delayed(Duration(seconds: 2), () {
        print("Runs after 2 seconds");
      });

      /// TEMPORARY CODE BECAUSE I DIDN'T HAD API
      designationList.removeAt(index);

      designationList.refresh();

      APIsLoaderHelper.hideApisLoader();

      /// REAL CODE TO WORK WITH API

      // ResponseResultModel response =
      // await DesignationRepository.deleteDesignation(
      //   id: id
      // );
      //
      // if (response.isSuccess) {
      //
      //   designationList.value.removeAt(index);

      // Get.snackbar("Success", "Designation deleted successfully", backgroundColor: Colors.green, snackPosition: SnackPosition.TOP );
      //
      // } else {
      //   errorMessage.value = response.error ?? "Something went wrong";
      // }

    } catch (e, st) {

      Get.snackbar("Error", "Something went wrong", backgroundColor: Colors.red, snackPosition: SnackPosition.TOP );

    }
  }


}