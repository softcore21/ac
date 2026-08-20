import 'package:ac/core/utils/app_export.dart';

abstract class ApiAbstract {
  Future<LoginModel> supplierLogin({
    required String userName,
    required String password,
  });

  Future<BarcodeResponse> getScannedCodeData({
    required String value,
    required String supplierCode,
  });

  Future<SupplyResponse> addSupplyToIssue({required Map<String, dynamic> body});
  Future<BarcodeResponse> loadCart({required String toDate, required String fromDate, required String partyCode});
}
