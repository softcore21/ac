import 'package:ac/core/utils/app_export.dart';
import 'package:ac/presentation/cart_screen/widget/cart_item_card.dart';
import 'package:intl/intl.dart';

class DisplayCartScreen extends StatefulWidget {
  const DisplayCartScreen({super.key});

  @override
  State<DisplayCartScreen> createState() => _DisplayCartScreenState();
}

class _DisplayCartScreenState extends State<DisplayCartScreen> {
  final TextEditingController _fromDateController = TextEditingController();
  final TextEditingController _toDateController = TextEditingController();
  bool _isOfflineFilter = false;

  final TextEditingController _clothController = TextEditingController();
  final TextEditingController _lotNoController = TextEditingController();
  Map<String, List<Design>> _groupByLot(List<Design> designs) {
    final Map<String, List<Design>> grouped = {};

    for (final design in designs) {
      grouped.putIfAbsent(design.lotNo, () => []);
      grouped[design.lotNo]!.add(design);
    }

    return grouped;
  }
  List<Design> _filteredDesigns = [];
  @override
  void initState() {
    super.initState();

    final from = DateFormat("dd-MMM-yyyy").format(DateTime.now().subtract(Duration(days: 32)));
    final today = DateFormat("dd-MMM-yyyy").format(DateTime.now());

    _fromDateController.text = from;
    _toDateController.text = today;

    WidgetsBinding.instance.addPostFrameCallback((_) {

      _loadCustomer();

      _loadCart();
    });
  }
  void _loadCustomer() {
    final data = Customer.fromJson(AppPreferences.instance.loginData);
    setState(() {
      customer = data;
    });
  }  Customer? customer;
  Future<void> _loadCart() async {
    context.read<LoadCartViewModel>().loadCart(
      fromDate: _fromDateController.text,
      toDate: _toDateController.text,
      partyCode: customer?.customerCode??'',
    );

    final vm = context.read<LoadCartViewModel>();
    setState(() {
      _filteredDesigns = List.from(vm.designs);
    });
  }
  void _offlineSearch() {
    final vm = context.read<LoadCartViewModel>();

    final cloth = _clothController.text.trim().toLowerCase();
    final lot = _lotNoController.text.trim().toLowerCase();

    setState(() {
      _filteredDesigns = vm.designs.where((item) {
        final clothMatch = cloth.isEmpty ||
            item.clothName.toLowerCase().contains(cloth) ||
            item.clothCode.toLowerCase().contains(cloth);

        final lotMatch =
            lot.isEmpty || item.lotNo.toLowerCase().contains(lot);

        return clothMatch && lotMatch;
      }).toList();
    });
  }
  Future<void> _pickDate(TextEditingController controller) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2023),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      controller.text = DateFormat("dd-MMM-yyyy").format(picked);
    }
  }

  @override
  void dispose() {
    _fromDateController.dispose();
    _toDateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Display Cart"),
        actions: [IconButton(onPressed: (){
          final vm = context.read<LoadCartViewModel>();
          AppNavigator.push(AppRoutes.summaryScreen, arguments: vm.designs);
        }, icon: Icon(Icons.summarize)),
          IconButton(
            icon: Icon(
              _isOfflineFilter
                  ? Icons.calendar_month
                  : Icons.filter_alt,
            ),
            tooltip: _isOfflineFilter
                ? "Date Filter"
                : "Offline Filter",
            onPressed: () {
              setState(() {
                _isOfflineFilter = !_isOfflineFilter;

                _clothController.clear();
                _lotNoController.clear();

                _filteredDesigns =
                    List.from(context.read<LoadCartViewModel>().designs);
              });
            },
          )
        ],
      ),
      body: Column(
        children: [

          /// FILTER
          /*Card(
            margin: const EdgeInsets.all(12),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [

                  Row(
                    children: [

                      Expanded(
                        child: TextField(
                          controller: _fromDateController,
                          readOnly: true,
                          decoration: const InputDecoration(
                            labelText: "From Date",
                            border: OutlineInputBorder(),
                            suffixIcon: Icon(Icons.calendar_today),
                          ),
                          onTap: () => _pickDate(_fromDateController),
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: TextField(
                          controller: _toDateController,
                          readOnly: true,
                          decoration: const InputDecoration(
                            labelText: "To Date",
                            border: OutlineInputBorder(),
                            suffixIcon: Icon(Icons.calendar_today),
                          ),
                          onTap: () => _pickDate(_toDateController),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _loadCart,
                      icon: const Icon(Icons.search),
                      label: const Text("Search"),
                    ),
                  ),
                ],
              ),
            ),
          ),
*/

          Card(
            margin: const EdgeInsets.all(12),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [

                  if (!_isOfflineFilter)
                    Row(
                      children: [

                        Expanded(
                          child: TextField(
                            controller: _fromDateController,
                            readOnly: true,
                            decoration: const InputDecoration(
                              labelText: "From Date",
                              border: OutlineInputBorder(),
                              suffixIcon: Icon(Icons.calendar_today),
                            ),
                            onTap: () => _pickDate(_fromDateController),
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: TextField(
                            controller: _toDateController,
                            readOnly: true,
                            decoration: const InputDecoration(
                              labelText: "To Date",
                              border: OutlineInputBorder(),
                              suffixIcon: Icon(Icons.calendar_today),
                            ),
                            onTap: () => _pickDate(_toDateController),
                          ),
                        ),
                      ],
                    )
                  else
                    Row(
                      children: [

                        Expanded(
                          child: TextField(
                            controller: _clothController,
                            decoration: const InputDecoration(
                              labelText: "Cloth",
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.checkroom),
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: TextField(
                            controller: _lotNoController,
                            decoration: const InputDecoration(
                              labelText: "Lot No",
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.confirmation_number),
                            ),
                          ),
                        ),
                      ],
                    ),

                  const SizedBox(height: 15),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed:
                      _isOfflineFilter ? _offlineSearch : _loadCart,
                      icon: const Icon(Icons.search),
                      label: Text(
                        _isOfflineFilter
                            ? "Filter"
                            : "Search",
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          /// LIST
          Expanded(
            child: Consumer<LoadCartViewModel>(
              builder: (context, vm, child) {

                if (vm.cartLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (vm.error) {
                  return const Center(
                    child: Text("Something went wrong"),
                  );
                }

                if (vm.designs.isEmpty) {
                  return const Center(
                    child: Text("No Cart Found"),
                  );
                }

                final displayList =
                _isOfflineFilter ? _filteredDesigns : vm.designs;

                final grouped = _groupByLot(displayList);
                final lotNos = grouped.keys.toList();

                return ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: lotNos.length,
                  itemBuilder: (_, index) {
                    final lotNo = lotNos[index];
                    final products = grouped[lotNo]!;

                    final totalQty = products.fold<int>(
                      0,
                          (sum, item) => sum + (int.tryParse(item.qty) ?? 0),
                    );

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      elevation: 2,
                      child: ExpansionTile(
                        initiallyExpanded: false,
                        tilePadding: const EdgeInsets.symmetric(horizontal: 16),
                        childrenPadding: const EdgeInsets.only(
                          left: 16,
                          right: 16,
                          bottom: 16,
                        ),
                        title: Text(
                          "Lot No : $lotNo",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        subtitle: Text(
                          "${products.length} Products • Total Qty : $totalQty",
                        ),
                        children: [

                          ...products.map((item) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                _row("Contractor", item.contractorName),

                                const Divider(),

                                _row("Cloth", item.clothName),

                                Row(
                                  children: [
                                    Expanded(
                                      child: _info(
                                        "Quantity",
                                        item.qty,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 10),

                                Row(
                                  children: [
                                    Expanded(
                                      child: _info(
                                        "Created On",
                                        item.createdOn,
                                      ),
                                    ),
                                  ],
                                ),

                                if (item != products.last)
                                  const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 12),
                                    child: Divider(
                                      thickness: 1.5,
                                    ),
                                  ),
                              ],
                            );
                          }).toList(),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
  Widget _row(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  Widget _info(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
      ],
    );
  }
}