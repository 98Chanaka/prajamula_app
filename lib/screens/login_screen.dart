import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/brand_mark.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BrandMark(size: 46),
              const SizedBox(height: 22),
              Text(
                'Welcome back',
                style: GoogleFonts.fraunces(
                  fontWeight: FontWeight.w600,
                  fontSize: 30,
                  color: const Color(0xFFF2F4F6),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Sign in with your account to look up membership records.',
                style: GoogleFonts.inter(
                  fontSize: 14.5,
                  color: const Color(0xFF8A93A0),
                ),
              ),
              const SizedBox(height: 40),
              // Username
              Text(
                'Username',
                style: GoogleFonts.inter(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF8A93A0),
                  letterSpacing: 0.03 * 12.5,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                decoration: const InputDecoration(
                  hintText: 'e.g. j.fernando',
                  prefixIcon: Icon(Icons.person_outline),
                ),
                style: GoogleFonts.inter(fontSize: 15.5),
                controller: TextEditingController(text: 'j.fernando'),
              ),
              const SizedBox(height: 18),
              // Password
              Text(
                'Password',
                style: GoogleFonts.inter(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF8A93A0),
                  letterSpacing: 0.03 * 12.5,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                decoration: const InputDecoration(
                  hintText: '••••••••',
                  prefixIcon: Icon(Icons.lock_outline),
                  suffixIcon: Icon(Icons.visibility_outlined),
                ),
                obscureText: true,
                style: GoogleFonts.inter(fontSize: 15.5),
                controller: TextEditingController(text: 'password'),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: true,
                        onChanged: (_) {},
                        activeColor: const Color(0xFFD4A857),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      Text(
                        'Remember me',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: const Color(0xFF8A93A0),
                        ),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'Forgot password?',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFFD4A857),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/welcome');
                  },
                  child: const Text('Sign In'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}