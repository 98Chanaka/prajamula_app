import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
        title: const Text('Member Record'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_horiz),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 10),
        children: [
          // Status
          Row(
            children: [
              const Icon(
                Icons.check_circle,
                color: Color(0xFF5FBF8D),
                size: 14,
              ),
              const SizedBox(width: 6),
              Text(
                'Active · Verified',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: const Color(0xFF8A93A0),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          // Member Card
          Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1B2229), Color(0xFF141A20), Color(0xFF11161B)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: const Color(0xFF2A323C)),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: 4,
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFFE8C988), Color(0xFFD4A857), Color(0xFFB98A3D)],
                      ),
                      borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Top section (org badge & status chip)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 28,
                                height: 28,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFD4A857),
                                  shape: BoxShape.circle,
                                ),
                                child: const Center(
                                  child: Text(
                                    'M',
                                    style: TextStyle(
                                      color: Color(0xFF1A1606),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'PRAJAMULA',
                                style: GoogleFonts.inter(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.08 * 11.5,
                                  color: const Color(0xFF8A93A0),
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFF5FBF8D).withOpacity(0.12),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0xFF5FBF8D).withOpacity(0.35),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF5FBF8D),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'Active',
                                  style: GoogleFonts.inter(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: const Color(0xFF5FBF8D),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 26),
                      // Identity
                      Row(
                        children: [
                          Container(
                            width: 58,
                            height: 58,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF2A323C), Color(0xFF171C22)],
                              ),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: const Color(0xFFD4A857)),
                            ),
                            child: Center(
                              child: Text(
                                'NS',
                                style: GoogleFonts.fraunces(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFFE8C988),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Nadeesha Silva',
                                style: GoogleFonts.fraunces(
                                  fontSize: 21,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFFF2F4F6),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Member since 2020',
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  color: const Color(0xFF8A93A0),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                      // ID strip
                      Container(
                        padding: const EdgeInsets.only(top: 18),
                        decoration: const BoxDecoration(
                          border: Border(
                            top: BorderSide(color: Color(0xFF2A323C), width: 1, style: BorderStyle.solid),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Membership No.',
                                  style: GoogleFonts.inter(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.06 * 10.5,
                                    color: const Color(0xFF5C6470),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'MB-118822',
                                  style: GoogleFonts.fraunces(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFFF2F4F6),
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  'Valid Until',
                                  style: GoogleFonts.inter(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.06 * 10.5,
                                    color: const Color(0xFF5C6470),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Dec 2026',
                                  style: GoogleFonts.fraunces(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFFF2F4F6),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Detail grid
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF2A323C)),
              borderRadius: BorderRadius.circular(16),
              color: const Color(0xFF2A323C),
            ),
            child: Column(
              children: [
                _detailRow('Total Due (Last Bill)', 'Rs 1000.00'),
                _divider(),
                _detailRow('Amount Paid', 'Rs 1000.00'),
                _divider(),
                _detailRow('Other Payments', 'Rs 1000.00'),
                _divider(),
                _detailRow('Meter Reading (Last Month)', 'Rs 1000.00'),
                _divider(),
                _detailRow('Meter Reading (This Month)', 'Rs 1000.00'),
                _divider(),
                _detailRow('Units Consumed', 'Rs 1000.00'),
                _divider(),
                _detailRow('Surcharge on Arrears', 'Rs 1000.00'),
                _divider(),
                _detailRow('Fixed Charge', 'Rs 1000.00'),
                _divider(),
                _detailRow('Other Charging', 'Rs 1000.00'),
                _divider(),
                _detailRow('Charge for This Month', 'Rs 1000.00'),
                _divider(),
                _detailRow('Total Amount Due', 'Rs 1000.00'),
                _divider(),
                _detailRow('Outstanding Dues', 'None', valueColor: const Color(0xFF5FBF8D)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Actions
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text('Payment'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text('Send Message'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Footnote
          Center(
            child: Text(
              'This is a verified member record.',
              style: GoogleFonts.inter(
                fontSize: 11.5,
                color: const Color(0xFF5C6470),
                height: 1.6,
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value, {Color? valueColor}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      color: const Color(0xFF171C22),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 13.5,
              color: const Color(0xFF8A93A0),
            ),
          ),
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: valueColor ?? const Color(0xFFF2F4F6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() => const Divider(height: 0, color: Color(0xFF2A323C));
}