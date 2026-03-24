import 'package:ac/core/utils/app_export.dart';

class BarcodeViewModel extends ChangeNotifier {
  final _apiService = ApiServices();
  bool _barcodeLoading = false;
  bool _error = false;

  bool get barcodeLoading => _barcodeLoading;

  bool get error => _error;
  List<Design> _designs = [];

  List<Design> get designs => _designs;

  Future<void> getScannedCodeData({
    required String value,
    required String supplierCode,
  }) async {
    _barcodeLoading = true;
    _error = false;
    try {
      final data = await _apiService.getScannedCodeData(
        value: value,
        supplierCode: supplierCode,
      );
      _designs = data.designs;
      debugPrint(jsonEncode(data.toJson()));
    } catch (e) {
      _error = true;
      notifyListeners();
      return;
    }

    _barcodeLoading = false;
    notifyListeners();
  }
}
