class ErrorResp {
  final String? message;
  final int? statusCode;

  ErrorResp({this.message, this.statusCode});

  // Contoh factory untuk parsing error JSON (disesuaikan dengan API Anda)
  factory ErrorResp.fromJson(Map<String, dynamic> json) {
    return ErrorResp(message: json['detail'] ?? json['error'] ?? 'Terjadi kesalahan server.', statusCode: json['status'] ?? 0);
  }
}
