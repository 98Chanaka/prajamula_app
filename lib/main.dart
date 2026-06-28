import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/login_screen.dart';
import 'screens/welcome_screen.dart';
import 'screens/lookup_screen.dart';
import 'screens/detail_screen.dart';

void main() {
  runApp(const PrajamulaApp());
}

class PrajamulaApp extends StatelessWidget {
  const PrajamulaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prajamula',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0E1216),
        primaryColor: const Color(0xFFD4A857),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFD4A857),
          secondary: Color(0xFFE8C988),
          surface: Color(0xFF171C22),
          onSurface: Color(0xFFF2F4F6),
        ),
        textTheme: GoogleFonts.interTextTheme(
          ThemeData.dark().textTheme,
        ).copyWith(
          displayLarge: GoogleFonts.fraunces(
            fontWeight: FontWeight.w600,
            color: const Color(0xFFF2F4F6),
          ),
          displayMedium: GoogleFonts.fraunces(
            fontWeight: FontWeight.w500,
            color: const Color(0xFFF2F4F6),
          ),
          displaySmall: GoogleFonts.fraunces(
            fontWeight: FontWeight.w400,
            color: const Color(0xFFF2F4F6),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF171C22),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF2A323C)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF2A323C)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFD4A857)),
          ),
          labelStyle: const TextStyle(color: Color(0xFF8A93A0)),
          prefixIconColor: const Color(0xFF8A93A0),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFD4A857),
            foregroundColor: const Color(0xFF1A1606),
            minimumSize: const Size.fromHeight(56),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            textStyle: GoogleFonts.inter(
              fontWeight: FontWeight.w700,
              fontSize: 15.5,
            ),
            elevation: 0,
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFF8A93A0),
            side: const BorderSide(color: Color(0xFF2A323C)),
            minimumSize: const Size.fromHeight(56),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            textStyle: GoogleFonts.inter(
              fontWeight: FontWeight.w600,
              fontSize: 14.5,
            ),
          ),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          titleTextStyle: GoogleFonts.fraunces(
            fontWeight: FontWeight.w600,
            fontSize: 20,
            color: const Color(0xFFF2F4F6),
          ),
          iconTheme: const IconThemeData(color: Color(0xFF8A93A0)),
        ),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/welcome': (context) => const WelcomeScreen(),
        '/lookup': (context) => const LookupScreen(),
        '/detail': (context) => const DetailScreen(),
      },
    );
  }
}