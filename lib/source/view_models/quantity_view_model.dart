import 'package:ac/core/utils/app_export.dart';

class OrderQtyViewModel extends ChangeNotifier {
  final ApiServices _api = ApiServices();

  bool loading = false;
  String? message;
  bool success = false;

  Future<void> submitOrder({required Map<String, dynamic> payload}) async {
    loading = true;
    notifyListeners();

    try {
      final response = await _api.addSupplyToIssue(body: payload);

      success = response.status;
      message = response.message;
    } catch (e) {
      success = false;
      message = "Something went wrong";
    }

    loading = false;
    notifyListeners();
  }
}
