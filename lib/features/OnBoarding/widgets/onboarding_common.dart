import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_assets.dart';

/// Picks Arabic or English. Move these into your localization files if you have them.
String tr(BuildContext context, String ar, String en) =>
    Localizations.localeOf(context).languageCode == 'ar' ? ar : en;

class BotanicalScaffold extends StatelessWidget {
  const BotanicalScaffold({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: Stack(children: [
        Positioned.fill(
          child: SvgPicture.asset(dark ? AppAssets.botanicalDark : AppAssets.botanicalLight,
              fit: BoxFit.cover),
        ),
        SafeArea(child: child),
      ]),
    );
  }
}

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.width = 150});
  final double width;

  @override
  Widget build(BuildContext context) => Image.asset(
        Theme.of(context).brightness == Brightness.dark
            ? AppAssets.logoArabicDarkTransparent
            : AppAssets.logoArabicLightTransparent,
        width: width,
      );
}

/// Centers its children and scrolls when the screen or font scale needs it.
class CenteredScroll extends StatelessWidget {
  const CenteredScroll({super.key, required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (_, box) => SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: box.maxHeight),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: children),
          ),
        ),
      );
}
