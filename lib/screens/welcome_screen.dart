import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(0, -0.3),
            radius: 0.7,
            colors: [
              const Color(0xFFD4A857).withOpacity(0.14),
              Colors.transparent,
            ],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFE8C988), Color(0xFFD4A857), Color(0xFFB98A3D)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.all(Radius.circular(28)),
                  ),
                  child: const Icon(
                    Icons.check,
                    color: Color(0xFF1A1606),
                    size: 44,
                  ),
                ),
                const SizedBox(height: 28),
                RichText(
                  text: TextSpan(
                    style: GoogleFonts.fraunces(
                      fontWeight: FontWeight.w600,
                      fontSize: 27,
                      color: const Color(0xFFF2F4F6),
                    ),
                    children: const [
                      TextSpan(text: 'Welcome, '),
                      TextSpan(
                        text: 'Janith',
                        style: TextStyle(color: Color(0xFFD4A857)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  "You're signed in to the Member Verification Portal. Look up any member by their ID or name to view live status.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 14.5,
                    color: const Color(0xFF8A93A0),
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 40),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/lookup');
                  },
                  child: const Text('Continue to Lookup'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}