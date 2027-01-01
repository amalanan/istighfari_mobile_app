import 'package:flutter/material.dart';

import '../../../../core/constants/app_sizes.dart';
import '../OnBoarding/widgets/onboarding_common.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, required this.onDone});

  /// Route to onboarding or home here, depending on the saved flag.
  final VoidCallback onDone;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 5000), () {
      if (mounted) widget.onDone();
    });
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final muted = text.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant);
    return BotanicalScaffold(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.pageMargin),
        child: Column(children: [
          Expanded(
            child: CenteredScroll(children: [
              const AppLogo(),
              const SizedBox(height: AppSizes.md),
              Text('استغفاري', style: text.headlineLarge),
              Text('Istighfari', style: text.titleMedium),
              const SizedBox(height: AppSizes.md),
              Text(
                tr(context, 'مساحة هادئة لتسجيل استغفارك اليومي دون ضغط',
                    'A calm space to record your daily Istighfar, without pressure'),
                textAlign: TextAlign.center,
                style: muted,
              ),
            ]),
          ),
          const SizedBox(width: 40, child: LinearProgressIndicator(minHeight: 3)),
          const SizedBox(height: AppSizes.sm),
          Text(tr(context, 'يعمل بدون إنترنت • خصوصية تامة', 'Works offline • Fully private'),
              style: muted),
        ]),
      ),
    );
  }
}
