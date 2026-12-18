import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shop_app/screens/tabs_screen.dart';
import 'package:google_fonts/google_fonts.dart';

final _borderStyle = OutlineInputBorder(
  borderRadius: const BorderRadius.all(Radius.circular(8)),
  borderSide: BorderSide(
    color: const Color(0xFF888888).withValues(alpha: 0.65),
    width: 2,
  ),
);

final _errorBorderStyle = OutlineInputBorder(
  borderRadius: const BorderRadius.all(Radius.circular(8)),
  borderSide: BorderSide(
    color: const Color.fromARGB(255, 224, 58, 58).withValues(alpha: 0.65),
    width: 2,
  ),
);

final theme = ThemeData.dark(useMaterial3: true).copyWith(
  brightness: Brightness.dark,
  appBarTheme: const AppBarTheme(
    iconTheme: IconThemeData(color: Colors.white),
    toolbarHeight: 75,
    backgroundColor: Color(0xFF282424),
    titleTextStyle: TextStyle(
      fontFamily: 'RobotoCondensed',
      fontSize: 36,
      fontWeight: FontWeight.w600,
    ),
  ),
  scaffoldBackgroundColor: const Color(0xFF282424),
  navigationBarTheme: NavigationBarThemeData(
    backgroundColor: const Color(0xFF332D37),
    indicatorColor: const Color.fromARGB(167, 105, 81, 143),
    labelTextStyle: WidgetStateProperty.fromMap({
      WidgetState.selected: GoogleFonts.roboto(
        color: const Color(0xFFEAE7F2),
        fontWeight: FontWeight.w800,
      ),
      WidgetState.any: GoogleFonts.roboto(
        color: const Color(0xFFEAE7F2),
        fontWeight: FontWeight.w400,
      ),
    }),
    iconTheme: const WidgetStateProperty.fromMap({
      WidgetState.any: IconThemeData(color: Color(0xFFEAE7F2)),
    }),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFF3D3D3D),
    border: _borderStyle,
    enabledBorder: _borderStyle,
    focusedBorder: _borderStyle,
    focusedErrorBorder: _errorBorderStyle,
    errorBorder: _errorBorderStyle,
    disabledBorder: _borderStyle,
  ),
);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(MaterialApp(theme: theme, home: const TabsScreen()));
}
