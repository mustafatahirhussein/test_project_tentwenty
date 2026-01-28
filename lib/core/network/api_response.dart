class ApiResponse<T> {
  final int? status;
  final String? message;
  final T? data;

  ApiResponse({this.data, this.message, this.status});

  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    return ApiResponse(
      data: json['data'],
      message: json['message'] ?? "",
      status: json['status_code'],
    );
  } 
}