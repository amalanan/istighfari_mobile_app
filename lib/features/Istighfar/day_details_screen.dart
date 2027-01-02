import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:istighfari/core/constants/app_sizes.dart';
import 'package:istighfari/core/constants/app_strings.dart';
import 'package:istighfari/core/data/istighfar_store.dart';
import 'package:istighfari/core/l10n/app_locale.dart';
import 'common.dart';

class DayDetailsScreen extends StatelessWidget {
  const DayDetailsScreen({super.key, required this.day});
  final String day;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final dates = MaterialLocalizations.of(context);
    final store = IstighfarStore.instance;
    final date = DateTime.tryParse(day) ?? DateTime.now();
    return Scaffold(
      appBar: pageBar(context, AppStrings.dayDetails),
      body: ListenableBuilder(
        listenable: store,
        builder: (context, _) {
          final list = store.ofDay(day);
          return ListView(padding: const EdgeInsets.all(AppSizes.pageMargin), children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.lg),
                child: Column(children: [
                  Text(dates.formatFullDate(date), style: text.bodySmall),
                  Text('${IstighfarStore.sum(list)}',
                      style: text.displayLarge?.copyWith(color: colors.primary)),
                  Text(tr(AppStrings.dayTotalCaption), style: text.bodySmall),
                ]),
              ),
            ),
            const SizedBox(height: AppSizes.md),
            Text(tr(AppStrings.entries), style: text.titleLarge),
            if (list.isEmpty) Text(tr(AppStrings.noEntries)),
            for (final e in list)
              Card(
                child: ListTile(
                  title: Text(AppStrings.istighfarCount(e.count), style: text.titleSmall),
                  subtitle: Text(
                      '${phraseTexts[e.phraseId] ?? tr(AppStrings.noPhrase)} • '
                      '${dates.formatTimeOfDay(TimeOfDay.fromDateTime(e.createdAt))}'),
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                    IconButton(
                      tooltip: tr(AppStrings.edit),
                      icon: const Icon(Icons.edit_outlined),
                      onPressed: () => context.push('/log-istighfar', extra: e),
                    ),
                    IconButton(
                      tooltip: tr(AppStrings.delete),
                      icon: Icon(Icons.delete_outline, color: colors.error),
                      onPressed: () async {
                        if (await confirm(context, AppStrings.deleteEntryTitle, AppStrings.delete)) {
                          await store.delete(e.id);
                        }
                      },
                    ),
                  ]),
                ),
              ),
            const SizedBox(height: AppSizes.md),
            ElevatedButton.icon(
              onPressed: () => context.push('/log-istighfar', extra: date),
              icon: const Icon(Icons.add),
              label: Text(tr(AppStrings.addForDay)),
            ),
          ]);
        },
      ),
    );
  }
}
