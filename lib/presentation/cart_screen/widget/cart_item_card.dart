import 'package:ac/core/utils/app_export.dart';

class CartItemCard extends StatelessWidget {
  final Design item;

  const CartItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [


            _row("Contractor", item.contractorName),

            const Divider(),

            _row("Cloth", item.clothName),

            _row("Lot No", item.lotNo),


            const Divider(),

            Row(
              children: [
                Expanded(child: _info("Quantity", item.qty.toString())),
              ],
            ),

            const SizedBox(height: 10),



            Row(
              children: [Expanded(child: _info("Created On", item.createdOn))],
            ),

            const SizedBox(height: 12),
          ],
        ),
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
