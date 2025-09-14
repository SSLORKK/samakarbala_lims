import 'package:flutter/material.dart';

/// A clean, elevated section card used throughout the app.
class SectionCard extends StatelessWidget {
  final String title;
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Widget? trailing;
  const SectionCard({super.key, required this.title, required this.child, this.padding = const EdgeInsets.all(16), this.trailing});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(child: Text(title, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700))),
                if (trailing != null) ...[const SizedBox(width: 12), trailing!]
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

/// Responsive two-column layout that gracefully collapses to one column on narrow viewports.
class ResponsiveTwoColumn extends StatelessWidget {
  final Widget left;
  final Widget right;
  final double breakpoint;
  final double gap;
  final int leftFlex;
  final int rightFlex;
  const ResponsiveTwoColumn({super.key, required this.left, required this.right, this.breakpoint = 900, this.gap = 16, this.leftFlex = 1, this.rightFlex = 1});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= breakpoint) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: leftFlex, child: left),
              SizedBox(width: gap),
              Expanded(flex: rightFlex, child: right),
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            left,
            SizedBox(height: gap),
            right,
          ],
        );
      },
    );
  }
}

/// Small reusable chip + numeric input pair.
class ChipWithInput extends StatelessWidget {
  final String label;
  final bool selected;
  final String? value;
  final ValueChanged<bool> onToggle;
  final ValueChanged<String> onChanged;
  const ChipWithInput({super.key, required this.label, required this.selected, required this.value, required this.onToggle, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        FilterChip(
          label: Text(label),
          selected: selected,
          selectedColor: Theme.of(context).colorScheme.primary.withAlpha((0.12 * 255).round()),
          onSelected: onToggle,
          showCheckmark: false,
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 96,
          child: TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Wells',
              hintText: '0',
              isDense: true,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onChanged: onChanged,
            controller: TextEditingController(text: value ?? '')
              ..selection = TextSelection.fromPosition(TextPosition(offset: (value ?? '').length)),
          ),
        ),
      ],
    );
  }
}

/// An interactive selectable tile with a compact numeric field.
class SelectableCountTile extends StatelessWidget {
  final String label;
  final bool selected;
  final String? value;
  final ValueChanged<bool> onToggle;
  final ValueChanged<String> onChanged;
  const SelectableCountTile({super.key, required this.label, required this.selected, required this.value, required this.onToggle, required this.onChanged});

  @override
  Widget build(BuildContext context) {
  final Color borderColor = selected ? Theme.of(context).colorScheme.primary : Colors.grey.shade300;
  final Color bgColor = selected ? Theme.of(context).colorScheme.primary.withAlpha((0.06 * 255).round()) : Colors.white;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => onToggle(!selected),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: 220,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: borderColor),
        boxShadow: selected
          ? [BoxShadow(color: Theme.of(context).colorScheme.primary.withAlpha((0.06 * 255).round()), blurRadius: 8, offset: Offset(0, 2))]
          : [],
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    color: selected ? Theme.of(context).colorScheme.primary : Colors.grey.shade900,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 64,
                height: 34,
                child: TextField(
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: '0',
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 13),
                  onChanged: onChanged,
                  controller: TextEditingController(text: value ?? '')
                    ..selection = TextSelection.fromPosition(
                      TextPosition(offset: (value ?? '').length),
                    ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


