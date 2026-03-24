class SupplyResponse {
  final bool status;
  final String message;
  final dynamic keyInfo;

  SupplyResponse({required this.status, required this.message, this.keyInfo});

  factory SupplyResponse.fromJson(Map<String, dynamic> json) {
    return SupplyResponse(
      status: json['Status'] ?? false,
      message: json['Message'] ?? '',
      keyInfo: json['KeyInfo'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'Status': status, 'Message': message, 'KeyInfo': keyInfo};
  }

  SupplyResponse copyWith({bool? status, String? message, dynamic keyInfo}) {
    return SupplyResponse(
      status: status ?? this.status,
      message: message ?? this.message,
      keyInfo: keyInfo ?? this.keyInfo,
    );
  }
}
