import 'package:flutter/material.dart';

const _kBase = Color(0xFF111A3A);
const _kDark = Color(0xFF060A17);
const _kLight = Color(0xFF1D2C63);
const _kAccent = Color(0xFF3D6EF8);
const _kAccentGlow = Color(0xFF5B8BFF);

BoxDecoration get _embossDeco => BoxDecoration(
  color: _kBase,
  borderRadius: BorderRadius.circular(16),
  border: Border.all(color: Colors.white.withOpacity(0.05), width: 1),
  boxShadow: const [
    BoxShadow(color: _kDark, blurRadius: 10, offset: Offset(5, 5)),
    BoxShadow(color: _kLight, blurRadius: 10, offset: Offset(-5, -5)),
  ],
);

BoxDecoration get _debossDeco => BoxDecoration(
  color: _kDark.withOpacity(0.4),
  borderRadius: BorderRadius.circular(12),
  border: Border.all(color: Colors.white.withOpacity(0.02), width: 1),
);

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: _kBase,
      appBar: _buildAppBar(context, 'About Us', size),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.all(size.width * 0.06),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: size.height * 0.04, horizontal: size.width * 0.05),
              decoration: _embossDeco,
              child: Column(
                children: [
                  Container(
                    width: size.width * 0.2,
                    height: size.width * 0.2,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _kDark.withOpacity(0.5),
                      border: Border.all(color: _kAccent.withOpacity(0.3), width: 2),
                      boxShadow: [
                        BoxShadow(color: _kAccent.withOpacity(0.2), blurRadius: 20, spreadRadius: 5),
                      ],
                    ),
                    child: Icon(Icons.directions_car_filled_outlined, color: _kAccentGlow, size: size.width * 0.09),
                  ),
                  SizedBox(height: size.height * 0.025),
                  const Text('PackMeUp', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                  SizedBox(height: size.height * 0.01),
                  const Text('Travel Together. Create Memories.', style: TextStyle(color: _kAccentGlow, fontSize: 14, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            SizedBox(height: size.height * 0.03),

            Text(
              "PackMeUp is a community-driven platform that brings travelers together. Discover and join exciting groups, plan unforgettable trips and make memories that last a lifetime.",
              style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 14, height: 1.6),
            ),
            SizedBox(height: size.height * 0.04),

            _buildSectionHeader(Icons.auto_awesome, 'Our Mission', size),
            SizedBox(height: size.height * 0.02),
            Container(
              padding: EdgeInsets.all(size.width * 0.04),
              decoration: _embossDeco,
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(size.width * 0.03),
                    decoration: _debossDeco,
                    child: Icon(Icons.track_changes_outlined, color: _kAccentGlow, size: size.width * 0.06),
                  ),
                  SizedBox(width: size.width * 0.04),
                  const Expanded(
                    child: Text(
                      "To make group travel easy, affordable and memorable for everyone.",
                      style: TextStyle(color: Colors.white, fontSize: 13, height: 1.5),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: size.height * 0.04),
            _buildSectionHeader(Icons.favorite, 'What We Believe', size),
            SizedBox(height: size.height * 0.02),
            Container(
              padding: EdgeInsets.all(size.width * 0.05),
              decoration: _embossDeco,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildBeliefItem(Icons.group_outlined, 'Travel is better\ntogether', size),
                  _buildBeliefItem(Icons.security_outlined, 'Safe & trusted\ncommunities', size),
                  _buildBeliefItem(Icons.language_outlined, 'Explore more,\nworry less', size),
                ],
              ),
            ),

            SizedBox(height: size.height * 0.04),
            _buildSectionHeader(Icons.flag_outlined, 'Our Journey', size),
            SizedBox(height: size.height * 0.02),
            Text(
              "Since 2024, we've been on a mission to connect explorers and build a travel community that feels like family.",
              style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 14, height: 1.6),
            ),
            SizedBox(height: size.height * 0.03),

            Container(
              padding: EdgeInsets.all(size.width * 0.04),
              decoration: _embossDeco.copyWith(
                border: Border.all(color: _kAccent.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.favorite, color: _kAccentGlow, size: size.width * 0.06),
                  SizedBox(width: size.width * 0.04),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Thank you for being a part of our journey!', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
                        SizedBox(height: size.height * 0.005),
                        Text("Let's explore the world, together.", style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: size.height * 0.05),
          ],
        ),
      ),
    );
  }

  Widget _buildBeliefItem(IconData icon, String text, Size size) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: _kAccentGlow, size: size.width * 0.07),
          SizedBox(height: size.height * 0.015),
          Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 11, height: 1.4),
          ),
        ],
      ),
    );
  }
}

PreferredSizeWidget _buildAppBar(BuildContext context, String title, Size size) {
  return AppBar(
    backgroundColor: _kBase,
    elevation: 0,
    centerTitle: true,
    leading: GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Container(
        margin: EdgeInsets.all(size.width * 0.025),
        decoration: BoxDecoration(
          color: _kBase,
          shape: BoxShape.circle,
          boxShadow: const [
            BoxShadow(color: _kDark, blurRadius: 4, offset: Offset(2, 2)),
            BoxShadow(color: _kLight, blurRadius: 4, offset: Offset(-2, -2)),
          ],
        ),
        child: Icon(Icons.arrow_back, color: Colors.white, size: size.width * 0.045),
      ),
    ),
    title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
  );
}

Widget _buildSectionHeader(IconData icon, String title, Size size) {
  return Row(
    children: [
      Icon(icon, color: _kAccentGlow, size: size.width * 0.045),
      SizedBox(width: size.width * 0.02),
      Text(title, style: const TextStyle(color: _kAccentGlow, fontSize: 15, fontWeight: FontWeight.bold)),
    ],
  );
}