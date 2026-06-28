import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LookupScreen extends StatefulWidget {
  const LookupScreen({super.key});

  @override
  State<LookupScreen> createState() => _LookupScreenState();
}

class _LookupScreenState extends State<LookupScreen> {
  int _selectedTab = 0; // 0 = Membership No., 1 = Name

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Find a Member'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Search by membership number for an exact match, or by name if the number isn\'t on hand.',
              style: GoogleFonts.inter(
                fontSize: 14,
                color: const Color(0xFF8A93A0),
                height: 1.55,
              ),
            ),
            const SizedBox(height: 26),
            // Toggle
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: const Color(0xFF171C22),
                borderRadius: BorderRadius.circular(13),
                border: Border.all(color: const Color(0xFF2A323C)),
              ),
              child: Row(
                children: [
                  _toggleOption('Membership No.', 0),
                  _toggleOption('Name', 1),
                ],
              ),
            ),
            const SizedBox(height: 26),
            // Input field
            Text(
              _selectedTab == 0 ? 'Membership Number' : 'Name',
              style: GoogleFonts.inter(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF8A93A0),
                letterSpacing: 0.03 * 12.5,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              decoration: InputDecoration(
                hintText: _selectedTab == 0 ? 'e.g. MB-204871' : 'e.g. Nadeesha Silva',
                prefixIcon: Icon(
                  _selectedTab == 0 ? Icons.credit_card : Icons.person,
                ),
              ),
              style: GoogleFonts.inter(fontSize: 15.5),
              controller: TextEditingController(text: 'MB-204871'),
            ),
            if (_selectedTab == 0) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    size: 13,
                    color: const Color(0xFF5C6470),
                  ),
                  const SizedBox(width: 7),
                  Text(
                    'Found on the back of the physical membership card',
                    style: GoogleFonts.inter(
                      fontSize: 12.5,
                      color: const Color(0xFF5C6470),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/detail');
                },
                child: const Text('Search Member'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _toggleOption(String label, int index) {
    final isActive = _selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedTab = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFFD4A857) : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: isActive ? const Color(0xFF1A1606) : const Color(0xFF8A93A0),
              ),
            ),
          ),
        ),
      ),
    );
  }
}