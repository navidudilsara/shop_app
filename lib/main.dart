import 'package:flutter/material.dart';
import 'package:shop_app/screens/tabs_screen.dart';
import 'package:google_fonts/google_fonts.dart';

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
);

void main() {
  runApp(MaterialApp(theme: theme, home: const TabsScreen()));
}
