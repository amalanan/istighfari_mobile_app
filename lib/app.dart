import 'package:device_preview_plus/device_preview_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/l10n/app_locale.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'features/OnBoarding/onboarding_screen.dart';
import 'features/Splash/splash_screen.dart';

class IstighfariApp extends StatefulWidget {
  const IstighfariApp({super.key, required this.prefs});

  final SharedPreferences prefs;

  @override
  State<IstighfariApp> createState() => _IstighfariAppState();
}

class _IstighfariAppState extends State<IstighfariApp> {
  static const _onboardingKey = 'onboarding_completed';
  static const _goalKey = 'daily_goal';

  Future<void> _setLanguage(String code) async {
    if (!['ar', 'en', 'tr'].contains(code)) return;

    await AppLocale.instance.setLanguage(code);
  }

  Future<void> _finishOnboarding(BuildContext routeContext, int? goal) async {
    if (goal == null) {
      await widget.prefs.remove(_goalKey);
    } else {
      await widget.prefs.setInt(_goalKey, goal);
    }

    await widget.prefs.setBool(_onboardingKey, true);

    if (!routeContext.mounted) return;

    Navigator.of(routeContext).pushReplacementNamed('/home');
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: AppLocale.instance,
      builder: (context, appLocale, _) {
        return ValueListenableBuilder<ThemeMode>(
          valueListenable: ThemeController.instance,
          builder: (context, themeMode, _) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              useInheritedMediaQuery: true,
              builder: DevicePreview.appBuilder,

              // One source of truth for the app language.
              locale: appLocale,

              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              themeMode: themeMode,

              // Arabic, English and Turkish.
              supportedLocales: AppLocale.supported,

              localizationsDelegates: const [
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],

              routes: {
                '/': (context) => SplashScreen(
                  onDone: () {
                    Navigator.of(context).pushReplacementNamed(
                      widget.prefs.getBool(_onboardingKey) ?? false
                          ? '/home'
                          : '/onboarding',
                    );
                  },
                ),

                '/onboarding': (context) => OnboardingScreen(
                  onLanguage: (code) {
                    _setLanguage(code);
                  },
                  onFinish: (goal) => _finishOnboarding(context, goal),
                ),

                '/home': (context) => const Scaffold(
                  body: Center(child: Text('Istighfari Home')),
                ),
              },
            );
          },
        );
      },
    );
  }
}
