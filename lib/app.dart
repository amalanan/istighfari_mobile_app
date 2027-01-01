
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:device_preview_plus/device_preview_plus.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';

import 'features/OnBoarding/onboarding_screen.dart';
import 'features/Splash/splash_screen.dart';

class IstighfariApp extends StatefulWidget {
  const IstighfariApp({
    super.key,
    required this.prefs,
  });

  final SharedPreferences prefs;

  @override
  State<IstighfariApp> createState() => _IstighfariAppState();
}

class _IstighfariAppState extends State<IstighfariApp> {
  static const _languageKey = 'language';
  static const _onboardingKey = 'onboarding_completed';
  static const _goalKey = 'daily_goal';
  late Locale? _locale;

  @override
  void initState() {
    super.initState();

    final savedLanguage =
    widget.prefs.getString(_languageKey);

    _locale = savedLanguage == null
        ? null
        : Locale(savedLanguage);
  }

  // Change and save app language.
  Future<void> _setLanguage(String code) async {
    if (code != 'ar' && code != 'en') return;

    setState(() {
      _locale = Locale(code);
    });

    await widget.prefs.setString(_languageKey, code);
  }

  // Save onboarding data and navigate to Home.
  Future<void> _finishOnboarding(
      BuildContext routeContext,
      int? goal,
      ) async {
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
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.instance,
      builder: (context, themeMode, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,

          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: themeMode,

          // Device Preview
          useInheritedMediaQuery: true,
          builder: DevicePreview.appBuilder,

          // Localization
          locale: DevicePreview.locale(context) ?? _locale,

          supportedLocales: const [
            Locale('ar'),
            Locale('en'),
          ],

          localizationsDelegates:
          GlobalMaterialLocalizations.delegates,

          // Keep your existing routes here.

          // Named routes (current project stage)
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
              onLanguage: _setLanguage,
              onFinish: (goal) =>
                  _finishOnboarding(context, goal),
            ),

            // Temporary Home until HomeDashboard is implemented.
            '/home': (context) => const Scaffold(
              body: Center(
                child: Text('Istighfari Home'),
              ),
            ),
          },
        );
      },
    );
  }
}
