
import 'dart:async';

import 'package:flutter/material.dart';

import 'package:istighfari/core/constants/app_sizes.dart';
import 'package:istighfari/core/constants/app_strings.dart';
import 'package:istighfari/core/l10n/app_locale.dart';
import 'package:istighfari/features/OnBoarding/widgets/onboarding_common.dart' hide tr;

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.onDone,
  });

  /// Navigate to onboarding or home,
  /// depending on the saved onboarding state.
  final VoidCallback onDone;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _timer = Timer(
      const Duration(milliseconds: 5000),
          () {
        if (mounted) {
          widget.onDone();
        }
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = theme.textTheme;

    final muted = text.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return BotanicalScaffold(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.pageMargin),
        child: Column(
          children: [
            Expanded(
              child: CenteredScroll(
                children: [
                  const AppLogo(),

                  const SizedBox(height: AppSizes.md),

                  Text(
                    'استغفاري',
                    style: text.headlineLarge,
                  ),

                  Text(
                    'Istighfari',
                    style: text.titleMedium,
                  ),

                  const SizedBox(height: AppSizes.md),

                  Text(
                    tr(AppStrings.tagline),
                    textAlign: TextAlign.center,
                    style: muted,
                  ),
                ],
              ),
            ),

            const SizedBox(
              width: 40,
              child: LinearProgressIndicator(
                minHeight: 3,
              ),
            ),

            const SizedBox(height: AppSizes.sm),

            Text(
              tr(AppStrings.offlinePrivate),
              textAlign: TextAlign.center,
              style: muted,
            ),
          ],
        ),
      ),
    );
  }
}
