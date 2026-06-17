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

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: _kBase,
      appBar: _buildAppBar(context, 'Contact Us', size),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.all(size.width * 0.06),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: size.height * 0.15,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [_kAccent.withOpacity(0.2), Colors.transparent],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(Icons.directions_car_filled_outlined, size: size.width * 0.2, color: _kAccentGlow),
            ),
            SizedBox(height: size.height * 0.02),
            const Text(
              "We'd love to hear from you!",
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: size.height * 0.01),
            Text(
              "Reach out to us for any queries, feedback\nor collaborations.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 13, height: 1.5),
            ),
            SizedBox(height: size.height * 0.04),

            _buildSectionHeader(Icons.people_alt_outlined, 'Get In Touch', size),
            SizedBox(height: size.height * 0.02),
            _buildContactTile(Icons.mail_outline, 'Email Us', 'hello@packmeup.com', size),
            _buildContactTile(Icons.phone_outlined, 'Call Us', '+91 98765 43210', size),
            _buildContactTile(Icons.chat_bubble_outline, 'WhatsApp', '+91 98765 43210', size),
            _buildContactTile(Icons.location_on_outlined, 'Our Office', 'PackMeUp HQ, 2nd Floor, Travel Street,\nBangalore, Karnataka 560001, India', size, isTall: true),

            SizedBox(height: size.height * 0.04),
            _buildSectionHeader(Icons.group_add_outlined, 'Follow Us', size),
            SizedBox(height: size.height * 0.02),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSocialIcon(Icons.camera_alt_outlined, Colors.pinkAccent, size),
                _buildSocialIcon(Icons.facebook_outlined, Colors.blue, size),
                _buildSocialIcon(Icons.play_circle_filled_outlined, Colors.red, size),
                _buildSocialIcon(Icons.flutter_dash_outlined, Colors.lightBlue, size),
              ],
            ),

            SizedBox(height: size.height * 0.04),
            Container(
              padding: EdgeInsets.all(size.width * 0.04),
              decoration: _embossDeco,
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(size.width * 0.03),
                    decoration: _debossDeco,
                    child: Icon(Icons.send_outlined, color: _kAccentGlow, size: size.width * 0.05),
                  ),
                  SizedBox(width: size.width * 0.04),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Send us a message', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
                        SizedBox(height: size.height * 0.005),
                        Text('We usually reply within 24 hours', style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios, color: Colors.white54, size: size.width * 0.035),
                ],
              ),
            ),
            SizedBox(height: size.height * 0.05),
          ],
        ),
      ),
    );
  }

  Widget _buildContactTile(IconData icon, String title, String subtitle, Size size, {bool isTall = false}) {
    return Container(
      margin: EdgeInsets.only(bottom: size.height * 0.02),
      padding: EdgeInsets.symmetric(horizontal: size.width * 0.04, vertical: size.height * 0.015),
      decoration: _embossDeco,
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(size.width * 0.03),
            decoration: _debossDeco,
            child: Icon(icon, color: _kAccentGlow, size: size.width * 0.05),
          ),
          SizedBox(width: size.width * 0.04),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                SizedBox(height: size.height * 0.005),
                Text(subtitle, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 12, height: 1.4)),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, color: Colors.white54, size: size.width * 0.035),
        ],
      ),
    );
  }

  Widget _buildSocialIcon(IconData icon, Color color, Size size) {
    return Container(
      width: size.width * 0.16,
      height: size.width * 0.16,
      decoration: _embossDeco,
      child: Icon(icon, color: color, size: size.width * 0.07),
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