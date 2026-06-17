import 'package:flutter/material.dart';
import 'home.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B2754),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),


              const SizedBox(height: 36),

              // ── Welcome Text ─────────────────────────────────────────────
              const Text(
                "Welcome back 👋",
                style: TextStyle(color: Colors.white70, fontSize: 15, fontWeight: FontWeight.w400),
              ),
              const SizedBox(height: 6),
              const Text(
                "Let's explore the world",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Log in to continue your adventure",
                style: TextStyle(color: Colors.white54, fontSize: 14),
              ),

              // ── Car Illustration ─────────────────────────────────────────
              const SizedBox(height: 28),
              SizedBox(
                width: 240,
                height: 160,
                child: CustomPaint(
                  painter: _CarPainter(color: Colors.white.withOpacity(0.18)),
                ),
              ),
              const SizedBox(height: 28),

              // ── Email Field ──────────────────────────────────────────────
              _NeumorphicTextField(
                icon: Icons.email_outlined,
                hint: "Email address",
              ),
              const SizedBox(height: 16),

              // ── Password Field ───────────────────────────────────────────
              _NeumorphicTextField(
                icon: Icons.lock_outline,
                hint: "Password",
                isPassword: true,
                obscureText: _obscurePassword,
                onToggleObscure: () => setState(() => _obscurePassword = !_obscurePassword),
              ),

              // ── Forgot Password ──────────────────────────────────────────
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 4)),
                  child: const Text(
                    "Forgot Password?",
                    style: TextStyle(color: Colors.white54, fontSize: 13),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // ── Login Button ─────────────────────────────────────────────
              _buildLoginButton(context),

              const SizedBox(height: 32),

              // ── Divider ──────────────────────────────────────────────────
              Row(
                children: [
                  Expanded(
                    child: Divider(color: Colors.white.withOpacity(0.12), thickness: 1),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      "or continue with",
                      style: TextStyle(color: Colors.white38, fontSize: 13),
                    ),
                  ),
                  Expanded(
                    child: Divider(color: Colors.white.withOpacity(0.12), thickness: 1),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ── Social Buttons ───────────────────────────────────────────
              Row(
                children: [
                  Expanded(child: _buildSocialButton("Google", _GoogleIcon())),
                  const SizedBox(width: 16),
                  Expanded(child: _buildSocialButton("Apple", const Icon(Icons.apple, color: Colors.white, size: 22))),
                ],
              ),

              const SizedBox(height: 36),

              // ── Sign Up Link ─────────────────────────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account? ",
                    style: TextStyle(color: Colors.white54, fontSize: 14),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: const Text(
                      "Sign Up",
                      style: TextStyle(
                        color: Color(0xFF4A7DFF),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoginButton(BuildContext context) {
    return _NeumorphicButton(
      onTap: () => Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const AppRoot()),
      ),
      width: double.infinity,
      height: 56,
      borderRadius: 16,
      useGradient: true,
      // Pass a custom gradient to the button wrapper
      child: const Text(
        "Log In",
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildSocialButton(String label, Widget iconWidget) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: const Color(0xFF111A3A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
        boxShadow: const [
          BoxShadow(color: Color(0xFF0A1026), blurRadius: 6, offset: Offset(3, 3)),
          BoxShadow(color: Color(0xFF2C3C7A), blurRadius: 6, offset: Offset(-3, -3)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          iconWidget,
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  Neumorphic Button wrapper
// ══════════════════════════════════════════════════════════════════════════════
class _NeumorphicButton extends StatefulWidget {
  final VoidCallback onTap;
  final double width;
  final double height;
  final double borderRadius;
  final Widget child;
  final bool useGradient;

  const _NeumorphicButton({
    required this.onTap,
    required this.width,
    required this.height,
    required this.borderRadius,
    required this.child,
    this.useGradient = false,
  });

  @override
  State<_NeumorphicButton> createState() => _NeumorphicButtonState();
}

class _NeumorphicButtonState extends State<_NeumorphicButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          gradient: widget.useGradient
              ? const LinearGradient(
            colors: [Color(0xFF2C3C7A), Color(0xFF1B2754)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
              : null,
          color: widget.useGradient ? null : const Color(0xFF1B2754),
          boxShadow: _pressed
              ? [
            const BoxShadow(
              color: Color(0xFF0A1026),
              blurRadius: 4,
              offset: Offset(-2, -2),
            ),
            BoxShadow(
              color: const Color(0xFF2C3C7A).withOpacity(0.7),
              blurRadius: 4,
              offset: const Offset(2, 2),
            ),
          ]
              : widget.useGradient
              ? [
            BoxShadow(
              color: const Color(0xFF4A7DFF).withOpacity(0.35),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ]
              : [
            const BoxShadow(
              color: Color(0xFF0A1026),
              blurRadius: 8,
              offset: Offset(4, 4),
            ),
            BoxShadow(
              color: const Color(0xFF2C3C7A).withOpacity(0.85),
              blurRadius: 8,
              offset: const Offset(-4, -4),
            ),
          ],
        ),
        child: Center(child: widget.child),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  Neumorphic Text Field
// ══════════════════════════════════════════════════════════════════════════════
class _NeumorphicTextField extends StatelessWidget {
  final IconData icon;
  final String hint;
  final bool isPassword;
  final bool obscureText;
  final VoidCallback? onToggleObscure;

  const _NeumorphicTextField({
    required this.icon,
    required this.hint,
    this.isPassword = false,
    this.obscureText = false,
    this.onToggleObscure,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF111A3A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
        boxShadow: const [
          // Dark shadow — bottom-right gives the "pressed into" look
          BoxShadow(color: Color(0xFF0A1026), blurRadius: 6, offset: Offset(3, 3)),
          // Light shadow — top-left
          BoxShadow(color: Color(0xFF2C3C7A), blurRadius: 6, offset: Offset(-3, -3)),
        ],
      ),
      child: TextField(
        obscureText: isPassword && obscureText,
        style: const TextStyle(color: Colors.white, fontSize: 15),
        decoration: InputDecoration(
          prefixIcon: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Icon(icon, color: Colors.white38, size: 20),
          ),
          prefixIconConstraints: const BoxConstraints(minWidth: 52),
          suffixIcon: isPassword
              ? GestureDetector(
            onTap: onToggleObscure,
            child: Padding(
              padding: const EdgeInsets.only(right: 14),
              child: Icon(
                obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                color: Colors.white38,
                size: 20,
              ),
            ),
          )
              : null,
          suffixIconConstraints: const BoxConstraints(minWidth: 48),
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white24, fontSize: 14),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
//  Google "G" icon — colourful, no image dependency
// ══════════════════════════════════════════════════════════════════════════════
class _GoogleIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 22,
      height: 22,
      child: CustomPaint(painter: _GoogleLogoPainter()),
    );
  }
}

class _GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double cx = size.width / 2;
    final double cy = size.height / 2;
    final double r = size.width / 2;

    // Draw four arcs in Google colours
    final colors = [
      const Color(0xFF4285F4), // blue – top right
      const Color(0xFFEA4335), // red – top left
      const Color(0xFFFBBC05), // yellow – bottom left
      const Color(0xFF34A853), // green – bottom right
    ];
    const sweepAngle = 1.5708; // π/2

    for (int i = 0; i < 4; i++) {
      final paint = Paint()
        ..color = colors[i]
        ..style = PaintingStyle.stroke
        ..strokeWidth = size.width * 0.18
        ..strokeCap = StrokeCap.butt;
      canvas.drawArc(
        Rect.fromCircle(center: Offset(cx, cy), radius: r * 0.72),
        i * sweepAngle - 0.25,
        sweepAngle,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_GoogleLogoPainter old) => false;
}

// ══════════════════════════════════════════════════════════════════════════════
//  Car + landscape painter  (copied from home.dart, unchanged)
// ══════════════════════════════════════════════════════════════════════════════
class _CarPainter extends CustomPainter {
  final Color color;
  const _CarPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final sp = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.024
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fp = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Ground line
    canvas.drawLine(Offset(w * 0.04, h * 0.72), Offset(w * 0.96, h * 0.72), sp);

    // Car body
    final body = Path()
      ..moveTo(w * 0.08, h * 0.72)
      ..lineTo(w * 0.08, h * 0.52)
      ..lineTo(w * 0.17, h * 0.52)
      ..lineTo(w * 0.27, h * 0.36)
      ..lineTo(w * 0.72, h * 0.36)
      ..lineTo(w * 0.83, h * 0.52)
      ..lineTo(w * 0.92, h * 0.52)
      ..lineTo(w * 0.92, h * 0.72)
      ..close();
    canvas.drawPath(body, sp);

    // Roof rack
    canvas.drawLine(Offset(w * 0.29, h * 0.36), Offset(w * 0.71, h * 0.36), sp);
    for (final x in [0.36, 0.46, 0.57, 0.65]) {
      canvas.drawLine(Offset(w * x, h * 0.36), Offset(w * x, h * 0.30), sp);
    }
    canvas.drawLine(Offset(w * 0.33, h * 0.30), Offset(w * 0.68, h * 0.30), sp);

    // Windows
    final win1 = Path()
      ..moveTo(w * 0.19, h * 0.52)
      ..lineTo(w * 0.27, h * 0.39)
      ..lineTo(w * 0.45, h * 0.39)
      ..lineTo(w * 0.45, h * 0.52)
      ..close();
    canvas.drawPath(win1, sp);

    final win2 = Path()
      ..moveTo(w * 0.47, h * 0.39)
      ..lineTo(w * 0.71, h * 0.39)
      ..lineTo(w * 0.71, h * 0.52)
      ..lineTo(w * 0.47, h * 0.52)
      ..close();
    canvas.drawPath(win2, sp);

    // Bumpers
    canvas.drawLine(Offset(w * 0.08, h * 0.66), Offset(w * 0.04, h * 0.66), sp);
    canvas.drawLine(Offset(w * 0.04, h * 0.66), Offset(w * 0.04, h * 0.72), sp);
    canvas.drawLine(Offset(w * 0.92, h * 0.66), Offset(w * 0.96, h * 0.66), sp);
    canvas.drawLine(Offset(w * 0.96, h * 0.66), Offset(w * 0.96, h * 0.72), sp);

    // Headlights
    canvas.drawRect(Rect.fromLTWH(w * 0.09, h * 0.57, w * 0.055, h * 0.05), fp);
    canvas.drawRect(Rect.fromLTWH(w * 0.855, h * 0.57, w * 0.055, h * 0.05), fp);

    // Wheels
    final wheelStroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = sp.strokeWidth;
    for (final cx in [0.245, 0.755]) {
      canvas.drawCircle(Offset(w * cx, h * 0.72), w * 0.115, wheelStroke);
      canvas.drawCircle(Offset(w * cx, h * 0.72), w * 0.052, fp);
    }

    // Mountains
    final mountainPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.018
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final mountains = Path()
      ..moveTo(w * 0.05, h * 0.72)
      ..lineTo(w * 0.25, h * 0.18)
      ..lineTo(w * 0.45, h * 0.52)
      ..lineTo(w * 0.55, h * 0.28)
      ..lineTo(w * 0.75, h * 0.60)
      ..lineTo(w * 0.95, h * 0.72);
    canvas.drawPath(mountains, mountainPaint);

    // Clouds
    void drawCloud(double cx, double cy, double s) {
      canvas.drawCircle(Offset(w * cx, h * cy), w * s * 0.90, fp);
      canvas.drawCircle(Offset(w * cx + w * s * 1.3, h * cy), w * s * 0.70, fp);
      canvas.drawCircle(Offset(w * cx - w * s * 1.1, h * cy + h * s * 0.3), w * s * 0.60, fp);
      canvas.drawCircle(Offset(w * cx + w * s * 0.4, h * cy - h * s * 0.5), w * s * 0.80, fp);
    }
    drawCloud(0.22, 0.13, 0.048);
    drawCloud(0.60, 0.09, 0.038);

    // Birds
    final bp = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = sp.strokeWidth * 0.70
      ..strokeCap = StrokeCap.round;
    void drawBird(double bx, double by, double s) {
      canvas.drawLine(Offset(w * bx, h * by), Offset(w * (bx + s), h * (by - s * 0.5)), bp);
      canvas.drawLine(Offset(w * bx, h * by), Offset(w * (bx - s), h * (by - s * 0.5)), bp);
    }
    drawBird(0.48, 0.06, 0.026);
    drawBird(0.55, 0.12, 0.019);
    drawBird(0.42, 0.10, 0.016);
  }

  @override
  bool shouldRepaint(_CarPainter old) => old.color != color;
}