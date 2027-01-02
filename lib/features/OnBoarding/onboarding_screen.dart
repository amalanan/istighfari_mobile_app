
import 'package:flutter/material.dart';

import 'package:istighfari/core/constants/app_assets.dart';
import 'package:istighfari/core/constants/app_sizes.dart';
import 'package:istighfari/core/constants/app_strings.dart';
import 'package:istighfari/core/l10n/app_locale.dart';
import 'package:istighfari/features/OnBoarding/widgets/onboarding_common.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.onLanguage,
    required this.onFinish,
  });

  /// Change and persist the selected language.
  final ValueChanged<String> onLanguage;

  /// Save the daily goal and onboarding completion.
  /// Null means no daily goal.
  final Future<void> Function(int? dailyGoal) onFinish;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pages = PageController();

  int _page = 0;
  int? _goal;
  bool _busy = false;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _go(int page) {
    if (page < 0 || page > 2 || !_pages.hasClients) return;

    _pages.animateToPage(
      page,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _next() async {
    if (_busy) return;

    if (_page < 2) {
      _go(_page + 1);
      return;
    }

    setState(() => _busy = true);

    try {
      await widget.onFinish(_goal);
    } catch (error, stackTrace) {
      debugPrint('Onboarding completion failed: $error');
      debugPrintStack(stackTrace: stackTrace);

      if (mounted) {
        final language =
            Localizations.localeOf(context).languageCode;

        final message = switch (language) {
          'ar' => 'حدث خطأ أثناء الحفظ. حاول مرة أخرى.',
          'tr' => 'Kaydedilirken bir hata oluştu. Tekrar deneyin.',
          _ => 'Something went wrong. Please try again.',
        };

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message)),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  /// Artwork contains Arabic text, so use it only in Arabic light mode.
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

  Widget _content(
      Widget art,
      String title,
      String body, [
        Widget? extra,
      ]) {
    final theme = Theme.of(context);

    return CenteredScroll(
      children: [
        FractionallySizedBox(
          widthFactor: .85,
          child: art,
        ),
        const SizedBox(height: AppSizes.xl),
        Text(
          title,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineLarge,
        ),
        const SizedBox(height: AppSizes.sm),
        Text(
          body,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        if (extra != null) ...[
          const SizedBox(height: AppSizes.md),
          extra,
        ],
      ],
    );
  }

  Widget _info(IconData icon, String label) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.only(top: AppSizes.sm),
      padding: const EdgeInsets.all(AppSizes.sm),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      ),
      child: Row(
        children: [
          Icon(icon, color: colors.primary),
          const SizedBox(width: AppSizes.sm),
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }

  Widget _goalCard() {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(AppSizes.md),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLowest,
        border: Border.all(
          color: theme.colorScheme.outlineVariant,
        ),
        borderRadius: BorderRadius.circular(AppSizes.radiusXl),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  tr(AppStrings.gentleGoal),
                  style: theme.textTheme.titleSmall,
                ),
              ),
              Text(
                tr(AppStrings.optional),
                style: theme.textTheme.labelSmall,
              ),
            ],
          ),

          _info(
            Icons.spa_outlined,
            tr(AppStrings.noStreaks),
          ),

          _info(
            Icons.pause_circle_outline,
            tr(AppStrings.changeAnytime),
          ),

       //   const SizedBox(height: AppSizes.md),

          // Wrap(
          //   spacing: AppSizes.sm,
          //   runSpacing: AppSizes.sm,
          //   alignment: WrapAlignment.center,
          //   children: [
          //     for (final goal in [null, 100, 500, 1000])
          //       ChoiceChip(
          //         label: Text(
          //           goal?.toString() ?? tr(AppStrings.noGoal),
          //           textDirection: TextDirection.ltr,
          //         ),
          //         selected: _goal == goal,
          //         showCheckmark: false,
          //         onSelected: _busy
          //             ? null
          //             : (_) => setState(() => _goal = goal),
          //       ),
          //   ],
          // ),
        ],
      ),
    );
  }

  Widget _language(String code, String label) {
    final selected =
        Localizations.localeOf(context).languageCode == code;

    return Expanded(
      child: selected
          ? ElevatedButton(
        onPressed: () => widget.onLanguage(code),
        child: Text(label),
      )
          : OutlinedButton(
        onPressed: () => widget.onLanguage(code),
        child: Text(label),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return PopScope(
      canPop: _page == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _page > 0) {
          _go(_page - 1);
        }
      },
      child: BotanicalScaffold(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.pageMargin,
          ),
          child: Column(
            children: [
              // Top navigation
              SizedBox(
                height: 56,
                child: Row(
                  children: [
                    if (_page > 0)
                      IconButton.outlined(
                        tooltip: tr(AppStrings.back),
                        onPressed: _busy
                            ? null
                            : () => _go(_page - 1),
                        icon: const Icon(Icons.arrow_back),
                      ),

                    const Spacer(),

                    if (_page < 2)
                      TextButton(
                        onPressed: _busy ? null : () => _go(2),
                        child: Text(tr(AppStrings.skip)),
                      )
                    else
                      Text(
                        tr(AppStrings.completelyOptional),
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                  ],
                ),
              ),

              // Onboarding pages
              Expanded(
                child: PageView(
                  controller: _pages,
                  physics: _busy
                      ? const NeverScrollableScrollPhysics()
                      : const BouncingScrollPhysics(),
                  onPageChanged: (page) {
                    setState(() => _page = page);
                  },
                  children: [
                    // Page 1: Welcome and language
                    _content(
                      const AppLogo(),
                      tr(AppStrings.welcomeTitle),
                      tr(AppStrings.welcomeBody),
                      SizedBox(
                        width: 340,
                        child: Column(
                          children: [
                            Text(
                              tr(AppStrings.chooseLanguage),
                              style: Theme.of(context)
                                  .textTheme
                                  .labelMedium,
                            ),
                            const SizedBox(height: AppSizes.sm),
                            Row(
                              children: [
                                _language('ar', 'العربية'),
                                const SizedBox(width: AppSizes.sm),
                                _language('en', 'English'),
                                const SizedBox(width: AppSizes.sm),
                                _language('tr', 'Türkçe'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Page 2: Manual tracking
                    _content(
                      _useArtwork
                          ? Image.asset(AppAssets.manualTracking)
                          : _card([
                        const AppLogo(width: 80),
                        const SizedBox(height: AppSizes.md),
                        Wrap(
                          spacing: AppSizes.sm,
                          children: [
                            for (final number in [
                              '+100',
                              '+500',
                              '+1,000',
                            ])
                              Chip(
                                label: Text(
                                  number,
                                  textDirection: TextDirection.ltr,
                                ),
                              ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(tr(AppStrings.anyNumber)),
                        ),
                      ]),
                      tr(AppStrings.trackingTitle),
                      tr(AppStrings.trackingBody),
                    ),

                    // Page 3: Optional daily goal
                    _content(
                      _goalCard(),
                      tr(AppStrings.goalsTitle),
                      tr(AppStrings.goalsBody),
                    ),
                  ],
                ),
              ),

              // Page indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < 3; i++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.all(AppSizes.xs),
                      width: i == _page ? 20 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: i == _page
                            ? colors.primary
                            : colors.outlineVariant,
                        borderRadius: BorderRadius.circular(
                          AppSizes.radiusFull,
                        ),
                      ),
                    ),
                ],
              ),

              const SizedBox(height: AppSizes.md),

              // Main action
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _busy ? null : _next,
                  child: _busy
                      ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                    ),
                  )
                      : Text(
                    _page == 2
                        ? tr(AppStrings.getStarted)
                        : tr(AppStrings.next),
                  ),
                ),
              ),

              const SizedBox(height: AppSizes.md),
            ],
          ),
        ),
      ),
    );
  }
}
