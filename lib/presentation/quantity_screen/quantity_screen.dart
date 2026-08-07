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
  late Map<int, double> originalQty;
  late Map<int, double> orderQty;

  final Map<int, TextEditingController> _controllers = {};

  Customer? customer;

  bool get hasChanges {

    return orderQty.entries.any(
          (e) => e.value != (originalQty[e.key] ?? 0),
    );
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

    originalQty = {
      for (int i = 0; i < widget.designs.length; i++) int.parse(widget.designs[i].clothCode??'0'): double.tryParse(widget.designs[i].qty) ?? 0.0,
    };

    orderQty = Map<int, double>.from(originalQty);

    _loadCustomer();
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void updateQty(Design design, double newQty) {
    final stock = double.tryParse(design.qty) ?? 0;

    if (newQty <= 0 || newQty > stock) return;

    setState(() {
      orderQty[int.parse(design.clothCode)] = newQty;
    });
  }
  Map<String, dynamic> generateFullOrderJson() {
    print(orderQty);

    final _designs = widget.designs
        .where((d) =>
    (orderQty[int.parse(d.clothCode)] ?? 0) > 0)
        .map((d) {
      final qty = (orderQty[int.parse(d.clothCode)] ?? 0);
print(d.clothCode);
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
    print(orderQty);
    return {
      "SupplierCode": customer?.customerCode,
      "SupplierName": customer?.customerName,
      "Designs": _designs,
    };
  }


  @override
  Widget build(BuildContext context) {
    final isEnabled = hasChanges;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Quantity'),
        actions: [    IconButton(
          icon: const Icon(Icons.shopping_cart),
          onPressed: () => AppNavigator.push(AppRoutes.cartScreen),
        ),],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: widget.designs.length,
              itemBuilder: (_, index) {
                final design = widget.designs[index];
                final stock = double.tryParse(design.qty) ?? 0.0;
                final qty = orderQty[index] ?? 0;

                return _designCard(
                  index,
                  design,
                  stock,
                  qty,
                );
              },
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                height: 52,
                width: double.infinity,
                child: Consumer<OrderQtyViewModel>(
                  builder: (_, value, __) {
                    return ElevatedButton(
                      onPressed: isEnabled && !value.loading
                          ? () async {
                        final json
                        = generateFullOrderJson();

                        debugPrint(json.toString());

                        await value.submitOrder(
                          payload: json,
                        );

                        if (value.success) {
                          Get.snackbar(
                            "Success",
                            value.message ?? "",
                          );

                          AppNavigator.pop();
                          AppNavigator.pop();
                        } else {
                          Get.snackbar(
                            "Failed",
                            value.message ?? "",
                          );
                        }
                      }
                          : null,
                      child: value.loading
                          ? const CircularProgressIndicator(
                        color: Colors.white,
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

  Widget _designCard(
      int index,
      Design design,
      double stock,
      double qty,
      ) {
    _controllers.putIfAbsent(
      index,
          () => TextEditingController(
        text: qty.toStringAsFixed(0),
      ),
    );

    return Container(
      key: ValueKey(index),
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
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
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  spacing: 10,
                  children: [
                    Text(
                      "Req. Qty : $stock",
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "Barcode : ${design.barcode}",
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Container(
            width: 125,
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Colors.grey,
              ),
            ),
            child: TextFormField(
              controller: _controllers[index],
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: InputBorder.none,
              ),
              onChanged: (value) {
                double newQty =
                    double.tryParse(value.trim()) ?? 0;

                if (newQty < 0) {
                  newQty = 0;
                }

                if (newQty > stock) {
                  newQty = stock;

                  _controllers[index]!.text =
                      stock.toStringAsFixed(0);

                  _controllers[index]!.selection =
                      TextSelection.collapsed(
                        offset:
                        _controllers[index]!.text.length,
                      );
                }

                updateQty(

                  design,
                  newQty,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
