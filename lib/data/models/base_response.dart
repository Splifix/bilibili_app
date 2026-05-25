class BaseResponse<T> {
  final int code;
  final String message;
  final T? data;

  BaseResponse({required this.code, required this.message, this.data});

  // 泛型解析，T 可以是单个 Model，也可以是 List
  factory BaseResponse.fromJson(Map<String, dynamic> json, T Function(dynamic json) fromJsonT) {
    return BaseResponse<T>(
      code: json['code'] ?? 0,
      message: json['message'] ?? '',
      data: json['data'] != null ? fromJsonT(json['data']) : null,
    );
  }

  bool get isSuccess => code == 200; // 根据你们的约定判断是否成功
}