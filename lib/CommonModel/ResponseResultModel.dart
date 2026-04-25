class ResponseResultModel<T> {
  final T? data;
  final String? error;
  final bool isSuccess;

  ResponseResultModel.success(this.data)
      : error = null,
        isSuccess = true;

  ResponseResultModel.failure(this.error)
      : data = null,
        isSuccess = false;
}