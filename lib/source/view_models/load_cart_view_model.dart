

import 'package:ac/core/utils/app_export.dart';

class LoadCartViewModel extends ChangeNotifier {
  final ApiServices _apiService = ApiServices();

  bool _cartLoading = false;
  bool _error = false;

  bool get cartLoading => _cartLoading;
  bool get error => _error;

  List<Design> _designs = [];

  List<Design> get designs => _designs;

  Future<void> loadCart({
    required String fromDate,
    required String toDate,
    required String partyCode,
  }) async {
    _cartLoading = true;
    _error = false;
    notifyListeners();

    try {
      final data = await _apiService.loadCart(
        fromDate: fromDate,
        toDate: toDate,
        partyCode: partyCode,
      );

      _designs = data.designs;

      debugPrint(jsonEncode(data.toJson()));
    } catch (e) {
      _error = true;
      debugPrint(e.toString());
    }

    _cartLoading = false;
    notifyListeners();
  }

  void clearCart() {
    _designs.clear();
    notifyListeners();
  }
}