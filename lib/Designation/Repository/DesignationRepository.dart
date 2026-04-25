import 'package:mitali_bansode_assignment/CommonModel/ApiResultModel.dart';
import 'package:mitali_bansode_assignment/CommonModel/ResponseResultModel.dart';
import 'package:mitali_bansode_assignment/Designation/Model/DesignationModel.dart';
import 'package:mitali_bansode_assignment/Helper/ApiCallHelper.dart';

class DesignationRepository{

  // Get designation data list
  static Future<ResponseResultModel<DesignationListModel>> getDesignationList({required String page}) async {
    try{

      ApiResultModel<DesignationListModel> apiResultModel = await ApiCallHelper().get<DesignationListModel>(apiUrl: "https://reqres.in/api/users?page=$page",
          fromJson: (json) => DesignationListModel.fromJson(json as Map<String, dynamic>) );

      if(apiResultModel.isSuccess){

        return ResponseResultModel.success(apiResultModel.data);

      }
      else{
        return ResponseResultModel.failure(apiResultModel.error);
      }

    }
    catch(e){
      return ResponseResultModel.failure("Something went wrong while fetching data.");
    }
  }

  // Delete designation data
  static Future<ResponseResultModel> deleteDesignation({required int id}) async {
    try{

      ApiResultModel apiResultModel = await ApiCallHelper().deleteMethod("");

      if(apiResultModel.isSuccess){

        return ResponseResultModel.success(apiResultModel.data);

      }
      else{
        return ResponseResultModel.failure(apiResultModel.error);
      }

    }
    catch(e){
      return ResponseResultModel.failure("Something went wrong while deleting data.");
    }
  }

  // Add new designation data
  static Future<ResponseResultModel> addNewDesignation({required String designationName, required String noticePeriod,}) async {
    try{

      ApiResultModel apiResultModel = await ApiCallHelper().postMethod("");

      if(apiResultModel.isSuccess){

        return ResponseResultModel.success(apiResultModel.data);

      }
      else{
        return ResponseResultModel.failure(apiResultModel.error);
      }

    }
    catch(e){
      return ResponseResultModel.failure("Something went wrong while adding new data.");
    }
  }
}