import 'package:go_router/go_router.dart';
import 'package:widgets_app/presentation/screens/animated/animated_screen.dart';
import 'package:widgets_app/presentation/screens/app_tutorial/app_tutorial_screen.dart';
import 'package:widgets_app/presentation/screens/buttons/buttons_screen.dart';
import 'package:widgets_app/presentation/screens/cards/card_screen.dart';
import 'package:widgets_app/presentation/screens/counter/counter_screen.dart';
import 'package:widgets_app/presentation/screens/home_screen.dart';
import 'package:widgets_app/presentation/screens/infinite_scroll/infinite_scroll_screen.dart';
import 'package:widgets_app/presentation/screens/progress/progress_screen.dart';
import 'package:widgets_app/presentation/screens/snackbar/snackbar_screen.dart';
import 'package:widgets_app/presentation/screens/theme_changer/theme_changer_screen.dart';
import 'package:widgets_app/presentation/screens/ui_controls/ui_controls_screen.dart';

// GoRouter configuration
final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => HomeScreen(),
      name: HomeScreen.name
    ),
    GoRoute(
      path: '/buttons',
      builder: (context, state) => ButtonsScreen(),
      name: ButtonsScreen.name
    ),
    GoRoute(
      path: '/cards',
      builder: (context, state) => CardsScreen(),
      name: CardsScreen.name
    ),
    GoRoute(
      path: '/progress',
      builder: (context, state) => ProgressScreen(),
      name: ProgressScreen.name
    ),
    GoRoute(
      path: '/snackbars',
      builder: (context, state) => SnackbarScreen(),
      name: SnackbarScreen.name
    ),
    GoRoute(
      path: '/animated',
      builder: (context, state) => AnimatedScreen(),
      name: AnimatedScreen.name
    ),
    GoRoute(
      path: '/ui-controls',
      builder: (context, state) => UiControlsScreen(),
      name: UiControlsScreen.name
    ),
    GoRoute(
      path: '/tutorial',
      builder: (context, state) => AppTutorialScreen(),
      name: AppTutorialScreen.name
    ),
    GoRoute(
      path: '/infinite',
      builder: (context, state) => InfiniteScrollScreen(),
      name: InfiniteScrollScreen.name
    ),
    GoRoute(
      path: '/counter',
      builder: (context, state) => CounterScreen(),
      name: CounterScreen.name
    ),
    GoRoute(
      path: '/theme-changer',
      builder: (context, state) => ThemeChangerScreen(),
      name: ThemeChangerScreen.name
    ),
  ],
);
