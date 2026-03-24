import 'package:ac/core/utils/app_export.dart';

class SearchSelectionField<T> extends StatefulWidget {
  final T? selectedItem;
  final VoidCallback onClear;
  final void Function(T) onSelectItem;
  final List<T> items;
  final String Function(T) itemLabelBuilder;
  final String label;
  final String? Function(String?)? validator;
  final bool loading;

  const SearchSelectionField({
    super.key,
    this.loading = false,
    required this.selectedItem,
    required this.onClear,
    required this.onSelectItem,
    required this.items,
    required this.itemLabelBuilder,
    required this.label,
    this.validator,
  });

  @override
  State<SearchSelectionField<T>> createState() =>
      _SearchSelectionFieldState<T>();
}

class _SearchSelectionFieldState<T> extends State<SearchSelectionField<T>> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: widget.selectedItem != null
          ? widget.itemLabelBuilder(widget.selectedItem as T)
          : '',
    );
  }

  @override
  void didUpdateWidget(covariant SearchSelectionField<T> oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.selectedItem != oldWidget.selectedItem) {
      _controller.text = widget.selectedItem != null
          ? widget.itemLabelBuilder(widget.selectedItem as T)
          : '';
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      readOnly: true,
      controller: _controller,
      validator: widget.validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        labelText: widget.selectedItem != null ? widget.label : null,
        hintText: widget.label,

        suffixIcon: widget.loading
            ? const CircularProgressIndicator(
                constraints: BoxConstraints(maxHeight: 20, maxWidth: 20),
                padding: EdgeInsets.all(10),
              )
            : widget.selectedItem != null
            ? InkWell(onTap: widget.onClear, child: const Icon(Icons.clear))
            : const Icon(Icons.arrow_drop_down),
        hintStyle: const TextStyle(color: Colors.black),
      ),
      // decoration: InputDecoration(
      //   filled: true,
      //   fillColor: '#FFE9F6'.toColor(), // light pink background
      //   contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      //   enabledBorder: OutlineInputBorder(
      //     borderSide: BorderSide.none,
      //     borderRadius: BorderRadius.circular(20),
      //   ),
      //   focusedBorder: OutlineInputBorder(
      //     borderSide: BorderSide.none,
      //     borderRadius: BorderRadius.circular(20),
      //   ),
      // ),
      cursorColor: Colors.orange,
      onTap: () {
        if (widget.loading) return;
        showSearch(
          context: context,
          delegate: CustomSearchDelegate<T>(
            items: widget.items,
            onItemSelect: (value) {
              widget.onSelectItem(value);
              _controller.text = widget.itemLabelBuilder(value);
            },
            itemLabelBuilder: widget.itemLabelBuilder,
          ),
        );
      },
    );
  }
}

class CustomSearchDelegate<T> extends SearchDelegate {
  final List<T> items;
  final ValueChanged<T> onItemSelect;
  final String Function(T) itemLabelBuilder;

  CustomSearchDelegate({
    required this.items,
    required this.onItemSelect,
    required this.itemLabelBuilder,
  });

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = '';
        },
        icon: const Icon(Icons.clear),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () => close(context, null),
      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final matchQuery = items.where((item) {
      final label = itemLabelBuilder(item).toLowerCase();
      return label.contains(query.toLowerCase());
    }).toList();

    return _buildSuggestionList(matchQuery);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final matchQuery = items.where((item) {
      final label = itemLabelBuilder(item).toLowerCase();
      return label.contains(query.toLowerCase());
    }).toList();

    return _buildSuggestionList(matchQuery);
  }

  Widget _buildSuggestionList(List<T> matches) {
    return ListView.builder(
      itemCount: matches.length,
      itemBuilder: (context, index) {
        final item = matches[index];

        return Column(
          children: [
            ListTile(
              title: Text(itemLabelBuilder(item)),
              onTap: () {
                onItemSelect(item);
                close(context, null);
              },
            ),
            // Add Divider except after the last item
            if (index < matches.length - 1)
              const Divider(height: 1, thickness: 1),
          ],
        );
      },
    );
  }
}
