import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:packmeup/login.dart';
import 'home.dart';

const _kNavy = Color(0xFF1B2754);
const _kWhite = Color(0xFFFFFFFF);

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _entryCtrl;
  late AnimationController _exitCtrl;
  late AnimationController _idleCtrl;
  late AnimationController _pulseCtrl;

  late Animation<double> _contentFade;
  late Animation<double> _contentScale;
  late Animation<double> _exitFade;
  late Animation<double> _carDrive;
  late Animation<double> _carFade;
  late Animation<double> _carBob;
  late Animation<double> _pulse;

  @override
  void initState() {
    super.initState();

    _entryCtrl = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1200)
    );

    _contentFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _entryCtrl, curve: const Interval(0.0, 0.7, curve: Curves.easeOutCubic)),
    );
    _contentScale = Tween<double>(begin: 0.92, end: 1.0).animate(
      CurvedAnimation(parent: _entryCtrl, curve: const Interval(0.0, 0.7, curve: Curves.easeOutCubic)),
    );

    _pulseCtrl = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1200)
    )..repeat(reverse: true);

    _pulse = Tween<double>(begin: 1.0, end: 1.03).animate(
      CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOutSine),
    );

    _idleCtrl = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1000)
    )..repeat(reverse: true);

    _carBob = Tween<double>(begin: -2.0, end: 2.0).animate(
      CurvedAnimation(parent: _idleCtrl, curve: Curves.easeInOutSine),
    );

    _exitCtrl = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 500)
    );

    _exitFade = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _exitCtrl, curve: Curves.easeOutCubic),
    );
    _carDrive = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _exitCtrl, curve: Curves.easeInCubic),
    );
    _carFade = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _exitCtrl, curve: Curves.easeOutCubic),
    );

    _startSplashFlow();
  }

  Future<void> _startSplashFlow() async {
    TickerFuture entryAnimation = _entryCtrl.forward();

    try {
      final userCredential = await FirebaseAuth.instance.signInAnonymously();
      debugPrint("Signed in anonymously with UID: ${userCredential.user?.uid}");
    } on FirebaseAuthException catch (e) {
      debugPrint("Firebase Auth Error: ${e.message}");
    } catch (e) {
      debugPrint("Unknown Auth Error: $e");
    }

    await entryAnimation;
    await Future.delayed(const Duration(milliseconds: 400));

    if (!mounted) return;
    _idleCtrl.stop();
    await _exitCtrl.forward();

    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 300),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
        pageBuilder: (_, __, ___) => const LoginScreen(),
      ),
    );
  }

  @override
  void dispose() {
    _entryCtrl.dispose();
    _exitCtrl.dispose();
    _idleCtrl.dispose();
    _pulseCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.sizeOf(context);
    final sw = mq.width;
    final sh = mq.height;
    final carW = sw * 0.36;
    final carH = carW * 0.67;

    return Scaffold(
      backgroundColor: _kNavy,
      body: Stack(
        children: [
          AnimatedBuilder(
            animation: Listenable.merge([_contentFade, _contentScale, _exitFade, _pulse]),
            builder: (_, __) => Opacity(
              opacity: (_contentFade.value * _exitFade.value).clamp(0.0, 1.0),
              child: Transform.scale(
                scale: _contentScale.value,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: carH),
                      ScaleTransition(
                        scale: _pulse,
                        child: SizedBox(
                          width: sw * 0.65,
                          child: Image.asset('assets/logopmu.png', fit: BoxFit.contain),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          AnimatedBuilder(
            animation: Listenable.merge([_contentFade, _carBob, _carDrive, _carFade]),
            builder: (ctx, _) {
              final driveOffset = _carDrive.value * (sw + carW);
              final bobOffset = _exitCtrl.isAnimating ? 0.0 : _carBob.value;
              return Positioned(
                top: (sh / 2) - (carH / 2) + bobOffset - (sh * 0.06),
                left: (sw - carW) / 2 + driveOffset,
                child: Opacity(
                  opacity: (_carFade.value * _contentFade.value).clamp(0.0, 1.0),
                  child: SizedBox(width: carW, height: carH, child: CustomPaint(painter: _CarIconPainter(_kWhite.withOpacity(0.88)))),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _LogoCar extends StatelessWidget {
  final double width;
  final Color color;
  const _LogoCar({required this.width, required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: width * 0.67,
      child: CustomPaint(painter: _CarIconPainter(color)),
    );
  }
}

class _CarIconPainter extends CustomPainter {
  final Color color;
  const _CarIconPainter(this.color);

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

    canvas.drawLine(Offset(w * 0.04, h * 0.72), Offset(w * 0.96, h * 0.72), sp);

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

    canvas.drawLine(Offset(w * 0.29, h * 0.36), Offset(w * 0.71, h * 0.36), sp);
    for (final x in [0.36, 0.46, 0.57, 0.65]) {
      canvas.drawLine(Offset(w * x, h * 0.36), Offset(w * x, h * 0.30), sp);
    }
    canvas.drawLine(Offset(w * 0.33, h * 0.30), Offset(w * 0.68, h * 0.30), sp);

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

    canvas.drawLine(Offset(w * 0.08, h * 0.66), Offset(w * 0.04, h * 0.66), sp);
    canvas.drawLine(Offset(w * 0.04, h * 0.66), Offset(w * 0.04, h * 0.72), sp);
    canvas.drawLine(Offset(w * 0.92, h * 0.66), Offset(w * 0.96, h * 0.66), sp);
    canvas.drawLine(Offset(w * 0.96, h * 0.66), Offset(w * 0.96, h * 0.72), sp);

    canvas.drawRect(Rect.fromLTWH(w * 0.09, h * 0.57, w * 0.055, h * 0.05), fp);
    canvas.drawRect(Rect.fromLTWH(w * 0.855, h * 0.57, w * 0.055, h * 0.05), fp);

    final wheelStroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = sp.strokeWidth;
    for (final cx in [0.245, 0.755]) {
      canvas.drawCircle(Offset(w * cx, h * 0.72), w * 0.115, wheelStroke);
      canvas.drawCircle(Offset(w * cx, h * 0.72), w * 0.052, fp);
    }

    void drawCloud(double cx, double cy, double s) {
      canvas.drawCircle(Offset(w * cx, h * cy), w * s * 0.90, fp);
      canvas.drawCircle(Offset(w * cx + w*s*1.3, h * cy), w * s * 0.70, fp);
      canvas.drawCircle(Offset(w * cx - w*s*1.1, h * cy + h*s*0.3), w * s * 0.60, fp);
      canvas.drawCircle(Offset(w * cx + w*s*0.4, h * cy - h*s*0.5), w * s * 0.80, fp);
    }
    drawCloud(0.22, 0.13, 0.048);
    drawCloud(0.60, 0.09, 0.038);

    final bp = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = sp.strokeWidth * 0.70
      ..strokeCap = StrokeCap.round;
    void drawBird(double bx, double by, double s) {
      canvas.drawLine(Offset(w * bx, h * by), Offset(w*(bx+s), h*(by-s*0.5)), bp);
      canvas.drawLine(Offset(w * bx, h * by), Offset(w*(bx-s), h*(by-s*0.5)), bp);
    }
    drawBird(0.48, 0.06, 0.026);
    drawBird(0.55, 0.12, 0.019);
    drawBird(0.42, 0.10, 0.016);
  }

  @override
  bool shouldRepaint(_CarIconPainter old) => old.color != color;
}