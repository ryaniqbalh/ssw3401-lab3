import 'package:flutter/material.dart';

import '../app_styles.dart';

class PageBody extends StatelessWidget {
  const PageBody({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 920),
      child: SizedBox(width: double.infinity, child: child),
    ),
  );
}

class SectionHeading extends StatelessWidget {
  const SectionHeading(this.title, {super.key, this.onViewAll, this.buttonKey});
  final String title;
  final VoidCallback? onViewAll;
  final Key? buttonKey;

  @override
  Widget build(BuildContext context) => Row(children: [
    Expanded(child: Text(title, style: AppStyles.heading.copyWith(fontSize: 23))),
    if (onViewAll != null)
      TextButton(key: buttonKey, onPressed: onViewAll, child: const Text('View all')),
  ]);
}

class AppTicketTabs extends StatelessWidget {
  const AppTicketTabs({
    super.key, required this.labels, required this.selected, required this.onChanged,
  });
  final List<String> labels;
  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(color: AppStyles.mint, borderRadius: BorderRadius.circular(16)),
    child: Padding(
      padding: const EdgeInsets.all(4),
      child: Row(children: [
        for (var i = 0; i < labels.length; i++)
          Expanded(child: Semantics(selected: i == selected, child: TextButton(
            onPressed: () => onChanged(i),
            style: TextButton.styleFrom(
              backgroundColor: i == selected ? AppStyles.deep : Colors.transparent,
              foregroundColor: i == selected ? Colors.white : AppStyles.deep,
              minimumSize: const Size(0, 44),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(labels[i], textAlign: TextAlign.center),
          ))),
      ]),
    ),
  );
}

class EmptyResults extends StatelessWidget {
  const EmptyResults({super.key, required this.title, required this.hint, required this.onBack});
  final String title, hint;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) => Center(child: Padding(
    padding: const EdgeInsets.all(24),
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      const Icon(Icons.search_off, color: AppStyles.teal, size: 40),
      const SizedBox(height: 12),
      Text(title, style: Theme.of(context).textTheme.titleLarge, textAlign: TextAlign.center),
      const SizedBox(height: 8),
      Text(hint, textAlign: TextAlign.center),
      const SizedBox(height: 12),
      OutlinedButton(onPressed: onBack, child: const Text('Back to search')),
    ]),
  ));
}

class InfoField extends StatelessWidget {
  const InfoField(this.label, this.value, {super.key});
  final String label, value;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(label, style: const TextStyle(color: AppStyles.muted, fontSize: 12)),
      const SizedBox(height: 2),
      Text(value, style: const TextStyle(color: AppStyles.ink, fontWeight: FontWeight.w700)),
    ],
  );
}
