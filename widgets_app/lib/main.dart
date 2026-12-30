import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widgets_app/config/router/app_router.dart';
import 'package:widgets_app/config/theme/app_theme.dart';
import 'package:widgets_app/presentation/providers/theme_provider.dart';
import 'package:widgets_app/presentation/screens/buttons/buttons_screen.dart';
import 'package:widgets_app/presentation/screens/cards/card_screen.dart';
import 'package:widgets_app/presentation/screens/home_screen.dart';

void main() {
  runApp(
    ProviderScope(
      child: const MainApp()
    )
  );
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    // Usando stateProvider
    // final isDarkMode = ref.watch(
    //   isDarkModeProvider
    // );
    // final selectedColor = ref.watch(
    //   selectedColorProvider
    // );

    // Usando stateNotifier
    final AppTheme appTheme = ref.watch(
      themeNotifierProvider
    );

    return MaterialApp.router(
      theme: appTheme.getTheme(),
      routerConfig: appRouter,
    );
  }
}
