import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class MultiSelectDialog<T> extends StatefulWidget {
  final String title;
  final List<T> items;
  final List<String> initialSelectedIds;
  final String Function(T) labelBuilder;
  final String Function(T) idBuilder;

  const MultiSelectDialog({
    super.key,
    required this.title,
    required this.items,
    required this.initialSelectedIds,
    required this.labelBuilder,
    required this.idBuilder,
  });

  @override
  State<MultiSelectDialog<T>> createState() => _MultiSelectDialogState<T>();
}

class _MultiSelectDialogState<T> extends State<MultiSelectDialog<T>> {
  late List<String> _selectedIds;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _selectedIds = List.from(widget.initialSelectedIds);
  }

  @override
  Widget build(BuildContext context) {
    final filteredItems = widget.items.where((item) {
      final label = widget.labelBuilder(item).toLowerCase();
      return label.contains(_searchQuery.toLowerCase());
    }).toList();

    return AlertDialog(
      title: Text(widget.title, style: const TextStyle(color: AppColors.forestGreen)),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Search...',
                prefixIcon: const Icon(Icons.search, color: AppColors.botanicalGreen),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onChanged: (value) => setState(() => _searchQuery = value),
            ),
            const SizedBox(height: 16),
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: filteredItems.length,
                itemBuilder: (context, index) {
                  final item = filteredItems[index];
                  final id = widget.idBuilder(item);
                  final isSelected = _selectedIds.contains(id);

                  return CheckboxListTile(
                    title: Text(widget.labelBuilder(item)),
                    value: isSelected,
                    activeColor: AppColors.botanicalGreen,
                    onChanged: (checked) {
                      setState(() {
                        if (checked!) {
                          _selectedIds.add(id);
                        } else {
                          _selectedIds.remove(id);
                        }
                      });
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, _selectedIds),
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.botanicalGreen),
          child: const Text('Confirm', style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}
