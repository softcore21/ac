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

  // bool get hasChanges {
  //
  //   return orderQty.entries.any(
  //         (e) => e.value != (originalQty[e.key] ?? 0),
  //   );
  // }
  bool get hasChanges {
    for (final qty in orderQty.values) {
      if (qty > 0) {
        return true;
      }
    }
    return false;
  }
 /* bool get hasChanges {
    if (orderQty.isEmpty) {
      return false;
    }

    // At least one quantity must be greater than 0
    if (!orderQty.values.any((qty) => qty > 0)) {
      return false;
    }

    return orderQty.entries.every((entry) {
      final newQty = entry.value;

      final design = widget.designs.firstWhere(
            (d) => int.tryParse(d.clothCode ?? '') == entry.key,
      );

      final stock = double.tryParse(design.qty ?? '0') ?? 0;

      return newQty > 0 && newQty <= stock;
    });
  }*/

  void _loadCustomer() {
    final data = Customer.fromJson(AppPreferences.instance.loginData);
    setState(() {
      customer = data;
    });
  }

  @override
  void initState() {
    super.initState();
    //
    // originalQty = {
    //   for (int i = 0; i < widget.designs.length; i++) int.parse(widget.designs[i].clothCode??'0'): double.tryParse(widget.designs[i].qty) ?? 0.0,
    // };
    //
    // orderQty = Map<int, double>.from(originalQty);
    //
    // _loadCustomer();

    originalQty = {
      for (final design in widget.designs)
        if (int.tryParse(design.clothCode ?? '') != null)
          int.parse(design.clothCode):
          double.tryParse(design.qty) ?? 0.0,
    };

    // Initially all order quantities are 0
    orderQty = {
      for (final key in originalQty.keys)
        key: 0.0,
    };

    _loadCustomer();
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  // void updateQty(Design design, double newQty) {
  //   final stock = double.tryParse(design.qty) ?? 0;
  //
  //   if (newQty <= 0 || stock > newQty) return;
  //
  //   setState(() {
  //     orderQty[int.parse(design.clothCode)] = newQty;
  //   });
  // }
  void updateQty(Design design, double newQty) {
    final clothCode = int.tryParse(design.clothCode ?? '');

    if (clothCode == null) return;

    setState(() {
      orderQty[clothCode] = newQty;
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
        "Qty": (qty.toInt()).toString(),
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
    final isEnabled = hasChanges;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Quantity'),
        // actions: [    IconButton(
        //   icon: const Icon(Icons.shopping_cart),
        //   onPressed: () => AppNavigator.push(AppRoutes.cartScreen),
        // ),],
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

          if (hasChanges) SafeArea(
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
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  design.clothName,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  design.contractorName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                // Don't put Req Qty + Barcode in a Row
                // because they can become wider than the screen.
                Text(
                  "Req. Qty : $stock",
                  style: const TextStyle(
                    fontWeight: FontWeight.w300,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  "Barcode : ${design.barcode}",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          SizedBox(
            width: 100,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: Colors.grey,
                ),
              ),
              child: TextFormField(
                controller: _controllers[index],
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                textAlign: TextAlign.center,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 10,
                  ),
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
                          offset: _controllers[index]!.text.length,
                        );
                  }

                  updateQty(
                    design,
                    newQty,
                  );
                },
              ),
            ),
          )
        ],
      ),
    );
  }
}
