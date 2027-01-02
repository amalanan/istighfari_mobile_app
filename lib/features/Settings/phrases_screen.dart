import 'package:flutter/material.dart';
import 'package:istighfari/core/constants/app_sizes.dart';
import 'package:istighfari/core/constants/app_strings.dart';
import 'package:istighfari/core/l10n/app_locale.dart';
import 'package:istighfari/core/storage/local_storage.dart';
import 'package:istighfari/features/Istighfar/common.dart';
import 'package:istighfari/core/data/phrases.dart';

class PhrasesScreen extends StatefulWidget {
  const PhrasesScreen({super.key});
  @override
  State<PhrasesScreen> createState() => _PhrasesScreenState();
}

class _PhrasesScreenState extends State<PhrasesScreen> {
  Future<void> _edit([Phrase? phrase]) async {
    var input = phrase?.text ?? '';
    final result = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(tr(phrase == null ? AppStrings.addPhrase : AppStrings.edit)),
        content: TextFormField(
            initialValue: input, maxLength: 200, onChanged: (v) => input = v),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c), child: Text(tr(AppStrings.cancel))),
          TextButton(onPressed: () => Navigator.pop(c, input.trim()), child: Text(tr(AppStrings.save))),
        ],
      ),
    );
    if (result == null || result.isEmpty) return;
    if (phrase == null) {
      Phrases.all.add(Phrase(newId(), result));
    } else {
      phrase.text = result;
    }
    await _commit();
  }

  Future<void> _commit() async {
    await Phrases.save();
    if (mounted) setState(() {});
  }

  Widget _tile(Phrase p) => Card(
        child: ListTile(
          title: Text(p.text),
          leading: p.archived
              ? null
              : IconButton(
                  tooltip: tr(AppStrings.defaultPhrase),
                  icon: Icon(Phrases.defaultId == p.id ? Icons.star : Icons.star_outline),
                  onPressed: () async {
                    await LocalStorage.instance.setString(
                        'default_phrase', Phrases.defaultId == p.id ? '' : p.id);
                    if (mounted) setState(() {});
                  },
                ),
          trailing: Row(mainAxisSize: MainAxisSize.min, children: [
            if (!p.archived)
              IconButton(icon: const Icon(Icons.edit_outlined), onPressed: () => _edit(p)),
            IconButton(
              icon: Icon(p.archived ? Icons.unarchive_outlined : Icons.archive_outlined),
              onPressed: () {
                p.archived = !p.archived;
                _commit();
              },
            ),
          ]),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final archived = Phrases.all.where((p) => p.archived);
    return Scaffold(
      appBar: pageBar(context, AppStrings.phrases),
      body: ListView(padding: const EdgeInsets.all(AppSizes.pageMargin), children: [
        ElevatedButton.icon(
            onPressed: _edit, icon: const Icon(Icons.add), label: Text(tr(AppStrings.addPhrase))),
        const SizedBox(height: AppSizes.md),
        for (final p in Phrases.all.where((p) => !p.archived)) _tile(p),
        if (archived.isNotEmpty) ...[
          Text(tr(AppStrings.archived)),
          for (final p in archived) _tile(p),
        ],
      ]),
    );
  }
}
