import 'package:ac/core/utils/app_export.dart';

class LoginModel {
  final bool status;
  final String message;
  final Customer? customer;

  LoginModel({required this.status, required this.message, this.customer});

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      status: json["Status"] ?? false,
      message: json["Message"] ?? '',
      customer: json["customer"] != null
          ? Customer.fromJson(json["customer"])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    "Status": status,
    "Message": message,
    "customer": customer?.toJson(),
  };

  factory LoginModel.fromRawJson(String str) =>
      LoginModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  LoginModel copyWith({bool? status, String? message, Customer? customer}) {
    return LoginModel(
      status: status ?? this.status,
      message: message ?? this.message,
      customer: customer ?? this.customer,
    );
  }
}

class Customer {
  final String customerCode;
  final String customerName;
  final String partyCode;
  final String? whatsappNo;
  final String? dealerType;
  final String? userType;
  final String? pinCode;
  final String? stateCode;
  final String? isSameArtno;

  Customer({
    required this.customerCode,
    required this.customerName,
    required this.partyCode,
    this.whatsappNo,
    this.dealerType,
    this.userType,
    this.pinCode,
    this.stateCode,
    this.isSameArtno,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      customerCode: json["CustomerCode"] ?? '',
      customerName: json["CustomerName"] ?? '',
      partyCode: json["PartyCode"] ?? '',
      whatsappNo: json["WhatsAppNo"],
      dealerType: json["DealerType"],
      userType: json["UserType"],
      pinCode: json["PINCode"],
      stateCode: json["StateCode"],
      isSameArtno: json["isSameArtno"],
    );
  }

  Map<String, dynamic> toJson() => {
    "CustomerCode": customerCode,
    "CustomerName": customerName,
    "PartyCode": partyCode,
    "WhatsAppNo": whatsappNo,
    "DealerType": dealerType,
    "UserType": userType,
    "PINCode": pinCode,
    "StateCode": stateCode,
    "isSameArtno": isSameArtno,
  };

  Customer copyWith({
    String? customerCode,
    String? customerName,
    String? partyCode,
    String? whatsappNo,
    String? dealerType,
    String? userType,
    String? pinCode,
    String? stateCode,
    String? isSameArtno,
  }) {
    return Customer(
      customerCode: customerCode ?? this.customerCode,
      customerName: customerName ?? this.customerName,
      partyCode: partyCode ?? this.partyCode,
      whatsappNo: whatsappNo ?? this.whatsappNo,
      dealerType: dealerType ?? this.dealerType,
      userType: userType ?? this.userType,
      pinCode: pinCode ?? this.pinCode,
      stateCode: stateCode ?? this.stateCode,
      isSameArtno: isSameArtno ?? this.isSameArtno,
    );
  }
}
