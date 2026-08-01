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
  /// order quantities
  late Map<String, int> originalQty;
  late Map<String, int> orderQty;

  bool get hasChanges {
    for (final design in widget.designs) {
      final stock = int.tryParse(design.qty) ?? 0;
      final qty = orderQty[design.clothCode] ?? 0;

      /// 🚨 Block if invalid
      if (qty > stock) {
        return false;
      }

      /// Detect change
      if (qty != (originalQty[design.clothCode] ?? 0)) {
        return true;
      }
    }

    return false;
  }

  Customer? customer;

  void _loadCustomer() {
    final data = Customer.fromJson(AppPreferences.instance.loginData);
    setState(() {
      customer = data;
    });
  }

  @override
  void initState() {
    super.initState();

    originalQty = {
      for (var d in widget.designs)
        d.clothCode: 0, // assuming default order is 0
    };

    orderQty = Map.from(originalQty);
    _loadCustomer();
  }

  void updateQty(Design design, int newQty) {
    final stock = int.tryParse(design.qty) ?? 0;

    if (newQty < 0 || newQty > stock) return;

    setState(() {
      orderQty[design.clothCode] = newQty;
    });
  }

  /// 🔥 Generates API JSON
  Map<String, dynamic> generateFullOrderJson() {
    final _designs = widget.designs
        .where((d) => (orderQty[d.clothCode] ?? 0) > 0)
        .map((d) {
      final qty = orderQty[d.clothCode] ?? 0;

      return {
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
      };
    }).toList();

    return {
      "SupplierCode": customer?.customerCode,
      "SupplierName": customer?.customerName,
      "Designs": _designs,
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
                final stock = int.tryParse(design.qty) ?? 0;
                final qty = orderQty[design.clothCode] ?? 0;

                return _designCard(design, stock, qty);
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

  Widget _designCard(Design design, int stock, int qty) {
    /// create controller once
    _controllers.putIfAbsent(
      design.clothCode,
      () => TextEditingController(text: qty.toString()),
    );

    return Container(
      key: ValueKey(design.clothCode), // VERY IMPORTANT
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
              controller: _controllers[design.clothCode],
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(border: InputBorder.none),

              onChanged: (val) {
                int newQty = int.tryParse(val) ?? 0;

                /// clamp
                if (newQty < 0) newQty = 0;
                if (newQty > stock) {
                  newQty = stock;

                  /// update UI immediately
                  _controllers[design.clothCode]!.text = stock.toString();
                  _controllers[design.clothCode]!.selection =
                      TextSelection.collapsed(offset: stock.toString().length);
                }

                /// update SOURCE
                updateQty(design, newQty);
              },
            ),
          ),
        ],
      ),
    );
  }
}
