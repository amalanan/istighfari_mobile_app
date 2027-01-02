
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:istighfari/core/constants/app_assets.dart';

/// Shared background for app screens.
class BotanicalScaffold extends StatelessWidget {
  const BotanicalScaffold({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: SvgPicture.asset(
              dark
                  ? AppAssets.botanicalDark
                  : AppAssets.botanicalLight,
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(child: child),
        ],
      ),
    );
  }
}

/// App logo with automatic light/dark asset selection.
class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key,
    this.width = 150,
  });

  final double width;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Image.asset(
      dark
          ? AppAssets.logoArabicDarkTransparent
          : AppAssets.logoArabicLightTransparent,
      width: width,
    );
  }
}

/// Centers content and allows scrolling when needed.
class CenteredScroll extends StatelessWidget {
  const CenteredScroll({
    super.key,
    required this.children,
  });

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: constraints.maxHeight,
            ),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: children,
              ),
            ),
          ),
        );
      },
    );
  }
}
