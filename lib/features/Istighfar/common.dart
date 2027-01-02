import 'package:flutter/material.dart';
import 'package:istighfari/core/constants/app_strings.dart';
import 'package:istighfari/core/l10n/app_locale.dart';

AppBar pageBar(BuildContext context, String title) => AppBar(
      centerTitle: true,
      automaticallyImplyLeading: false,
      leading: Center(
        child: IconButton.outlined(
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      title: Text(tr(title)),
    );

Future<bool> confirm(BuildContext context, String title, String action) async =>
    await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(title: Text(tr(title)), actions: [
        TextButton(onPressed: () => Navigator.pop(c, false), child: Text(tr(AppStrings.cancel))),
        TextButton(onPressed: () => Navigator.pop(c, true), child: Text(tr(action))),
      ]),
    ) ??
    false;

String newId() => DateTime.now().microsecondsSinceEpoch.toString();
