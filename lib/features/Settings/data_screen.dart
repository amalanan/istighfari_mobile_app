import 'package:flutter/material.dart';
import 'package:istighfari/core/constants/app_sizes.dart';
import 'package:istighfari/core/constants/app_strings.dart';
import 'package:istighfari/core/l10n/app_locale.dart';
import 'package:istighfari/core/storage/local_storage.dart';
import 'package:istighfari/features/Istighfar/common.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:istighfari/core/data/istighfar_store.dart';

class DataScreen extends StatelessWidget {
  const DataScreen({super.key});

  void _say(BuildContext context, String message) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(tr(message))));

  Future<void> _export(BuildContext context) async {
    final json = jsonEncode({
      'version': 1,
      'entries': await IstighfarStore.instance.exportRows(),
      'phrases': Phrases.toJson(),
    });
    await Clipboard.setData(ClipboardData(text: json));
    if (context.mounted) _say(context, AppStrings.copied);
  }

  Future<void> _import(BuildContext context) async {
    var input = '';
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(tr(AppStrings.importData)),
        content: TextField(
            maxLines: 5,
            onChanged: (v) => input = v,
            decoration: InputDecoration(hintText: tr(AppStrings.importHint))),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c), child: Text(tr(AppStrings.cancel))),
          TextButton(onPressed: () => Navigator.pop(c, true), child: Text(tr(AppStrings.save))),
        ],
      ),
    );
    if (ok != true) return;
    try {
      final data = jsonDecode(input) as Map;
      if (data['version'] != 1) throw const FormatException();
      final phrases = Phrases.fromJson(data['phrases'] as List);
      await IstighfarStore.instance.importRows(data['entries'] as List);
      for (final p in phrases) {
        if (!Phrases.all.any((x) => x.id == p.id)) Phrases.all.add(p);
      }
      await Phrases.save();
      if (context.mounted) _say(context, AppStrings.saved);
    } catch (_) {
      if (context.mounted) _say(context, AppStrings.importFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: pageBar(context, AppStrings.dataManagement),
      body: ListView(padding: const EdgeInsets.all(AppSizes.pageMargin), children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.upload_file_outlined),
            title: Text(tr(AppStrings.exportData)),
            onTap: () => _export(context),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.download_outlined),
            title: Text(tr(AppStrings.importData)),
            onTap: () => _import(context),
          ),
        ),
        const SizedBox(height: AppSizes.xxl),
        TextButton.icon(
          style: TextButton.styleFrom(foregroundColor: colors.error),
          icon: const Icon(Icons.delete_forever_outlined),
          label: Text(tr(AppStrings.deleteAll)),
          onPressed: () async {
            if (await confirm(context, AppStrings.deleteAll, AppStrings.delete)) {
              await IstighfarStore.instance.deleteAll();
              await LocalStorage.instance.setString('counter_session', '');
            }
          },
        ),
        Text(tr(AppStrings.deleteAllBody), textAlign: TextAlign.center),
      ]),
    );
  }
}
