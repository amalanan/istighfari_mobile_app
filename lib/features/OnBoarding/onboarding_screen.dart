import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:istighfari/features/OnBoarding/widgets/onboarding_common.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_sizes.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.onLanguage, required this.onFinish});

  /// Change the app locale and persist it.
  final ValueChanged<String> onLanguage;

  /// Persist the goal (null = disabled) and completion, then open Home.
  final Future<void> Function(int? dailyGoal) onFinish;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pages = PageController();
  int _page = 0;
  int? _goal;
  bool _busy = false;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _go(int page) => _pages.animateToPage(page,
      duration: const Duration(milliseconds: 250), curve: Curves.easeInOut);

  Future<void> _next() async {
    if (_page < 2) return _go(_page + 1);
    setState(() => _busy = true);
    try {
      await widget.onFinish(_goal);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// The supplied artwork has Arabic light-mode text baked in.
  bool get _useArtwork =>
      Theme.of(context).brightness == Brightness.light &&
      Localizations.localeOf(context).languageCode == 'ar';

  Widget _card(List<Widget> children) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.lg),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        border: Border.all(color: colors.outlineVariant),
        borderRadius: BorderRadius.circular(AppSizes.radiusXl),
      ),
      child: Column(children: children),
    );
  }

  Widget _content(Widget art, String title, String body, [Widget? extra]) {
    final theme = Theme.of(context);
    return CenteredScroll(children: [
      art,
      const SizedBox(height: AppSizes.xl),
      Text(title, textAlign: TextAlign.center, style: theme.textTheme.headlineMedium),
      const SizedBox(height: AppSizes.sm),
      Text(body,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
      if (extra != null) ...[const SizedBox(height: AppSizes.md), extra],
    ]);
  }

  Widget _language(String code, String label) {
    final selected = Localizations.localeOf(context).languageCode == code;
    void tap() => widget.onLanguage(code);
    return Expanded(
      child: selected
          ? ElevatedButton(onPressed: tap, child: Text(label))
          : OutlinedButton(onPressed: tap, child: Text(label)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return PopScope(
      canPop: _page == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _go(_page - 1);
      },
      child: BotanicalScaffold(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.pageMargin),
          child: Column(children: [
            SizedBox(
              height: 56,
              child: Row(children: [
                if (_page > 0)
                  IconButton.outlined(
                      tooltip: tr(context, 'رجوع', 'Back'),
                      onPressed: () => _go(_page - 1),
                      icon: const Icon(Icons.arrow_back)),
                const Spacer(),
                if (_page < 2)
                  TextButton(onPressed: () => _go(2), child: Text(tr(context, 'تخطي', 'Skip')))
                else
                  Text(tr(context, 'اختياري بالكامل', 'Completely optional'),
                      style: Theme.of(context).textTheme.labelSmall),
              ]),
            ),
            Expanded(
              child: PageView(
                controller: _pages,
                onPageChanged: (p) => setState(() => _page = p),
                children: [
                  _content(
                    const AppLogo(),
                    tr(context, 'مرحباً بك في استغفاري', 'Welcome to Istighfari'),
                    tr(context,
                        'سجّل استغفارك وتتبّع ما أنجزته، بخطوات بسيطة تساعدك على الاستمرار بهدوء.',
                        'Record your Istighfar and follow your progress in simple steps that help you continue calmly.'),
                    SizedBox(
                      width: 260,
                      child: Row(children: [
                        _language('ar', 'العربية'),
                        const SizedBox(width: AppSizes.sm),
                        _language('en', 'English'),
                      ]),
                    ),
                  ),
                  _content(
                    _useArtwork
                        ? Image.asset(AppAssets.manualTracking)
                        : _card([
                            const AppLogo(width: 80),
                            const SizedBox(height: AppSizes.md),
                            Wrap(spacing: AppSizes.sm, children: [
                              for (final n in ['+100', '+500', '+1,000'])
                                Chip(label: Text(n, textDirection: TextDirection.ltr)),
                            ]),
                            Text(tr(context, 'أي عدد تذكره، في أي وقت', 'Any number, at any time')),
                          ]),
                    tr(context, 'سجّل استغفارك بطمأنينة', 'Record your Istighfar with ease'),
                    tr(context,
                        'استخدم أصابعك أو المسبحة أو العداد، ثم سجّل العدد في التطبيق بسهولة، دون أن تحتاج للعدّ من جديد.',
                        'Use your fingers, a Misbaha or a counter, then log the number without counting again.'),
                  ),
                  _content(
                    _useArtwork
                        ? SvgPicture.asset(AppAssets.optionalGoal)
                        : _card([
                            Text(tr(context, 'هدف يومي هادئ', 'A gentle daily goal'),
                                style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: AppSizes.sm),
                            Text(tr(context, 'بلا سلاسل متتالية أو ضغط', 'No streaks or pressure')),
                            Text(tr(context, 'تعديل أو إيقاف في أي وقت', 'Change or stop any time')),
                          ]),
                    tr(context, 'أهداف اختيارية بلا توتر', 'Optional goals, no stress'),
                    tr(context,
                        'لا توجد سلاسل إلزامية أو تنبيهات مزعجة. يمكنك تحديد هدف يومي يناسبك، أو متابعة استغفارك دون أي هدف.',
                        'No forced streaks or nagging. Set a daily goal that suits you, or continue without one.'),
                    Wrap(
                      spacing: AppSizes.sm,
                      alignment: WrapAlignment.center,
                      children: [
                        for (final g in [null, 100, 500, 1000])
                          ChoiceChip(
                            label: Text(g?.toString() ?? tr(context, 'بدون هدف', 'No goal')),
                            selected: _goal == g,
                            onSelected: (_) => setState(() => _goal = g),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              for (var i = 0; i < 3; i++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.all(AppSizes.xs),
                  width: i == _page ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: i == _page ? colors.primary : colors.outlineVariant,
                    borderRadius: BorderRadius.circular(AppSizes.radiusFull),
                  ),
                ),
            ]),
            const SizedBox(height: AppSizes.md),
            ElevatedButton(
              onPressed: _busy ? null : _next,
              child: Text(_page == 2
                  ? tr(context, 'ابدأ الآن', 'Get Started')
                  : tr(context, 'التالي', 'Next')),
            ),
            const SizedBox(height: AppSizes.md),
          ]),
        ),
      ),
    );
  }
}
