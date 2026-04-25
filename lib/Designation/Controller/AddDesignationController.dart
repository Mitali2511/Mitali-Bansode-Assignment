import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mitali_bansode_assignment/CommonModel/ResponseResultModel.dart';
import 'package:mitali_bansode_assignment/Helper/APIsLoaderHelper.dart';
import '../Repository/DesignationRepository.dart';
import 'DesignationController.dart';

class AddDesignationController extends GetxController{

  final nameController = TextEditingController();
  final noticeController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();


  // Add Designation data
  Future<void> addNewDesignationData({bool isLoadMore = false}) async {
    try {
      APIsLoaderHelper.showApisLoader(barrierDismissible: false);

     await Future.delayed(Duration(seconds: 2), () {
        print("Runs after 2 seconds");
      });

      nameController.clear();
      noticeController.clear();

      APIsLoaderHelper.hideApisLoader();

      /// WITH API

      // ResponseResultModel response =
      // await DesignationRepository.addNewDesignation(
      //   designationName: nameController.text,
      //   noticePeriod: noticeController.text
      // );
      //
      // if (response.isSuccess) {
      //
      //   // Clear form
      //   nameController.clear();
      //   noticeController.clear();
      // Get.snackbar("Success", "Designation added successfully", backgroundColor: Colors.green, snackPosition: SnackPosition.TOP );
      //
      // } else {
      //   Get.snackbar("Error", "Something went wrong", backgroundColor: Colors.red, snackPosition: SnackPosition.TOP );
      // }

    } catch (e, st) {
      Get.snackbar("Error", "Something went wrong", backgroundColor: Colors.red, snackPosition: SnackPosition.TOP );
    }
  }

}