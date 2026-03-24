import 'dart:convert';

class BarcodeResponse {
  final bool status;
  final String message;
  final String supplierCode;
  final String supplierName;
  final List<Design> designs;

  BarcodeResponse({
    required this.status,
    required this.message,
    required this.supplierCode,
    required this.supplierName,
    required this.designs,
  });

  factory BarcodeResponse.fromJson(Map<String, dynamic> json) {
    return BarcodeResponse(
      status: json["Status"] ?? false,
      message: json["Message"] ?? '',
      supplierCode: json["SupplierCode"] ?? '',
      supplierName: json["SupplierName"] ?? '',
      designs:
          (json["Designs"] as List?)?.map((e) => Design.fromJson(e)).toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
    "Status": status,
    "Message": message,
    "SupplierCode": supplierCode,
    "SupplierName": supplierName,
    "Designs": designs.map((e) => e.toJson()).toList(),
  };

  factory BarcodeResponse.fromRawJson(String str) =>
      BarcodeResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  BarcodeResponse copyWith({
    bool? status,
    String? message,
    String? supplierCode,
    String? supplierName,
    List<Design>? designs,
  }) {
    return BarcodeResponse(
      status: status ?? this.status,
      message: message ?? this.message,
      supplierCode: supplierCode ?? this.supplierCode,
      supplierName: supplierName ?? this.supplierName,
      designs: designs ?? this.designs,
    );
  }
}

class Design {
  final String barcode;
  final String supplierCode;
  final String contractorCode;
  final String contractorName;
  final String clothCode;
  final String clothName;
  final String catCode;
  final String catName;
  final String colourCode;
  final String colourName;
  final String qty;
  final String slNo;
  final String appSeq;
  final String? supplyId;

  Design({
    required this.barcode,
    required this.supplierCode,
    required this.contractorCode,
    required this.contractorName,
    required this.clothCode,
    required this.clothName,
    required this.catCode,
    required this.catName,
    required this.colourCode,
    required this.colourName,
    required this.qty,
    required this.slNo,
    required this.appSeq,
    this.supplyId,
  });

  factory Design.fromJson(Map<String, dynamic> json) {
    return Design(
      barcode: json["Barcode"] ?? '',
      supplierCode: json["SupplierCode"] ?? '',
      contractorCode: json["ContractorCode"] ?? '',
      contractorName: json["ContractorName"] ?? '',
      clothCode: json["ClothCode"] ?? '',
      clothName: json["ClothName"] ?? '',
      catCode: json["CatCode"] ?? '',
      catName: json["CatName"] ?? '',
      colourCode: json["ColourCode"] ?? '',
      colourName: json["ColourName"] ?? '',
      qty: json["Qty"] ?? '',
      slNo: json["SlNo"] ?? '',
      appSeq: json["AppSeq"] ?? '',
      supplyId: json["SupplyID"],
    );
  }

  Map<String, dynamic> toJson() => {
    "Barcode": barcode,
    "SupplierCode": supplierCode,
    "ContractorCode": contractorCode,
    "ContractorName": contractorName,
    "ClothCode": clothCode,
    "ClothName": clothName,
    "CatCode": catCode,
    "CatName": catName,
    "ColourCode": colourCode,
    "ColourName": colourName,
    "Qty": qty,
    "SlNo": slNo,
    "AppSeq": appSeq,
    "SupplyID": supplyId,
  };

  Design copyWith({
    String? barcode,
    String? supplierCode,
    String? contractorCode,
    String? contractorName,
    String? clothCode,
    String? clothName,
    String? catCode,
    String? catName,
    String? colourCode,
    String? colourName,
    String? qty,
    String? slNo,
    String? appSeq,
    String? supplyId,
  }) {
    return Design(
      barcode: barcode ?? this.barcode,
      supplierCode: supplierCode ?? this.supplierCode,
      contractorCode: contractorCode ?? this.contractorCode,
      contractorName: contractorName ?? this.contractorName,
      clothCode: clothCode ?? this.clothCode,
      clothName: clothName ?? this.clothName,
      catCode: catCode ?? this.catCode,
      catName: catName ?? this.catName,
      colourCode: colourCode ?? this.colourCode,
      colourName: colourName ?? this.colourName,
      qty: qty ?? this.qty,
      slNo: slNo ?? this.slNo,
      appSeq: appSeq ?? this.appSeq,
      supplyId: supplyId ?? this.supplyId,
    );
  }
}
