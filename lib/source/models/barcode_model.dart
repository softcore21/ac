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
  final String lotNo;
  final String rate;
  final String slNo;
  final String appSeq;
  final String createdOn;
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
    required this.lotNo,
    required this.rate,
    required this.slNo,
    required this.appSeq,
    required this.createdOn,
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
      lotNo: json["LotNo"] ?? '',
      rate: json["Rate"] ?? '',
      slNo: json["SlNo"] ?? '',
      appSeq: json["AppSeq"] ?? '',
      createdOn: json["createdon"] ?? '',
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
    "LotNo": lotNo,
    "Rate": rate,
    "SlNo": slNo,
    "AppSeq": appSeq,
    "createdon": createdOn,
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
    String? lotNo,
    String? rate,
    String? slNo,
    String? appSeq,
    String? createdOn,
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
      lotNo: lotNo ?? this.lotNo,
      rate: rate ?? this.rate,
      slNo: slNo ?? this.slNo,
      appSeq: appSeq ?? this.appSeq,
      createdOn: createdOn ?? this.createdOn,
      supplyId: supplyId ?? this.supplyId,
    );
  }
}
