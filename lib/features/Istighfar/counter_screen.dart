import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:istighfari/core/constants/app_sizes.dart';
import 'package:istighfari/core/constants/app_strings.dart';
import 'package:istighfari/core/data/istighfar_store.dart';
import 'package:istighfari/core/l10n/app_locale.dart';
import 'package:istighfari/core/storage/local_storage.dart';
import 'common.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  // Stored as "id:count" so an unfinished session survives closing the app.
  static const _key = 'counter_session';
  late String _id;
  int _count = 0;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final parts = (LocalStorage.instance.getString(_key) ?? '').split(':');
    _id = parts.length == 2 ? parts[0] : newId();
    _count = parts.length == 2 ? int.tryParse(parts[1]) ?? 0 : 0;
  }

  void _set(int value) {
    setState(() => _count = value);
    LocalStorage.instance.setString(_key, '$_id:$value');
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await IstighfarStore.instance.save(id: _id, count: _count, date: DateTime.now());
      await LocalStorage.instance.setString(_key, '');
      if (mounted) context.pop();
    } catch (_) {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(tr(AppStrings.saveFailed))));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final idle = _count == 0 || _saving;
    return Scaffold(
      appBar: pageBar(context, AppStrings.counter),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.pageMargin),
          child: Column(children: [
            const Spacer(),
            Text(tr(AppStrings.tapToCount), style: text.bodySmall),
            const SizedBox(height: AppSizes.xl),
            Material(
              color: colors.surfaceContainerLowest,
              shape: CircleBorder(side: BorderSide(color: colors.secondaryContainer, width: 4)),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: _saving || _count >= IstighfarStore.maxCount ? null : () => _set(_count + 1),
                child: SizedBox.square(
                  dimension: 220,
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(Icons.all_inclusive, color: colors.primary),
                    Text('$_count', style: text.displayLarge?.copyWith(fontSize: 48)),
                    Text('أستغفر الله', style: text.bodySmall),
                  ]),
                ),
              ),
            ),
            const Spacer(),
            Row(children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: idle
                      ? null
                      : () async {
                          if (await confirm(context, AppStrings.resetTitle, AppStrings.reset) && mounted) {
                            _set(0);
                          }
                        },
                  icon: const Icon(Icons.refresh),
                  label: Text(tr(AppStrings.reset)),
                ),
              ),
              const SizedBox(width: AppSizes.md),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: idle ? null : _save,
                  icon: const Icon(Icons.save_outlined),
                  label: Text(tr(AppStrings.saveSession)),
                ),
              ),
            ]),
          ]),
        ),
      ),
    );
  }
}
