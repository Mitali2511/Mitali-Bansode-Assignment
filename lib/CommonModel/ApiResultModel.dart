class ApiResultModel<T> {
  final T? data;
  final String? error;
  final String? validation;

  ApiResultModel({this.data, this.error, this.validation});

  factory ApiResultModel.success(T data) => ApiResultModel(data: data);
  factory ApiResultModel.failure(String error) => ApiResultModel(error: error);

  bool get isSuccess => data !=null;

}