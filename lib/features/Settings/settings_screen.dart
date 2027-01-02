import 'package:flutter/material.dart';
import 'package:istighfari/core/constants/app_sizes.dart';
import 'package:istighfari/core/constants/app_strings.dart';
import 'package:istighfari/core/l10n/app_locale.dart';
import 'package:istighfari/core/data/istighfar_store.dart';
import 'package:go_router/go_router.dart';
import 'package:istighfari/core/storage/local_storage.dart';
import 'package:istighfari/core/theme/theme_controller.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  static const _languages = {'ar': 'العربية', 'en': 'English', 'tr': 'Türkçe'};

  Future<void> _editGoal(String key, String title) async {
    var input = LocalStorage.instance.getString(key) ?? '';
    final result = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(tr(title)),
        content: TextFormField(
          initialValue: input,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(hintText: tr(AppStrings.noGoal)),
          onChanged: (v) => input = v.trim(),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c), child: Text(tr(AppStrings.cancel))),
          TextButton(onPressed: () => Navigator.pop(c, input), child: Text(tr(AppStrings.save))),
        ],
      ),
    );
    if (result == null) return;
    final n = int.tryParse(result);
    // Empty or zero disables the goal.
    await LocalStorage.instance.setString(key, n != null && n > 0 ? '$n' : '');
    IstighfarStore.instance.refresh();
    if (mounted) setState(() {});
  }

  Widget _goal(IconData icon, String key, String title) {
    final value = LocalStorage.instance.getString(key) ?? '';
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(tr(title)),
        trailing: Text(value.isEmpty ? tr(AppStrings.noGoal) : value),
        onTap: () => _editGoal(key, title),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SafeArea(
      child: ListView(padding: const EdgeInsets.all(AppSizes.pageMargin), children: [
        Text(tr(AppStrings.navSettings), style: text.headlineSmall),
        const SizedBox(height: AppSizes.md),
        Card(
          child: ListTile(
            leading: const Icon(Icons.language),
            title: Text(tr(AppStrings.language)),
            trailing: PopupMenuButton<String>(
              onSelected: AppLocale.instance.setLanguage,
              itemBuilder: (_) => [
                for (final l in _languages.entries)
                  PopupMenuItem(value: l.key, child: Text(l.value)),
              ],
              child: Text(_languages[AppLocale.languageCode] ?? 'English'),
            ),
          ),
        ),
        Card(
          child: SwitchListTile(
            secondary: const Icon(Icons.dark_mode_outlined),
            title: Text(tr(AppStrings.darkMode)),
            value: Theme.of(context).brightness == Brightness.dark,
            onChanged: (on) =>
                ThemeController.instance.setMode(on ? ThemeMode.dark : ThemeMode.light),
          ),
        ),
        const SizedBox(height: AppSizes.md),
        Text(tr(AppStrings.goalsSection), style: text.bodySmall),
        _goal(Icons.track_changes, 'daily_goal', AppStrings.dailyGoal),
        _goal(Icons.event_note_outlined, 'monthly_goal', AppStrings.monthlyGoal),
        const SizedBox(height: AppSizes.md),
        for (final (icon, title, path) in [
          (Icons.format_quote, AppStrings.phrases, '/settings/phrases'),
          (Icons.notifications_outlined, AppStrings.reminders, '/settings/reminders'),
          (Icons.storage_outlined, AppStrings.dataManagement, '/settings/data'),
        ])
          Card(
            child: ListTile(
              leading: Icon(icon),
              title: Text(tr(title)),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push(path),
            ),
          ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text(tr(AppStrings.about)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/about'),
          ),
        ),
      ]),
    );
  }
}
