import 'package:flutter/material.dart';
import 'package:istighfari/core/constants/app_sizes.dart';
import 'package:istighfari/core/constants/app_strings.dart';
import 'package:istighfari/core/l10n/app_locale.dart';
import 'package:istighfari/features/Istighfar/common.dart';
import 'package:istighfari/features/OnBoarding/widgets/onboarding_common.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: pageBar(context, AppStrings.about),
      body: ListView(padding: const EdgeInsets.all(AppSizes.xl), children: [
        const Center(child: AppLogo(width: 110)),
        const SizedBox(height: AppSizes.md),
        Text('استغفاري – Istighfari', textAlign: TextAlign.center, style: text.titleLarge),
        Text(AppStrings.versionLabel('1.0.0'), textAlign: TextAlign.center, style: text.labelSmall),
        const SizedBox(height: AppSizes.md),
        Text(tr(AppStrings.aboutBody), textAlign: TextAlign.center),
        const SizedBox(height: AppSizes.xl),
        Card(
          child: ListTile(
            leading: const Icon(Icons.lock_outline),
            title: Text(tr(AppStrings.privacyPolicy), style: text.titleSmall),
            subtitle: Text(tr(AppStrings.privacyBody)),
          ),
        ),
      ]),
    );
  }
}
