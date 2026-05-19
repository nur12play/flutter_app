import 'package:flutter/material.dart';

class IngredientCard extends StatefulWidget {
  final String name;
  final bool initiallyChecked;
  final bool evenRow;
  final Function(bool)? onChecked;

  const IngredientCard({
    required this.name,
    required this.initiallyChecked,
    required this.evenRow,
    this.onChecked,
    super.key,
  });

  @override
  State<IngredientCard> createState() => _IngredientCardState();
}

class _IngredientCardState extends State<IngredientCard> {
  late bool _isChecked;

  @override
  void initState() {
    super.initState();
    _isChecked = widget.initiallyChecked;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: widget.evenRow ? Colors.grey.shade50 : Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Checkbox(
              value: _isChecked,
              onChanged: (value) {
                setState(() {
                  _isChecked = value ?? false;
                });
                widget.onChecked?.call(_isChecked);
              },
            ),
            const SizedBox(width: 8),
            Text(
              widget.name,
              style: TextStyle(
                fontSize: 16,
                fontWeight: _isChecked ? FontWeight.bold : FontWeight.normal,
                decoration: _isChecked
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
