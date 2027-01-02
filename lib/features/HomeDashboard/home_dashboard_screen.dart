import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:istighfari/core/data/istighfar_store.dart';
import 'package:istighfari/core/constants/app_sizes.dart';
import 'package:istighfari/core/constants/app_strings.dart';
import 'package:istighfari/core/l10n/app_locale.dart';
import 'package:istighfari/core/storage/local_storage.dart';
import 'package:istighfari/features/OnBoarding/widgets/onboarding_common.dart';

class RecentEntry {
  const RecentEntry({required this.count, required this.createdAt, this.phrase});
  final int count;
  final DateTime createdAt;
  final String? phrase;
}

class HomeData {
  const HomeData({
    this.todayTotal = 0,
    this.monthTotal = 0,
    this.activeDays = 0,
    this.recent = const [],
  });
  final int todayTotal, monthTotal, activeDays;
  final List<RecentEntry> recent;
}

String _number(int n) =>
    n.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+$)'), (_) => ',');

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({super.key, this.data = const HomeData()});

  /// Pass values from your entries repository.
  final HomeData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final text = theme.textTheme;
    final dates = MaterialLocalizations.of(context);
    final now = DateTime.now();
    final muted = text.bodySmall?.copyWith(color: colors.onSurfaceVariant);
    final goal = int.tryParse(LocalStorage.instance.getString('daily_goal') ?? '');

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSizes.pageMargin),
          children: [
            Row(children: [
              const AppLogo(width: 40),
              const SizedBox(width: AppSizes.sm),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('استغفاري', style: text.titleLarge),
                  Text('Istighfari', style: muted),
                ]),
              ),
              IconButton.outlined(
                tooltip: tr(AppStrings.navSettings),
                onPressed: () => context.go('/settings'),
                icon: const Icon(Icons.settings_outlined),
              ),
            ]),
            const SizedBox(height: AppSizes.md),
            Text(tr(AppStrings.welcome), style: text.headlineMedium),
            Text(dates.formatFullDate(now), style: muted),
            const SizedBox(height: AppSizes.md),
            _today(context, goal),
            const SizedBox(height: AppSizes.md),
            ElevatedButton.icon(
              onPressed: () => context.push('/log-istighfar'),
              icon: const Icon(Icons.edit_outlined),
              label: Text(tr(AppStrings.logIstighfar)),
            ),
            const SizedBox(height: AppSizes.sm),
            _card(
              context,
              onTap: () => context.push('/counter'),
              child: Row(children: [
                CircleAvatar(
                  backgroundColor: colors.secondaryContainer,
                  child: Icon(Icons.touch_app_outlined, color: colors.primary),
                ),
                const SizedBox(width: AppSizes.md),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(tr(AppStrings.counter), style: text.titleSmall),
                    Text(tr(AppStrings.counterSubtitle), style: muted),
                  ]),
                ),
                const Icon(Icons.chevron_right),
              ]),
            ),
            const SizedBox(height: AppSizes.sm),
            Row(children: [
              Expanded(
                child: _stat(context, AppStrings.monthTotal, _number(data.monthTotal),
                    Icons.calendar_month_outlined),
              ),
              const SizedBox(width: AppSizes.md),
              Expanded(
                child: _stat(
                    context,
                    AppStrings.activeDays,
                    '${data.activeDays} / ${DateUtils.getDaysInMonth(now.year, now.month)}',
                    Icons.event_available_outlined),
              ),
            ]),
            const SizedBox(height: AppSizes.md),
            Row(children: [
              Expanded(child: Text(tr(AppStrings.recentActivity), style: text.titleLarge)),
              TextButton(
                  onPressed: () => context.push('/calendar/day/${IstighfarStore.key(now)}'),
                  child: Text(tr(AppStrings.viewAll))),
            ]),
            if (data.recent.isEmpty)
              _card(context, child: Text(tr(AppStrings.noEntries), style: muted)),
            for (final entry in data.recent.take(3)) ...[
              _entry(context, entry),
              const SizedBox(height: AppSizes.sm),
            ],
          ],
        ),
      ),
    );
  }

  Widget _today(BuildContext context, int? goal) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final on = colors.onPrimary;
    final progress =
    goal == null || goal <= 0 ? null : (data.todayTotal / goal).clamp(0.0, 1.0);
    return Container(
      padding: const EdgeInsets.all(AppSizes.lg),
      decoration: BoxDecoration(
        color: colors.primary,
        borderRadius: BorderRadius.circular(AppSizes.radiusXl),
      ),
      child: Column(children: [
        Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(tr(AppStrings.todayTotal), style: text.bodyMedium?.copyWith(color: on)),
              Text(_number(data.todayTotal),
                  style: text.displayLarge?.copyWith(color: on, fontSize: 40)),
            ]),
          ),
          CircleAvatar(
            radius: 24,
            backgroundColor: on.withAlpha(30),
            child: Icon(Icons.spa_outlined, color: on),
          ),
        ]),
        if (progress != null) ...[
          const SizedBox(height: AppSizes.md),
          Row(children: [
            Expanded(
              child: Text(AppStrings.ofDailyGoal(goal!),
                  style: text.bodySmall?.copyWith(color: on)),
            ),
            Text('${(progress * 100).floor()}%', style: text.labelMedium?.copyWith(color: on)),
          ]),
          const SizedBox(height: AppSizes.sm),
          LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            color: on,
            backgroundColor: on.withAlpha(60),
            borderRadius: BorderRadius.circular(AppSizes.radiusFull),
          ),
        ],
      ]),
    );
  }

  Widget _card(BuildContext context, {required Widget child, VoidCallback? onTap}) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.surfaceContainerLowest,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: const EdgeInsets.all(AppSizes.md), child: child),
      ),
    );
  }

  Widget _stat(BuildContext context, String label, String value, IconData icon) {
    final text = Theme.of(context).textTheme;
    return _card(
      context,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Expanded(child: Text(tr(label), style: text.bodySmall)),
          Icon(icon, color: Theme.of(context).colorScheme.primary),
        ]),
        const SizedBox(height: AppSizes.sm),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerEnd,
          child: Text(value, textDirection: TextDirection.ltr, style: text.headlineLarge),
        ),
      ]),
    );
  }

  Widget _entry(BuildContext context, RecentEntry entry) {
    final theme = Theme.of(context);
    final dates = MaterialLocalizations.of(context);
    final days = DateUtils.dateOnly(DateTime.now())
        .difference(DateUtils.dateOnly(entry.createdAt))
        .inHours;
    final day = switch ((days / 24).round()) {
      0 => tr(AppStrings.today),
      1 => tr(AppStrings.yesterday),
      _ => dates.formatMediumDate(entry.createdAt),
    };
    final time = dates.formatTimeOfDay(TimeOfDay.fromDateTime(entry.createdAt));
    return _card(
      context,
      child: Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(AppStrings.istighfarCount(entry.count), style: theme.textTheme.titleSmall),
            Text([if (entry.phrase != null) entry.phrase, '$day $time'].join(' • '),
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          ]),
        ),
        Icon(Icons.check_circle_outline, color: theme.colorScheme.primary),
      ]),
    );
  }
}
