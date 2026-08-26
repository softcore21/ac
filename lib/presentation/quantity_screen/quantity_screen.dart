import 'package:ac/core/utils/app_export.dart';
import 'package:ac/source/view_models/quantity_view_model.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class OrderQtyScreen extends StatefulWidget {
  final List<Design> designs;

  const OrderQtyScreen({super.key, this.designs = const []});

  @override
  State<OrderQtyScreen> createState() => _OrderQtyScreenState();
}

class _OrderQtyScreenState extends State<OrderQtyScreen> {
  bool get hasChanges {
    // Check if any controller has a value > 0
    return _controllers.values.any((controller) {
      final qty = double.tryParse(controller.text) ?? 0.0;
      return qty > 0;
    });
  }

  Customer? customer;

  /// Helper to get unique key for each item row
  String _getItemKey(Design design) {
    return "${design.barcode}_${design.slNo}_${design.appSeq}";
  }

  void _loadCustomer() {
    final data = Customer.fromJson(AppPreferences.instance.loginData);
    setState(() {
      customer = data;
    });
  }

  @override
  void initState() {
    super.initState();
    _loadCustomer();

    // 🔥 Initialize all controllers immediately so we can track all items
    for (var d in widget.designs) {
      final key = _getItemKey(d);
      _controllers[key] = TextEditingController(text: "0");
    }
  }

  /// 🔥 Generates API JSON using controller values
  Map<String, dynamic> generateFullOrderJson() {
    final List<Map<String, dynamic>> designsToSubmit = [];

    for (var d in widget.designs) {
      final key = _getItemKey(d);
      final controller = _controllers[key];
      if (controller == null) continue;

      final qty = double.tryParse(controller.text) ?? 0.0;
      final stock = double.tryParse(d.qty) ?? 0.0;

      if (qty > 0 && qty <= stock) {
        designsToSubmit.add({
          "Barcode": d.barcode,
          "SupplierCode": customer?.customerCode,
          "ContractorCode": d.contractorCode,
          "ContractorName": d.contractorName,
          "ClothCode": d.clothCode,
          "ClothName": d.clothName,
          "CatCode": d.catCode,
          "CatName": d.catName,
          "ColourName": d.colourName,
          "ColourCode": d.colourCode,
          "Qty": qty,
          "SlNo": d.slNo,
          "AppSeq": d.appSeq,
          "SupplyID": d.supplyId,
        });
      }
    }

    return {
      "SupplierCode": customer?.customerCode,
      "SupplierName": customer?.customerName,
      "Designs": designsToSubmit,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Order Quantity')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: widget.designs.length,
              itemBuilder: (_, i) {
                final design = widget.designs[i];
                final stock = double.tryParse(design.qty) ?? 0.0;

                return _designCard(design, stock);
              },
            ),
          ),

          /// SUBMIT
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                height: 52,
                width: double.infinity,
                child: Consumer<OrderQtyViewModel>(
                  builder:
                      (
                        BuildContext context,
                        OrderQtyViewModel value,
                        Widget? child,
                      ) {
                        return ElevatedButton(
                          onPressed: hasChanges
                              ? value.loading
                                    ? null
                                    : () async {
                                        final json = generateFullOrderJson();

                                        debugPrint("ORDER JSON:");
                                        debugPrint(json.toString());

                                        /// CALL API HERE
                                        await value.submitOrder(payload: json);
                                        if (value.success) {
                                          Get.snackbar(
                                            "Success",
                                            value.message!,
                                          );
                                          AppNavigator.pop();
                                          AppNavigator.pop();

                                          return;
                                        } else {
                                          Get.snackbar(
                                            "Failed",
                                            value.message!,
                                          );
                                        }
                                      }
                              : null,
                          child: value.loading
                              ? const Center(
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                  ),
                                )
                              : const Text("Submit"),
                        );
                      },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  final Map<String, TextEditingController> _controllers = {};
  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Widget _designCard(Design design, double stock) {
    final key = _getItemKey(design);
    final controller = _controllers[key];

    return Container(
      key: ValueKey(key), // VERY IMPORTANT
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          /// INFO
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  design.clothName,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  design.contractorName,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 6),

                Text(
                  "Req. Qty : $stock",
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),

          /// TEXT FIELD
          Container(
            width: 125,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey),
            ),
            child: TextFormField(
              controller: controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(border: InputBorder.none),

              onChanged: (val) {
                double newQty = double.tryParse(val) ?? 0.0;

                /// clamp
                if (newQty < 0) newQty = 0;
                if (newQty > stock) {
                  newQty = stock;

                  /// update UI immediately
                  controller?.text = stock.toString();
                  controller?.selection =
                      TextSelection.collapsed(offset: stock.toString().length);
                }

                /// Trigger rebuild to update 'Submit' button state
                setState(() {});
              },
            ),
          ),
        ],
      ),
    );
  }
}
