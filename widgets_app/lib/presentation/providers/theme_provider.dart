
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:widgets_app/config/theme/app_theme.dart';


final isDarkModeProvider = StateProvider(
  (ref) => false
);

// Listado de colores inmutable
final colorListProvider = Provider(
  (ref) => colorList
);

final selectedColorProvider = StateProvider(
  (ref) => 0
);

// Objeto de tipo AppTheme (custom)
final themeNotifierProvider = StateNotifierProvider<ThemeNotifier, AppTheme>(
  // Regresa la primera instancia generada 
  (ref) => ThemeNotifier()
);

// Puede llamarse controller o notifier
class ThemeNotifier extends StateNotifier<AppTheme> {
  
  // Crea la primera instancia de AppTheme
  // este es mi primer estado 
  ThemeNotifier(): super( 
    AppTheme(
      selectedColor: 0
    ) 
  );

  // El state dentro de esta clase es un AppTheme

  void toggleDarkmode() {
    state = state.copyWith(
      isDarkMode: !state.isDarkmode
    );
  }

  void changeColorIndex( int colorIndex ) {
    state = state.copyWith(
      selectedColor: colorIndex
    );
  }

}