import 'package:flutter/material.dart';
import 'package:istighfari/core/constants/app_sizes.dart';
import 'package:istighfari/core/constants/app_strings.dart';
import 'package:istighfari/core/l10n/app_locale.dart';
import 'package:istighfari/core/storage/local_storage.dart';
import 'package:istighfari/features/Istighfar/common.dart';
import 'package:istighfari/core/data/reminder_service.dart';

class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});
  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  bool _on = LocalStorage.instance.getString('reminders_on') == 'true';
  final List<int> _times = [
    for (final s in (LocalStorage.instance.getString('reminder_times') ?? '').split(','))
      if (int.tryParse(s) != null) int.parse(s),
  ];

  Future<void> _apply() async {
    setState(() => _times.sort());
    await LocalStorage.instance.setString('reminders_on', '$_on');
    await LocalStorage.instance.setString('reminder_times', _times.join(','));
    await ReminderService.schedule(
        _on ? _times : [], tr(AppStrings.appName), tr(AppStrings.reminderBody));
  }

  Future<void> _toggle(bool on) async {
    if (on && !await ReminderService.requestPermission()) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(tr(AppStrings.permissionDenied))));
      }
      return;
    }
    _on = on;
    await _apply();
  }

  Future<void> _add() async {
    final t = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (t == null || !mounted) return;
    final minutes = t.hour * 60 + t.minute;
    if (!_times.contains(minutes)) _times.add(minutes);
    await _apply();
  }

  @override
  Widget build(BuildContext context) {
    final dates = MaterialLocalizations.of(context);
    return Scaffold(
      appBar: pageBar(context, AppStrings.reminders),
      body: ListView(padding: const EdgeInsets.all(AppSizes.pageMargin), children: [
        Card(
          child: SwitchListTile(
            title: Text(tr(AppStrings.enableReminders)),
            value: _on,
            onChanged: _toggle,
          ),
        ),
        for (final m in _times)
          Card(
            child: ListTile(
              title: Text(dates.formatTimeOfDay(TimeOfDay(hour: m ~/ 60, minute: m % 60))),
              trailing: IconButton(
                tooltip: tr(AppStrings.delete),
                icon: const Icon(Icons.delete_outline),
                onPressed: () {
                  _times.remove(m);
                  _apply();
                },
              ),
            ),
          ),
        OutlinedButton.icon(
            onPressed: _add,
            icon: const Icon(Icons.add_alarm),
            label: Text(tr(AppStrings.addReminder))),
      ]),
    );
  }
}
