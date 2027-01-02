import 'package:flutter/material.dart';
import 'package:istighfari/core/constants/app_sizes.dart';
import 'package:istighfari/core/constants/app_strings.dart';
import 'package:istighfari/core/l10n/app_locale.dart';
import 'package:istighfari/core/data/istighfar_store.dart';
import 'package:go_router/go_router.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});
  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _selected = DateUtils.dateOnly(DateTime.now());
  late DateTime _month = DateTime(_selected.year, _selected.month);

  void _move(int by) => setState(() => _month = DateTime(_month.year, _month.month + by));

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final dates = MaterialLocalizations.of(context);
    final now = DateTime.now();
    final blanks = (_month.weekday + 1) % 7; // Saturday first
    final days = DateUtils.getDaysInMonth(_month.year, _month.month);
    final isCurrent = _month.year == now.year && _month.month == now.month;

    return SafeArea(
      child: ListenableBuilder(
        listenable: IstighfarStore.instance,
        builder: (context, _) {
          final store = IstighfarStore.instance;
          final key = IstighfarStore.key(_selected);
          return ListView(padding: const EdgeInsets.all(AppSizes.pageMargin), children: [
            Text(tr(AppStrings.navCalendar), textAlign: TextAlign.center, style: text.titleLarge),
            Row(children: [
              IconButton(onPressed: () => _move(-1), icon: const Icon(Icons.chevron_left)),
              Expanded(child: Text(dates.formatMonthYear(_month), textAlign: TextAlign.center)),
              IconButton(
                  onPressed: isCurrent ? null : () => _move(1),
                  icon: const Icon(Icons.chevron_right)),
            ]),
            GridView.count(
              crossAxisCount: 7,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                for (final i in [6, 0, 1, 2, 3, 4, 5])
                  Center(child: Text(dates.narrowWeekdays[i], style: text.labelSmall)),
                for (var i = 0; i < blanks; i++) const SizedBox(),
                for (var d = 1; d <= days; d++) _day(DateTime(_month.year, _month.month, d), colors),
              ],
            ),
            const SizedBox(height: AppSizes.md),
            Card(
              child: ListTile(
                title: Text(dates.formatFullDate(_selected), style: text.bodySmall),
                subtitle: Text(AppStrings.istighfarCount(IstighfarStore.sum(store.ofDay(key))),
                    style: text.titleLarge),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push('/calendar/day/$key'),
              ),
            ),
          ]);
        },
      ),
    );
  }

  Widget _day(DateTime day, ColorScheme colors) {
    final future = day.isAfter(DateTime.now());
    final active = IstighfarStore.instance.ofDay(IstighfarStore.key(day)).isNotEmpty;
    final selected = DateUtils.isSameDay(day, _selected);
    return InkResponse(
      onTap: future ? null : () => setState(() => _selected = day),
      child: Container(
        margin: const EdgeInsets.all(AppSizes.xs),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: active ? colors.secondaryContainer : null,
          border: selected ? Border.all(color: colors.primary, width: 2) : null,
        ),
        child: Text('${day.day}',
            style: TextStyle(color: future ? colors.outlineVariant : colors.onSurface)),
      ),
    );
  }
}
