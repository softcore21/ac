class SupplyResponse {
  final bool? status;
  final String? message;
  final String? supplierCode;
  final String? supplierName;
  final List<Design> designs;

  SupplyResponse({
    this.status,
    this.message,
    this.supplierCode,
    this.supplierName,
    required this.designs,
  });

  factory SupplyResponse.fromJson(Map<String, dynamic> json) {
    return SupplyResponse(
      status: json['Status'],
      message: json['Message'],
      supplierCode: json['SupplierCode'],
      supplierName: json['SupplierName'],
      designs: (json['Designs'] as List<dynamic>?)
          ?.map((e) => Design.fromJson(e))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Status': status,
      'Message': message,
      'SupplierCode': supplierCode,
      'SupplierName': supplierName,
      'Designs': designs.map((e) => e.toJson()).toList(),
    };
  }
}

class Design {
  final String? barcode;
  final String? supplierCode;
  final String? contractorCode;
  final String? contractorName;
  final String? clothCode;
  final String? clothName;
  final String? catCode;
  final String? catName;
  final String? colourCode;
  final String? colourName;
  final String? qty;
  final String? lotNo;
  final String? rate;
  final String? slNo;
  final String? appSeq;
  final String? createdOn;
  final String? supplyId;

  Design({
    this.barcode,
    this.supplierCode,
    this.contractorCode,
    this.contractorName,
    this.clothCode,
    this.clothName,
    this.catCode,
    this.catName,
    this.colourCode,
    this.colourName,
    this.qty,
    this.lotNo,
    this.rate,
    this.slNo,
    this.appSeq,
    this.createdOn,
    this.supplyId,
  });

  factory Design.fromJson(Map<String, dynamic> json) {
    return Design(
      barcode: json['Barcode'],
      supplierCode: json['SupplierCode'],
      contractorCode: json['ContractorCode'],
      contractorName: json['ContractorName'],
      clothCode: json['ClothCode'],
      clothName: json['ClothName'],
      catCode: json['CatCode'],
      catName: json['CatName'],
      colourCode: json['ColourCode'],
      colourName: json['ColourName'],
      qty: json['Qty'],
      lotNo: json['LotNo'],
      rate: json['Rate'],
      slNo: json['SlNo'],
      appSeq: json['AppSeq'],
      createdOn: json['createdon'],
      supplyId: json['SupplyID'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Barcode': barcode,
      'SupplierCode': supplierCode,
      'ContractorCode': contractorCode,
      'ContractorName': contractorName,
      'ClothCode': clothCode,
      'ClothName': clothName,
      'CatCode': catCode,
      'CatName': catName,
      'ColourCode': colourCode,
      'ColourName': colourName,
      'Qty': qty,
      'LotNo': lotNo,
      'Rate': rate,
      'SlNo': slNo,
      'AppSeq': appSeq,
      'createdon': createdOn,
      'SupplyID': supplyId,
    };
  }
}