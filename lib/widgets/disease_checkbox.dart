import 'package:flutter/material.dart';


class DiseaseCheckbox extends StatelessWidget {
  final String disease;
  final int? count;
  final Function(bool?) onToggle;
  final Function(String) onCountChanged;

  const DiseaseCheckbox({
    super.key,
    required this.disease,
    this.count,
    required this.onToggle,
    required this.onCountChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Checkbox(
            value: count != null,
            onChanged: onToggle,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            side: BorderSide(color: theme.colorScheme.primary, width: 1.2),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            visualDensity: VisualDensity.compact,
          ),
        ),
        const SizedBox(width: 8),
        // allow label to take remaining horizontal space so grid items don't overflow
        Expanded(
          child: Text(
            disease,
            style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            softWrap: true,
          ),
        ),
        const SizedBox(width: 4),
        SizedBox(
          width: 40,
          child: TextFormField(
            initialValue: count != null ? count.toString() : '',
            keyboardType: TextInputType.number,
            onChanged: onCountChanged,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall,
            decoration: InputDecoration(
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(7)),
              hintText: '0',
            ),
          ),
        ),
      ],
    );
  }
}
