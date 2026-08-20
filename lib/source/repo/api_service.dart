import 'dart:developer';

import 'package:ac/core/utils/app_export.dart';

const String loginPath = 'login/login';
const String barcodePath = 'cart/decodeBarCode';
const String supplyChangePath = 'cart/addSupplyToIssue';
const String loadCartPart = 'cart/displaySupply';

class ApiServices extends ApiAbstract {
  final _dioClient = DioClient();

  @override
  Future<LoginModel> supplierLogin({
    required String userName,
    required String password,
  }) async {
    try {
      final response = await _dioClient.post(
        loginPath,
        data: {'whatsappno': userName, 'password': password},
      );

      return LoginModel.fromJson(response.data);
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }

  @override
  Future<BarcodeResponse> getScannedCodeData({
    required String value,
    required String supplierCode,
  }) async {
    try {
      final response = await _dioClient.post(
        barcodePath,
        data: {"barcode": value, "supplierCode": supplierCode},
      );

      return BarcodeResponse.fromJson(response.data);
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }

  @override
  Future<SupplyResponse> addSupplyToIssue({
    required Map<String, dynamic> body,
  }) async {
    try {
      final response = await _dioClient.post(supplyChangePath, data: body);

      return SupplyResponse.fromJson(response.data);
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }

  @override
  Future<BarcodeResponse> loadCart({
    required String toDate,
    required String fromDate,
    required String partyCode,
  }) async {
    try {
      final body = {
        "partyCode": partyCode,
        "fromDate": fromDate,
        "toDate": toDate,
      };
      final response = await _dioClient.post(loadCartPart, data: body);

      return BarcodeResponse.fromJson(response.data);
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }
}
