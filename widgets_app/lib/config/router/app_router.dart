import 'package:go_router/go_router.dart';
import 'package:widgets_app/presentation/screens/buttons/buttons_screen.dart';
import 'package:widgets_app/presentation/screens/cards/card_screen.dart';
import 'package:widgets_app/presentation/screens/home_screen.dart';
import 'package:widgets_app/presentation/screens/progress/progress_screen.dart';
import 'package:widgets_app/presentation/screens/snackbar/snackbar_screen.dart';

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
  ],
);
