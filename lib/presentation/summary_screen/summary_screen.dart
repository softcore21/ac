import 'package:ac/core/utils/app_export.dart';

class SummaryScreen extends StatelessWidget {
  final List<Design> designs;

  const SummaryScreen({
    super.key,
    required this.designs,
  });

  @override
  Widget build(BuildContext context) {
    final summary = _generateSummary();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Summary"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                vertical: 12,
                horizontal: 16,
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Text(
                      "Cloth",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      "Qty",
                      textAlign: TextAlign.end,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            Expanded(
              child: ListView.separated(
                itemCount: summary.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (_, index) {
                  final item = summary[index];

                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 8,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Text(
                            item.clothName,
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            item.totalQty.toString(),
                            textAlign: TextAlign.end,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Expanded(
                    flex: 3,
                    child: Text(
                      "Grand Total",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      summary
                          .fold<int>(
                        0,
                            (sum, e) => sum + e.totalQty,
                      )
                          .toString(),
                      textAlign: TextAlign.end,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  List<SummaryModel> _generateSummary() {
    final Map<String, int> map = {};

    for (final design in designs) {
      final qty = int.tryParse(design.qty) ?? 0;

      map.update(
        design.clothName,
            (value) => value + qty,
        ifAbsent: () => qty,
      );
    }

    return map.entries
        .map(
          (e) => SummaryModel(
        clothName: e.key,
        totalQty: e.value,
      ),
    )
        .toList()
      ..sort((a, b) => a.clothName.compareTo(b.clothName));
  }
}

class SummaryModel {
  final String clothName;
  final int totalQty;

  SummaryModel({
    required this.clothName,
    required this.totalQty,
  });
}