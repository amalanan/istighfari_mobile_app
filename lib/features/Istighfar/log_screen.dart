import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:istighfari/core/constants/app_sizes.dart';
import 'package:istighfari/core/constants/app_strings.dart';
import 'package:istighfari/core/data/istighfar_store.dart';
import 'package:istighfari/core/l10n/app_locale.dart';
import 'common.dart';

class LogScreen extends StatefulWidget {
  const LogScreen({super.key, this.entry, this.date});
  final Entry? entry;
  final DateTime? date;

  @override
  State<LogScreen> createState() => _LogScreenState();
}

class _LogScreenState extends State<LogScreen> {
  late final _id = widget.entry?.id ?? newId();
  late final _amount = TextEditingController(text: widget.entry?.count.toString());
  late String? _phrase = widget.entry != null ? widget.entry!.phraseId : Phrases.defaultId;
  late DateTime _date = widget.entry != null
      ? DateTime.parse(widget.entry!.date)
      : widget.date ?? DateTime.now();
  String? _error;
  bool _saving = false;

  /// Accepts Arabic digits too.
  int? get _value => int.tryParse(_amount.text.trim().replaceAllMapped(
      RegExp('[٠-٩]'), (m) => '${m[0]!.codeUnitAt(0) - 0x660}'));

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final n = _value;
    if (n == null || n < 1 || n > IstighfarStore.maxCount) {
      return setState(() => _error = tr(AppStrings.invalidAmount));
    }
    setState(() => _saving = true);
    try {
      await IstighfarStore.instance.save(
          id: _id, count: n, date: _date, phraseId: _phrase, createdAt: widget.entry?.createdAt);
      if (mounted) context.pop();
    } catch (_) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = tr(AppStrings.saveFailed);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final dates = MaterialLocalizations.of(context);
    return Scaffold(
      appBar: pageBar(context, AppStrings.logIstighfar),
      body: SafeArea(
        child: Column(children: [
          Expanded(
            child: ListView(padding: const EdgeInsets.all(AppSizes.pageMargin), children: [
              const SizedBox(height: AppSizes.sectionSpacing),
              Text(tr(AppStrings.howMany), textAlign: TextAlign.center, style: text.headlineSmall),
              const SizedBox(height: AppSizes.md),
              TextField(
                controller: _amount,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: text.displayLarge,
                decoration: InputDecoration(hintText: '0', errorText: _error),
              ),
              const SizedBox(height: AppSizes.sm),
              Row(children: [
                for (final q in [100, 500, 1000]) ...[
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(padding: EdgeInsets.zero),
                      onPressed: () => _amount.text = '${(_value ?? 0) + q}',
                      child: Text(q == 1000 ? '+1,000' : '+$q', textDirection: TextDirection.ltr),
                    ),
                  ),
                  if (q != 1000) const SizedBox(width: AppSizes.sm),
                ],
              ]),
              const SizedBox(height: AppSizes.md),
              Text(tr(AppStrings.phrase), style: text.bodySmall),
              Wrap(spacing: AppSizes.sm, children: [
                for (final id in [for (final x in Phrases.all) if (!x.archived || x.id == _phrase) x.id, null])
                  ChoiceChip(
                    label: Text(id == null ? tr(AppStrings.noPhrase) : phraseTexts[id]!),
                    selected: _phrase == id,
                    showCheckmark: false,
                    onSelected: (_) => setState(() => _phrase = id),
                  ),
              ]),
              const SizedBox(height: AppSizes.md),
              Text(tr(AppStrings.date), style: text.bodySmall),
              const SizedBox(height: AppSizes.xs),
              OutlinedButton.icon(
                icon: const Icon(Icons.calendar_today_outlined),
                label: Text(dates.formatCompactDate(_date)),
                onPressed: () async {
                  final d = await showDatePicker(
                      context: context,
                      initialDate: _date,
                      firstDate: DateTime(2000),
                      lastDate: DateTime.now());
                  if (d != null && mounted) setState(() => _date = d);
                },
              ),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.pageMargin),
            child: ElevatedButton.icon(
              onPressed: _saving ? null : _save,
              icon: const Icon(Icons.check),
              label: Text(tr(AppStrings.save)),
            ),
          ),
          TextButton.icon(
            onPressed: () => context.pushReplacement('/counter'),
            icon: const Icon(Icons.touch_app_outlined),
            label: Text(tr(AppStrings.orCounter)),
          ),
        ]),
      ),
    );
  }
}
