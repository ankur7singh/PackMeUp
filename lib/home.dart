import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:packmeup/adventures.dart';
import 'trending.dart';
import 'groups.dart';
import 'trip_details.dart';
import 'region.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'app_drawer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'repositories/home_repo.dart';
import 'package:packmeup/models/destination_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class AppColors {
  static const base = Color(0xFF1B2754);
  static const dark = Color(0xFF0A1026);
  static const light = Color(0xFF2C3C7A);
  static const inset = Color(0xFF141D40);
  static const deeper = Color(0xFF111A3A);
  static const shadowDark = Color(0xFF090E21);
  static const shadowLight = Color(0xFF2B3B75);
}

List<BoxShadow> get neuShadowOut => const [
  BoxShadow(color: AppColors.dark, blurRadius: 10, offset: Offset(4, 4)),
  BoxShadow(color: AppColors.light, blurRadius: 10, offset: Offset(-4, -4)),
];

List<BoxShadow> get neuShadowCard => [
  BoxShadow(color: AppColors.shadowDark.withOpacity(0.9), blurRadius: 16, spreadRadius: -4, offset: const Offset(8, 8)),
  BoxShadow(color: AppColors.shadowLight.withOpacity(0.7), blurRadius: 14, spreadRadius: -4, offset: const Offset(-8, -8)),
];

final homeRepositoryProvider = Provider<HomeRepository>((ref) => HomeRepository());

final destinationsProvider = StreamProvider<List<Destination>>(
      (ref) => ref.watch(homeRepositoryProvider).getDestinationsStream(),
);

final adventuresProvider = StreamProvider<List<AdventureItem>>(
      (ref) => ref.watch(homeRepositoryProvider).getAdventuresStream(),
);

final favoritesProvider = StateNotifierProvider<FavoritesNotifier, List<String>>(
      (ref) => FavoritesNotifier(),
);

class FavoritesNotifier extends StateNotifier<List<String>> {
  static const String _storageKey = 'saved_destinations';

  FavoritesNotifier() : super([]) {
    _loadFromPrefs();
  }

  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final savedIds = prefs.getStringList(_storageKey);
    if (savedIds != null && mounted) {
      state = savedIds;
    }
  }

  Future<void> toggleFavorite(String id) async {
    if (state.contains(id)) {
      state = state.where((n) => n != id).toList();
    } else {
      state = [...state, id];
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_storageKey, state);
  }
}

class _CarPainter extends CustomPainter {
  final Color color;
  const _CarPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.024
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final fill = Paint()..color = color..style = PaintingStyle.fill;

    canvas.drawLine(Offset(w * .04, h * .72), Offset(w * .96, h * .72), stroke);

    canvas.drawPath(
      Path()
        ..moveTo(w * .08, h * .72)..lineTo(w * .08, h * .52)
        ..lineTo(w * .17, h * .52)..lineTo(w * .27, h * .36)
        ..lineTo(w * .72, h * .36)..lineTo(w * .83, h * .52)
        ..lineTo(w * .92, h * .52)..lineTo(w * .92, h * .72)..close(),
      stroke,
    );

    canvas.drawLine(Offset(w * .29, h * .36), Offset(w * .71, h * .36), stroke);
    for (final x in [0.36, 0.46, 0.57, 0.65]) {
      canvas.drawLine(Offset(w * x, h * .36), Offset(w * x, h * .30), stroke);
    }
    canvas.drawLine(Offset(w * .33, h * .30), Offset(w * .68, h * .30), stroke);

    canvas.drawPath(Path()
      ..moveTo(w * .19, h * .52)..lineTo(w * .27, h * .39)
      ..lineTo(w * .45, h * .39)..lineTo(w * .45, h * .52)..close(), stroke);
    canvas.drawPath(Path()
      ..moveTo(w * .47, h * .39)..lineTo(w * .71, h * .39)
      ..lineTo(w * .71, h * .52)..lineTo(w * .47, h * .52)..close(), stroke);

    canvas.drawLine(Offset(w * .08, h * .66), Offset(w * .04, h * .66), stroke);
    canvas.drawLine(Offset(w * .04, h * .66), Offset(w * .04, h * .72), stroke);
    canvas.drawLine(Offset(w * .92, h * .66), Offset(w * .96, h * .66), stroke);
    canvas.drawLine(Offset(w * .96, h * .66), Offset(w * .96, h * .72), stroke);

    canvas.drawRect(Rect.fromLTWH(w * .09, h * .57, w * .055, h * .05), fill);
    canvas.drawRect(Rect.fromLTWH(w * .855, h * .57, w * .055, h * .05), fill);

    final wheelStroke = Paint()..color = color..style = PaintingStyle.stroke..strokeWidth = stroke.strokeWidth;
    for (final cx in [0.245, 0.755]) {
      canvas.drawCircle(Offset(w * cx, h * .72), w * .115, wheelStroke);
      canvas.drawCircle(Offset(w * cx, h * .72), w * .052, fill);
    }

    void drawCloud(double cx, double cy, double s) {
      canvas.drawCircle(Offset(w * cx, h * cy), w * s * 0.9, fill);
      canvas.drawCircle(Offset(w * cx + w * s * 1.3, h * cy), w * s * 0.7, fill);
      canvas.drawCircle(Offset(w * cx - w * s * 1.1, h * cy + h * s * 0.3), w * s * 0.6, fill);
      canvas.drawCircle(Offset(w * cx + w * s * 0.4, h * cy - h * s * 0.5), w * s * 0.8, fill);
    }
    drawCloud(0.22, 0.13, 0.048);
    drawCloud(0.60, 0.09, 0.038);

    final bird = Paint()..color = color..style = PaintingStyle.stroke..strokeWidth = stroke.strokeWidth * 0.7..strokeCap = StrokeCap.round;
    void drawBird(double bx, double by, double s) {
      canvas.drawLine(Offset(w * bx, h * by), Offset(w * (bx + s), h * (by - s * 0.5)), bird);
      canvas.drawLine(Offset(w * bx, h * by), Offset(w * (bx - s), h * (by - s * 0.5)), bird);
    }
    drawBird(0.48, 0.06, 0.026);
    drawBird(0.55, 0.12, 0.019);
    drawBird(0.42, 0.10, 0.016);
  }

  @override
  bool shouldRepaint(_CarPainter old) => old.color != color;
}

class _Badge extends StatelessWidget {
  final Widget child;
  const _Badge({required this.child});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: Colors.black.withOpacity(0.55),
      borderRadius: BorderRadius.circular(20),
    ),
    child: child,
  );
}

class _FrostedBanner extends StatelessWidget {
  final String title;
  final double height;
  final double fontSize;
  final EdgeInsets padding;

  const _FrostedBanner({
    required this.title,
    this.height = 45,
    this.fontSize = 16,
    this.padding = const EdgeInsets.symmetric(horizontal: 16),
  });

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
      child: Container(
        height: height,
        color: AppColors.base.withOpacity(0.4),
        alignment: Alignment.centerLeft,
        padding: padding,
        child: Text(
          title,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: fontSize),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    ),
  );
}

class _NeuCard extends StatelessWidget {
  final double? width;
  final double height;
  final EdgeInsets margin;
  final Widget child;

  const _NeuCard({
    this.width,
    required this.height,
    this.margin = EdgeInsets.zero,
    required this.child,
  });

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    height: height,
    margin: margin,
    decoration: BoxDecoration(
      color: AppColors.base,
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: Colors.white.withOpacity(0.20)),
      boxShadow: neuShadowCard,
    ),
    child: Padding(
      padding: const EdgeInsets.all(1),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: child,
      ),
    ),
  );
}

class _HeroHeader extends ConsumerWidget {
  final VoidCallback onMenuTapped;
  const _HeroHeader({required this.onMenuTapped});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = MediaQuery.sizeOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _AvatarButton(onTap: onMenuTapped),
        SizedBox(height: size.height * 0.015),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Good Morning 👋',
                    style: TextStyle(color: Colors.white.withOpacity(0.55), fontSize: 13, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: size.height * 0.005),
                  const Text(
                    'Pack up',
                    style: TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w900, letterSpacing: -0.5, height: 1.1),
                  ),
                  SizedBox(height: size.height * 0.005),
                  Text(
                    'Your next adventure awaits',
                    style: TextStyle(color: Colors.white.withOpacity(0.55), fontSize: 12, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            SizedBox(width: size.width * 0.02),
            SizedBox(
              width: size.width * 0.35,
              height: size.width * 0.25,
              child: CustomPaint(painter: _CarPainter(color: Colors.white.withOpacity(0.88))),
            ),
          ],
        ),
        SizedBox(height: size.height * 0.02),
        _SearchBar(ref: ref),
        SizedBox(height: size.height * 0.025),
        const Text('Trending', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class _AvatarButton extends StatelessWidget {
  final VoidCallback onTap;
  const _AvatarButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final buttonSize = size.width * 0.12;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: buttonSize,
        height: buttonSize,
        decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.base, boxShadow: neuShadowOut),
        child: Padding(
          padding: const EdgeInsets.all(2),
          child: Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Color(0xFF23326B), Color(0xFF161F45)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Icon(Icons.person_rounded, color: Colors.white70, size: buttonSize * 0.5),
          ),
        ),
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  final WidgetRef ref;
  const _SearchBar({required this.ref});

  List<Destination> _getAll(WidgetRef ref) {
    final async = ref.read(destinationsProvider);
    return (async.hasValue && async.value!.isNotEmpty)
        ? async.value!
        : ref.read(homeRepositoryProvider).getDestinations();
  }

  void _navigate(BuildContext context, String name, String imageUrl, List<Destination> packages) {
    FocusScope.of(context).unfocus();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Region(
          destination: DestinationDetails(
            name: name,
            quote: 'Discover the beauty of $name',
            heroImageUrl: imageUrl,
            packages: packages,
            features: [
              {'icon': 'landscape', 'label': 'Views'},
              {'icon': 'explore', 'label': 'Tours'},
              {'icon': 'camera', 'label': 'Photos'},
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Container(
      height: (size.height * 0.06).clamp(48.0, 56.0),
      decoration: BoxDecoration(
        color: AppColors.base,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          const BoxShadow(color: AppColors.dark, blurRadius: 8, offset: Offset(4, 4)),
          BoxShadow(color: AppColors.light.withOpacity(0.8), blurRadius: 8, offset: const Offset(-4, -4)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(1.5),
        child: Container(
          decoration: BoxDecoration(color: AppColors.inset, borderRadius: BorderRadius.circular(15)),
          child: Row(
            children: [
              SizedBox(width: size.width * 0.035),
              Icon(Icons.search, color: Colors.white.withOpacity(0.45), size: size.height * 0.025),
              SizedBox(width: size.width * 0.025),
              Expanded(
                child: Autocomplete<Destination>(
                  optionsBuilder: (value) {
                    if (value.text.trim().isEmpty) return const [];
                    final q = value.text.toLowerCase().trim();
                    final all = _getAll(ref);
                    final seen = <String>{};

                    var matches = all.where((d) {
                      if (!d.locationName.toLowerCase().contains(q) &&
                          !d.category.toLowerCase().contains(q)) return false;
                      return seen.add(d.locationName);
                    }).toList();

                    matches.sort((a, b) {
                      final aStarts = a.locationName.toLowerCase().startsWith(q) ? 0 : 1;
                      final bStarts = b.locationName.toLowerCase().startsWith(q) ? 0 : 1;
                      return aStarts.compareTo(bStarts);
                    });

                    return matches;
                  },
                  displayStringForOption: (d) => d.locationName,
                  onSelected: (d) {
                    final all = _getAll(ref);
                    final packages = all.where((x) => x.locationName == d.locationName).toList();
                    _navigate(context, d.locationName, d.imageUrl, packages);
                  },
                  fieldViewBuilder: (ctx, controller, focusNode, _) => TextField(
                    controller: controller,
                    focusNode: focusNode,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      hintText: 'Search destinations...',
                      hintStyle: TextStyle(color: Colors.white.withOpacity(0.35), fontSize: 14),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                    onSubmitted: (query) {
                      if (query.trim().isEmpty) return;
                      final q = query.toLowerCase().trim();
                      final all = _getAll(ref);

                      final packages = all.where((d) =>
                      d.locationName.toLowerCase().contains(q) ||
                          d.category.toLowerCase().contains(q)).toList();

                      if (packages.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('No locations found for "$query"'), backgroundColor: Colors.redAccent)
                        );
                        return;
                      }

                      final targetLoc = packages.first.locationName;
                      final heroImage = packages.first.imageUrl;
                      final strictPackages = all.where((d) => d.locationName == targetLoc).toList();

                      _navigate(context, targetLoc, heroImage, strictPackages);
                    },
                  ),
                  optionsViewBuilder: (ctx, onSelected, options) => Align(
                    alignment: Alignment.topLeft,
                    child: Material(
                      color: Colors.transparent,
                      child: Container(
                        width: size.width * 0.7,
                        margin: const EdgeInsets.only(top: 14),
                        constraints: BoxConstraints(maxHeight: size.height * 0.3),
                        decoration: BoxDecoration(
                          color: AppColors.base,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.white.withOpacity(0.12)),
                          boxShadow: [
                            const BoxShadow(color: AppColors.dark, blurRadius: 12, offset: Offset(4, 4)),
                            BoxShadow(color: AppColors.light.withOpacity(0.6), blurRadius: 12, offset: const Offset(-4, -4)),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: ListView.builder(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            shrinkWrap: true,
                            itemCount: options.length,
                            itemBuilder: (_, i) {
                              final opt = options.elementAt(i);
                              return InkWell(
                                onTap: () => onSelected(opt),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                  child: Row(
                                    children: [
                                      CircleAvatar(backgroundImage: NetworkImage(opt.imageUrl), radius: size.width * 0.045),
                                      SizedBox(width: size.width * 0.03),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(opt.locationName,
                                                style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                                                maxLines: 1, overflow: TextOverflow.ellipsis),
                                            SizedBox(height: size.height * 0.002),
                                            Text('${opt.category} • ${opt.days} Days',
                                                style: TextStyle(color: Colors.white.withOpacity(0.55), fontSize: 11),
                                                maxLines: 1, overflow: TextOverflow.ellipsis),
                                          ],
                                        ),
                                      ),
                                      Icon(Icons.arrow_forward_ios, color: Colors.white.withOpacity(0.3), size: 12),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Icon(Icons.tune_rounded, color: Colors.white.withOpacity(0.45), size: size.height * 0.025),
              SizedBox(width: size.width * 0.035),
            ],
          ),
        ),
      ),
    );
  }
}

class DestinationContainer extends StatelessWidget {
  final Destination destination;

  const DestinationContainer({required this.destination});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final cardHeight = size.height * 0.29.clamp(250.0, 310.0);
    final footerHeight = size.height * 0.06;

    return _NeuCard(
      height: cardHeight,
      margin: const EdgeInsets.only(top: 12, bottom: 12, right: 16),
      child: Stack(
        children: [
          Positioned.fill(
            child: Hero(
              tag: 'hero-image-${destination.locationName}',
              child: Image.network(destination.imageUrl, fit: BoxFit.cover),
            ),
          ),
          Positioned.fill(child: Container(color: Colors.black.withOpacity(0.15))),
          Positioned(
            top: 12, left: 12,
            child: _Badge(
              child: StreamBuilder<DocumentSnapshot>(
                stream: FirebaseFirestore.instanceFor(
                  app: FirebaseFirestore.instance.app, databaseId: 'default',
                ).collection('destinations').doc(destination.locationName).snapshots(),
                builder: (_, snap) {
                  var avg = destination.rating;
                  var count = destination.reviewCount;
                  if (snap.hasData && snap.data!.exists) {
                    final data = snap.data!.data() as Map<String, dynamic>;
                    avg = (data['averageRating']?.toDouble() ?? double.parse(destination.rating)).toStringAsFixed(1);
                    count = (data['ratingCount']?.toInt() ?? int.parse(destination.reviewCount.replaceAll(',', ''))).toString();
                  }
                  return Row(children: [
                    const Icon(Icons.star, color: Colors.amber, size: 14),
                    const SizedBox(width: 4),
                    Text('$avg ($count)', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                  ]);
                },
              ),
            ),
          ),
          Positioned(
            top: 12, right: 12,
            child: Consumer(
              builder: (_, ref, __) {
                final isFav = ref.watch(favoritesProvider).contains(destination.locationName);
                return GestureDetector(
                  onTap: () => ref.read(favoritesProvider.notifier).toggleFavorite(destination.locationName),
                  child: CircleAvatar(
                    radius: 16,
                    backgroundColor: Colors.black.withOpacity(0.4),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 350),
                      transitionBuilder: (child, anim) => ScaleTransition(
                        scale: Tween(begin: 0.5, end: 1.0).animate(
                          CurvedAnimation(parent: anim, curve: Curves.elasticOut),
                        ),
                        child: child,
                      ),
                      child: Icon(
                        isFav ? Icons.bookmark : Icons.bookmark_border,
                        key: ValueKey(isFav),
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Positioned(
            bottom: footerHeight, left: 0, right: 0,
            child: _FrostedBanner(title: destination.locationName),
          ),
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              height: footerHeight,
              color: AppColors.deeper,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _MetricColumn(label: 'COST', value: destination.cost),
                  _MetricColumn(label: 'DAYS/NIGHTS', value: destination.days),
                  _MetricColumn(label: 'PACE', value: destination.pace),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricColumn extends StatelessWidget {
  final String label;
  final String value;
  const _MetricColumn({required this.label, required this.value});

  @override
  Widget build(BuildContext context) => Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(color: Colors.white54, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
      const SizedBox(height: 1),
      Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
    ],
  );
}

class _AdventureCard extends StatelessWidget {
  final AdventureItem item;

  const _AdventureCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final cardWidth = size.width * 0.4;
    final cardHeight = (size.height * 0.23).clamp(170.0, 210.0);
    final footerHeight = size.height * 0.04;
    final bannerHeight = size.height * 0.055;

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => AdventureDestinationsScreen(adventure: item)),
      ),
      child: _NeuCard(
        width: cardWidth,
        height: cardHeight,
        margin: const EdgeInsets.only(right: 14, top: 4, bottom: 8),
        child: Stack(
          children: [
            Positioned.fill(
              child: Hero(
                tag: 'adventure-${item.title}',
                child: Image.network(item.imageUrl, fit: BoxFit.cover,
                    opacity: const AlwaysStoppedAnimation(0.85)),
              ),
            ),
            Positioned(
              top: 10, left: 10,
              child: _Badge(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 12),
                    const SizedBox(width: 3),
                    Text(item.rating, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: footerHeight, left: 0, right: 0,
              child: _FrostedBanner(
                title: item.title,
                height: bannerHeight,
                fontSize: 13,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              ),
            ),
            Positioned(
              bottom: 0, left: 0, right: 0,
              child: Container(
                height: footerHeight,
                color: AppColors.deeper,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    Text(item.cost,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final Map<String, String?> filter;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({required this.filter, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final emoji = filter['emoji'];
    final hasEmoji = emoji != null && emoji.isNotEmpty;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 12, top: 4, bottom: 4),
        padding: EdgeInsets.symmetric(horizontal: isSelected ? 20 : 16, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.base,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.white.withOpacity(isSelected ? 0.28 : 0.08), width: 0.8,
          ),
          boxShadow: isSelected
              ? [
            const BoxShadow(color: AppColors.dark, blurRadius: 6, offset: Offset(3, 3)),
            BoxShadow(color: AppColors.light.withOpacity(0.9), blurRadius: 6, offset: const Offset(-3, -3)),
          ]
              : [
            const BoxShadow(color: AppColors.dark, blurRadius: 4, offset: Offset(-2, -2)),
            BoxShadow(color: AppColors.light.withOpacity(0.6), blurRadius: 4, offset: const Offset(2, 2)),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (hasEmoji) ...[
              Text(emoji, style: TextStyle(fontSize: isSelected ? 16 : 12)),
              const SizedBox(width: 8),
            ],
            Text(
              filter['name'] ?? '',
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.white.withOpacity(0.40),
                fontSize: isSelected ? 16 : 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;
  static const _icons = [Icons.map_outlined, Icons.location_on_outlined, Icons.person_outlined];

  const _BottomNavBar({required this.selectedIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isGhost = selectedIndex == 1;
    final size = MediaQuery.sizeOf(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: size.width * 0.06, vertical: size.height * 0.015),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: size.height * 0.075,
        decoration: BoxDecoration(
          color: isGhost ? Colors.transparent : AppColors.base,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: isGhost ? Colors.transparent : Colors.white.withOpacity(0.10), width: 0.8),
          boxShadow: isGhost
              ? []
              : [
            const BoxShadow(color: AppColors.dark, blurRadius: 12, offset: Offset(6, 6)),
            BoxShadow(color: AppColors.light.withOpacity(0.8), blurRadius: 12, offset: const Offset(-6, -6)),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(_icons.length, (i) {
              final sel = selectedIndex == i;
              return Expanded(
                child: GestureDetector(
                  onTap: () => onTap(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: double.infinity,
                    margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: sel
                          ? (isGhost ? Colors.black.withOpacity(0.25) : AppColors.inset)
                          : Colors.transparent,
                      boxShadow: (sel && !isGhost)
                          ? const [
                        BoxShadow(color: Color(0xFF090E21), blurRadius: 4, offset: Offset(2, 2)),
                        BoxShadow(color: Color(0xFF2B3B75), blurRadius: 4, offset: Offset(-2, -2)),
                      ]
                          : null,
                    ),
                    child: Center(
                      child: Icon(
                        _icons[i],
                        color: sel ? Colors.white : (isGhost ? Colors.white70 : Colors.white38),
                        size: 24,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class LayoutSample extends ConsumerStatefulWidget {
  final VoidCallback onMenuPressed;
  const LayoutSample({super.key, required this.onMenuPressed});

  @override
  ConsumerState<LayoutSample> createState() => _LayoutSampleState();
}

class _LayoutSampleState extends ConsumerState<LayoutSample> {
  int _navIndex = 0;
  int _filterIndex = 0;
  int _carouselIndex = 0;

  static const _filters = [
    {'name': 'All', 'emoji': '🗺'},
    {'name': 'Mountains', 'emoji': '🏔'},
    {'name': 'Beaches', 'emoji': '🏝'},
    {'name': 'Deserts', 'emoji': '🏜'},
    {'name': 'Religious', 'emoji': '🛕'},
    {'name': 'Treks', 'emoji': '🥾'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.base,
      extendBody: true,
      body: IndexedStack(
        index: _navIndex,
        children: [
          SafeArea(child: _buildHomeContent(context)),
          const Trending(),
          SafeArea(child: ExploreGroupsScreen(onMenuTapped: widget.onMenuPressed)),
        ],
      ),
      bottomNavigationBar: _BottomNavBar(
        selectedIndex: _navIndex,
        onTap: (i) => setState(() => _navIndex = i),
      ),
    );
  }

  Widget _buildHomeContent(BuildContext context) {
    final destAsync = ref.watch(destinationsProvider);
    final advAsync = ref.watch(adventuresProvider);

    if (destAsync.isLoading || advAsync.isLoading) {
      return const Center(child: CircularProgressIndicator(color: Colors.white));
    }

    final repo = ref.read(homeRepositoryProvider);
    final allDest = (destAsync.hasValue && destAsync.value!.isNotEmpty) ? destAsync.value! : repo.getDestinations();
    final allAdv = (advAsync.hasValue && advAsync.value!.isNotEmpty) ? advAsync.value! : repo.getAdventures();

    final category = _filters[_filterIndex]['name'] ?? 'All';
    final destinations = category == 'All'
        ? allDest
        : allDest.where((d) => d.category == category).toList();
    final adventures = category == 'All'
        ? allAdv
        : allAdv.where((a) => a.tags.contains(category)).toList();

    final size = MediaQuery.sizeOf(context);
    final hPad = size.width * 0.04;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: hPad),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: size.height * 0.01),
          _HeroHeader(onMenuTapped: widget.onMenuPressed),
          SizedBox(height: size.height * 0.02),

          SizedBox(
            height: size.height * 0.055,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _filters.length,
              itemBuilder: (_, i) => _FilterChip(
                filter: _filters[i],
                isSelected: _filterIndex == i,
                onTap: () => setState(() { _filterIndex = i; _carouselIndex = 0; }),
              ),
            ),
          ),
          SizedBox(height: size.height * 0.02),

          if (destinations.isEmpty)
            Container(
              height: size.height * 0.25,
              alignment: Alignment.center,
              child: const Text('No destinations found.', style: TextStyle(color: Colors.white70, fontSize: 16)),
            )
          else ...[
            CarouselSlider.builder(
              itemCount: destinations.length,
              options: CarouselOptions(
                height: (size.height * 0.29).clamp(260.0, 320.0),
                viewportFraction: 0.85,
                enableInfiniteScroll: false,
                padEnds: false,
                onPageChanged: (i, _) => setState(() => _carouselIndex = i),
              ),
              itemBuilder: (_, i, __) => GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => TripDetailsScreen(destination: destinations[i])),
                ),
                child: DestinationContainer(destination: destinations[i]),
              ),
            ),
            SizedBox(height: size.height * 0.015),
            _CarouselIndicators(total: destinations.length, current: _carouselIndex),
          ],

          if (adventures.isNotEmpty) ...[
            SizedBox(height: size.height * 0.02),
            const Text('Adventures', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: size.height * 0.012),
            SizedBox(
              height: (size.height * 0.23).clamp(180.0, 220.0),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: adventures.length,
                itemBuilder: (_, i) => _AdventureCard(item: adventures[i]),
              ),
            ),
          ],

          SizedBox(height: size.height * 0.12),
        ],
      ),
    );
  }
}

class _CarouselIndicators extends StatelessWidget {
  final int total;
  final int current;
  const _CarouselIndicators({required this.total, required this.current});

  @override
  Widget build(BuildContext context) {
    if (total == 0) return const SizedBox.shrink();

    if (total <= 5) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(total, (i) => _buildDot(i == current)),
      );
    }

    double shift = 0;

    if (current >= 2) {
      shift = 16.0 * (current - 2);
    }

    final double maxShift = 16.0 * (total - 5);
    if (shift > maxShift) {
      shift = maxShift;
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ClipRect(
          child: SizedBox(
            width: 96,
            height: 8,
            child: Stack(
              children: [
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOutCubic,
                  left: -shift,
                  top: 0,
                  bottom: 0,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(total, (i) => _buildDot(i == current)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }


  Widget _buildDot(bool isSelected) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 8,
      width: isSelected ? 24 : 8,
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : Colors.white.withOpacity(0.3),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

class AppRoot extends StatefulWidget {
  const AppRoot({super.key});

  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  final _drawerCtrl = ZoomDrawerController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return ZoomDrawer(
      controller: _drawerCtrl,
      menuScreen: const AppDrawerMenu(),
      mainScreen: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            const BoxShadow(color: AppColors.dark, blurRadius: 8, offset: Offset(-4, -4)),
            BoxShadow(color: AppColors.light.withOpacity(0.6), blurRadius: 8, offset: const Offset(4, 4)),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: LayoutSample(onMenuPressed: () => _drawerCtrl.toggle?.call()),
        ),
      ),
      borderRadius: 24.0,
      showShadow: true,
      drawerShadowsBackgroundColor: const Color(0xFF162047),
      angle: 8.0,
      mainScreenScale: 0.35,
      slideWidth: size.width * 0.65,
      menuBackgroundColor: AppColors.deeper,
    );
  }
}