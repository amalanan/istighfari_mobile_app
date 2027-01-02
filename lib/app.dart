import 'package:device_preview_plus/device_preview_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/l10n/app_locale.dart';
import 'core/routing/app_router.dart';
import 'core/storage/local_storage.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';

class IstighfariApp extends StatefulWidget {
  const IstighfariApp({super.key, required this.prefs});

  final SharedPreferences prefs;

  @override
  State<IstighfariApp> createState() => _IstighfariAppState();
}

class _IstighfariAppState extends State<IstighfariApp> {
  static const _onboardingKey = 'onboarding_completed';
  static const _goalKey = 'daily_goal';

  /// Created once, so changing language or theme keeps the current screen.
  late final _router = AppRouter.createRouter(
    hasCompletedOnboarding: () async => widget.prefs.getBool(_onboardingKey) ?? false,
    onLanguage: AppLocale.instance.setLanguage,
    onFinish: _finishOnboarding,
  );

  @override
  void initState() {
    super.initState();
    // Older builds saved the goal as an int; the Home screen reads a String.
    final old = widget.prefs.get(_goalKey);
    if (old is int) LocalStorage.instance.setString(_goalKey, '$old');
  }

  Future<void> _finishOnboarding(int? goal) async {
    await LocalStorage.instance.setString(_goalKey, goal?.toString() ?? '');
    await widget.prefs.setBool(_onboardingKey, true);
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([AppLocale.instance, ThemeController.instance]),
      builder: (context, _) => MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: _router,
        builder: DevicePreview.appBuilder,
        locale: AppLocale.instance.value,
        supportedLocales: AppLocale.supported,
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeController.instance.value,
      ),
    );
  }
}