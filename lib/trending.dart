import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'region.dart';
import 'package:packmeup/models/destination_model.dart';
import 'home.dart';

class Trending extends ConsumerStatefulWidget {
  const Trending({super.key});

  @override
  ConsumerState<Trending> createState() => _FirstState();
}

class _FirstState extends ConsumerState<Trending> {
  List<TrendingLocation> _locations = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        _locations = ref.read(homeRepositoryProvider).getTrendingLocations()..shuffle();
      });
    });
  }

  List<Destination> _resolvePackages(TrendingLocation location) {
    final destAsync = ref.read(destinationsProvider);
    final all = (destAsync.hasValue && destAsync.value!.isNotEmpty)
        ? destAsync.value!
        : ref.read(homeRepositoryProvider).getDestinations();

    if (location.isState) {
      final citySet = location.cities.map((c) => c.toLowerCase()).toSet();
      return all.where((d) => citySet.contains(d.locationName.toLowerCase())).toList();
    } else {
      return all
          .where((d) => d.locationName.toLowerCase().contains(location.name.toLowerCase()))
          .toList();
    }
  }

  void _onDetailsTapped(TrendingLocation location) {
    final packages = _resolvePackages(location);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Region(
          destination: DestinationDetails(
            name: location.name,
            quote: location.quote,
            heroImageUrl: location.imageUrl,
            features: location.features,
            packages: packages,
          ),
        ),
      ),
    );
  }

  Widget _buildPage(TrendingLocation location) {
    final size = MediaQuery.sizeOf(context);

    return Stack(
      fit: StackFit.expand,
      children: [
        Hero(
          tag: 'hero-first-${location.name}',
          child: CachedNetworkImage(
            imageUrl: location.imageUrl,
            fit: BoxFit.cover,
            placeholder: (_, __) => Container(
              color: const Color(0xFF1B2754),
              child: const Center(child: CircularProgressIndicator(color: Colors.white54)),
            ),
            errorWidget: (_, __, ___) => Container(
              color: const Color(0xFF111A3A),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.broken_image_rounded, color: Colors.white30, size: size.width * 0.15),
                    SizedBox(height: size.height * 0.01),
                    const Text('Image Unavailable', style: TextStyle(color: Colors.white30)),
                  ],
                ),
              ),
            ),
          ),
        ),
        Container(color: Colors.black.withOpacity(0.4)),
        Padding(
          padding: EdgeInsets.only(
            top: size.height * 0.25,
            left: size.width * 0.05,
            right: size.width * 0.05,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                location.name,
                style: const TextStyle(
                  fontSize: 48, fontWeight: FontWeight.w900,
                  letterSpacing: -0.5, height: 1.1, color: Colors.white,
                ),
              ),
              SizedBox(height: size.height * 0.02),
              SizedBox(
                width: size.width * 0.65,
                child: Text(
                  '"${location.quote}"',
                  style: const TextStyle(
                    fontStyle: FontStyle.italic, fontSize: 16,
                    fontWeight: FontWeight.w500, color: Colors.white70, height: 1.3,
                  ),
                ),
              ),
              SizedBox(height: size.height * 0.05),
              _DetailsButton(onTap: () => _onDetailsTapped(location)),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_locations.isEmpty) {
      return const Scaffold(
        backgroundColor: Color(0xFF1B2754),
        body: Center(child: CircularProgressIndicator(color: Colors.white54)),
      );
    }
    return Scaffold(
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: _locations.length,
        itemBuilder: (_, i) => _buildPage(_locations[i]),
      ),
    );
  }
}

class _DetailsButton extends StatelessWidget {
  final VoidCallback onTap;
  const _DetailsButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Container(
              width: size.width * 0.35,
              height: size.height * 0.055,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.white.withOpacity(0.3), width: 1.2),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Details', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward_ios, color: Colors.white, size: 14),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}