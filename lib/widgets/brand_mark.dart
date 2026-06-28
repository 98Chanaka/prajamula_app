import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BrandMark extends StatelessWidget {
  final double size;
  const BrandMark({super.key, this.size = 46});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFE8C988), Color(0xFFD4A857), Color(0xFFB98A3D)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.all(Radius.circular(13)),
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(212, 168, 87, 0.25),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Center(
        child: Text(
          'M',
          style: GoogleFonts.fraunces(
            fontWeight: FontWeight.w700,
            fontSize: size * 0.45,
            color: const Color(0xFF15140E),
          ),
        ),
      ),
    );
  }
}