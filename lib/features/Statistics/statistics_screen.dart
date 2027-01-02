import 'package:flutter/material.dart';
import 'package:istighfari/core/constants/app_sizes.dart';
import 'package:istighfari/core/constants/app_strings.dart';
import 'package:istighfari/core/l10n/app_locale.dart';
import 'package:istighfari/core/data/istighfar_store.dart';
import 'package:istighfari/core/storage/local_storage.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});
  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  bool _monthly = true;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return SafeArea(
      child: ListenableBuilder(
        listenable: IstighfarStore.instance,
        builder: (context, _) {
          final now = DateTime.now();
          final elapsed = _monthly ? now.day : (now.weekday + 1) % 7 + 1; // week starts Saturday
          final length = _monthly ? DateUtils.getDaysInMonth(now.year, now.month) : 7;
          final first = DateTime(now.year, now.month, now.day - elapsed + 1);
          final values = [
            for (var i = 0; i < length; i++)
              IstighfarStore.sum(IstighfarStore.instance
                  .ofDay(IstighfarStore.key(DateTime(first.year, first.month, first.day + i))))
          ];
          final total = values.fold(0, (a, b) => a + b);
          final best = values.fold(0, (a, b) => a > b ? a : b);
          final goal = int.tryParse(LocalStorage.instance.getString('monthly_goal') ?? '');

          Widget box(String label, String value) => Expanded(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.sm),
                child: Column(children: [
                  Text(tr(label), style: text.labelSmall),
                  FittedBox(
                      child: Text(value,
                          textDirection: TextDirection.ltr, style: text.titleLarge)),
                ]),
              ),
            ),
          );

          return ListView(padding: const EdgeInsets.all(AppSizes.pageMargin), children: [
            Text(tr(AppStrings.navStatistics), style: text.headlineSmall),
            const SizedBox(height: AppSizes.md),
            SegmentedButton<bool>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(value: false, label: Text(tr(AppStrings.week))),
                ButtonSegment(value: true, label: Text(tr(AppStrings.month))),
              ],
              selected: {_monthly},
              onSelectionChanged: (v) => setState(() => _monthly = v.first),
            ),
            const SizedBox(height: AppSizes.sm),
            Row(children: [
              box(AppStrings.total, '$total'),
              box(AppStrings.dailyAverage, '${(total / elapsed).round()}'),
              box(AppStrings.activeDays, '${values.where((v) => v > 0).length} / $length'),
            ]),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.md),
                child: Column(children: [
                  Text('${tr(AppStrings.highest)}: $best', style: text.labelSmall),
                  const SizedBox(height: AppSizes.sm),
                  SizedBox(
                    height: 120,
                    child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      for (final v in values)
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 1),
                            height: best == 0 ? 2 : 2 + 118 * v / best,
                            decoration: BoxDecoration(
                              color: v == best && v > 0 ? colors.primary : colors.primary.withAlpha(110),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                    ]),
                  ),
                ]),
              ),
            ),
            if (_monthly && goal != null && goal > 0)
              Card(
                child: ListTile(
                  leading: CircularProgressIndicator(value: (total / goal).clamp(0.0, 1.0)),
                  title: Text(tr(AppStrings.goalCompletion), style: text.titleSmall),
                  subtitle: Text('$total / $goal', textDirection: TextDirection.ltr),
                  trailing: Text('${(total * 100 / goal).floor().clamp(0, 100)}%'),
                ),
              ),
          ]);
        },
      ),
    );
  }
}
