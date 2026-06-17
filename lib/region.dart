import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:packmeup/models/destination_model.dart';
import 'home.dart';
import 'trip_details.dart';
import 'package:packmeup/models/travel_group.dart';
import 'package:packmeup/repositories/group_repo.dart';
import 'package:packmeup/group_details.dart';
import 'package:packmeup/favorites_screen.dart';

IconData _getFeatureIcon(String iconName) {
  switch (iconName) {
    case 'landscape': return Icons.landscape_outlined;
    case 'sailing': return Icons.sailing_outlined;
    case 'houseboat': return Icons.houseboat_outlined;
    case 'forest': return Icons.forest_outlined;
    case 'beach': return Icons.beach_access_outlined;
    case 'surfing': return Icons.surfing_outlined;
    case 'sunset': return Icons.wb_twilight_outlined;
    case 'temple': return Icons.temple_hindu_outlined;
    case 'water': return Icons.water_drop_outlined;
    case 'festival': return Icons.festival_outlined;
    case 'explore': return Icons.explore_outlined;
    case 'restaurant': return Icons.restaurant_outlined;
    case 'camera':
    default: return Icons.camera_alt_outlined;
  }
}

class Region extends ConsumerStatefulWidget {
  final DestinationDetails destination;

  const Region({super.key, required this.destination});

  @override
  ConsumerState<Region> createState() => _RegionState();
}

class _RegionState extends ConsumerState<Region> {
  int _selectedTabIndex = 0;

  static const _kBg = Color(0xFF1B2754);
  static const _kShadowDark = Color(0xFF0A1026);
  static const _kShadowLight = Color(0xFF2C3C7A);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: _kBg,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: size.height * 0.52,
            pinned: true,
            backgroundColor: _kBg,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                      tag: 'hero-first-${widget.destination.name}',
                      child: Image.network(widget.destination.heroImageUrl, fit: BoxFit.cover)),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          _kBg.withOpacity(0.0),
                          _kBg.withOpacity(0.85),
                          _kBg,
                        ],
                        stops: const [0.0, 0.45, 0.80, 1.0],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: size.height * 0.02,
                    left: 0,
                    right: 0,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.destination.name,
                                style: const TextStyle(
                                  fontSize: 42,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: -0.5,
                                  height: 1.1,
                                ),
                              ),
                              SizedBox(height: size.height * 0.01),
                              Text(
                                '"${widget.destination.quote}"',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.8),
                                  fontStyle: FontStyle.italic,
                                  fontSize: 15,
                                  height: 1.3,
                                ),
                              ),
                              SizedBox(height: size.height * 0.02),
                              _buildImagesButton(),
                            ],
                          ),
                        ),
                        SizedBox(height: size.height * 0.035),
                        if (widget.destination.features.isNotEmpty)
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: widget.destination.features.map((feature) {
                                return Expanded(
                                  child: _buildFeatureIcon(
                                      _getFeatureIcon(feature['icon'] ?? ''),
                                      feature['label'] ?? ''
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: _buildTabBar(size),
          ),
          SliverToBoxAdapter(child: SizedBox(height: size.height * 0.01)),
          if (_selectedTabIndex == 0)
            _buildDestinationsList(size)
          else
            _buildGroupsList(size),
          SliverToBoxAdapter(child: SizedBox(height: size.height * 0.08)),
        ],
      ),
    );
  }

  Widget _buildTabBar(Size size) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: size.width * 0.05, vertical: size.height * 0.02),
      child: Container(
        height: size.height * 0.065,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: _kBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
          boxShadow: [
            const BoxShadow(color: _kShadowDark, blurRadius: 4, offset: Offset(-2, -2)),
            BoxShadow(color: _kShadowLight.withOpacity(0.6), blurRadius: 4, offset: const Offset(2, 2)),
          ],
        ),
        child: Row(
          children: [
            Expanded(child: _buildSegmentButton(0, 'Trips', Icons.place_outlined)),
            Expanded(child: _buildSegmentButton(1, 'Groups', Icons.groups_outlined)),
          ],
        ),
      ),
    );
  }

  Widget _buildSegmentButton(int index, String title, IconData icon) {
    final isSelected = _selectedTabIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTabIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
        height: double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? _kBg : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          boxShadow: isSelected
              ? [
            const BoxShadow(color: _kShadowDark, blurRadius: 4, offset: Offset(3, 3)),
            BoxShadow(color: _kShadowLight, blurRadius: 4, offset: Offset(-3, -3)),
          ]
              : [],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isSelected ? Colors.blueAccent : Colors.white54, size: 16),
            const SizedBox(width: 8),
            Text(title, style: TextStyle(
              color: isSelected ? Colors.blueAccent : Colors.white54,
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildDestinationsList(Size size) {
    if (widget.destination.packages.isEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.only(top: size.height * 0.06),
          child: Center(
            child: Column(
              children: [
                Icon(Icons.explore_off_outlined, color: Colors.white.withOpacity(0.3), size: size.width * 0.12),
                SizedBox(height: size.height * 0.02),
                Text(
                  "No packages currently available for ${widget.destination.name}.",
                  style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate(
            (context, index) => _buildTripCard(context, widget.destination.packages[index], size),
        childCount: widget.destination.packages.length,
      ),
    );
  }

  Widget _buildGroupsList(Size size) {
    final groupsAsync = ref.watch(localGroupsStreamProvider);

    return groupsAsync.when(
      loading: () => SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.only(top: size.height * 0.06),
          child: const Center(child: CircularProgressIndicator(color: Colors.blueAccent)),
        ),
      ),
      error: (e, _) => const SliverToBoxAdapter(
        child: Center(child: Text('Error loading groups', style: TextStyle(color: Colors.white))),
      ),
      data: (groups) {
        final localGroups = groups.where((g) {
          return g.destination.toLowerCase().contains(widget.destination.name.toLowerCase());
        }).toList();

        if (localGroups.isEmpty) {
          return SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(top: size.height * 0.06),
              child: Center(
                child: Column(
                  children: [
                    Icon(Icons.groups_outlined, color: Colors.white.withOpacity(0.3), size: size.width * 0.12),
                    SizedBox(height: size.height * 0.02),
                    Text(
                      "No travel groups heading to ${widget.destination.name} yet.",
                      style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        return SliverList(
          delegate: SliverChildBuilderDelegate(
                (context, index) => _buildGroupCard(localGroups[index], size),
            childCount: localGroups.length,
          ),
        );
      },
    );
  }

  Widget _buildGroupCard(TravelGroup group, Size size) {
    final isBookmarked = ref.watch(bookmarkedGroupsProvider).contains(group.id);

    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => GroupDetailsScreen(group: group))),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: size.width * 0.05, vertical: size.height * 0.012),
        height: size.height * 0.19,
        decoration: BoxDecoration(
          color: const Color(0xFF131D3B),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white.withOpacity(0.05), width: 1),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 15, offset: const Offset(0, 8)),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: size.width * 0.35,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  bottomLeft: Radius.circular(24),
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      (group.imageUrl != null && group.imageUrl!.isNotEmpty)
                          ? group.imageUrl!
                          : 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=200',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: const Color(0xFF1B2754),
                        child: const Icon(Icons.broken_image, color: Colors.white54),
                      ),
                    ),
                    Positioned(
                      top: 12,
                      left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1B2754).withOpacity(0.9),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.groups, size: 10, color: Colors.blueAccent),
                            SizedBox(width: 4),
                            Text("Squad", style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            group.groupName.isEmpty ? 'Untitled Group' : group.groupName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => ref.read(bookmarkedGroupsProvider.notifier).toggleBookmark(group.id),
                          child: Icon(
                            isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                            color: isBookmarked ? Colors.white : Colors.white54,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: size.height * 0.015),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: const BoxDecoration(color: Color(0xFF1E2D5A), shape: BoxShape.circle),
                                child: const Icon(Icons.calendar_today_outlined, color: Colors.white, size: 12),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Duration", style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 10)),
                                    const SizedBox(height: 2),
                                    Text(
                                      group.totalDuration.isNotEmpty ? group.totalDuration : 'Flexible',
                                      style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
                                      maxLines: 2, overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: const BoxDecoration(color: Color(0xFF1E2D5A), shape: BoxShape.circle),
                                child: const Icon(Icons.flight_takeoff_rounded, color: Colors.white, size: 12),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Starts", style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 10)),
                                    const SizedBox(height: 2),
                                    Text(
                                      _formatDate(group.startDate),
                                      style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
                                      maxLines: 1, overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: size.height * 0.015),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final boxWidth = constraints.maxWidth == double.infinity ? 200.0 : constraints.maxWidth;
                        const dashWidth = 3.0;
                        const dashHeight = 1.0;
                        final dashCount = (boxWidth / (2 * dashWidth)).floor();
                        return Flex(
                          direction: Axis.horizontal,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(dashCount, (_) => SizedBox(
                            width: dashWidth, height: dashHeight,
                            child: DecoratedBox(decoration: BoxDecoration(color: Colors.white.withOpacity(0.2))),
                          )),
                        );
                      },
                    ),
                    SizedBox(height: size.height * 0.01),
                    Text('₹${group.price.toInt()}', style: const TextStyle(color: Colors.greenAccent, fontSize: 14, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'Flexible';
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${date.day} ${months[date.month - 1]}';
  }

  Widget _buildImagesButton() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8.0, sigmaY: 8.0),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.25),
                Colors.white.withOpacity(0.05),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withOpacity(0.35),
              width: 1.0,
            ),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Images", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
              SizedBox(width: 4),
              Icon(Icons.arrow_forward_ios, size: 12, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureIcon(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white70, size: 28),
        const SizedBox(height: 8),
        Text(label, textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 11)),
      ],
    );
  }

  Widget _buildTripCard(BuildContext context, Destination trip, Size size) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => TripDetailsScreen(destination: trip),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: size.width * 0.05, vertical: size.height * 0.012),
        height: size.height * 0.19,
        decoration: BoxDecoration(
          color: const Color(0xFF131D3B),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white.withOpacity(0.05), width: 1),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 15, offset: const Offset(0, 8)),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: size.width * 0.35,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  bottomLeft: Radius.circular(24),
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      trip.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: const Color(0xFF1B2754),
                        child: const Icon(Icons.broken_image, color: Colors.white54),
                      ),
                    ),
                    Positioned(
                      top: 12,
                      left: 12,
                      child: StreamBuilder<DocumentSnapshot>(
                          stream: FirebaseFirestore.instanceFor(
                            app: FirebaseFirestore.instance.app,
                            databaseId: 'default',
                          ).collection('destinations').doc(trip.locationName).snapshots(),
                          builder: (context, snapshot) {
                            String displayAvg = trip.rating;
                            String displayCount = trip.reviewCount;
                            if (snapshot.hasData && snapshot.data!.exists) {
                              final data = snapshot.data!.data() as Map<String, dynamic>;
                              double avg = data['averageRating']?.toDouble() ?? (double.tryParse(trip.rating.toString()) ?? 0.0);
                              int count = data['ratingCount']?.toInt() ?? (int.tryParse(trip.reviewCount.toString().replaceAll(RegExp(r'[^0-9]'), '')) ?? 0);
                              displayAvg = avg.toStringAsFixed(1);
                              displayCount = count.toString();
                            }
                            return Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1B2754).withOpacity(0.9),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.star, size: 10, color: Colors.amber),
                                  const SizedBox(width: 4),
                                  Text("$displayAvg ($displayCount)", style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                                ],
                              ),
                            );
                          }
                      ),
                    )
                  ],
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            trip.locationName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ),
                        Consumer(
                          builder: (context, ref, child) {
                            final favorites = ref.watch(favoritesProvider);
                            final isFav = favorites.contains(trip.locationName);
                            return GestureDetector(
                              onTap: () => ref.read(favoritesProvider.notifier).toggleFavorite(trip.locationName),
                              child: Icon(
                                isFav ? Icons.bookmark : Icons.bookmark_border,
                                color: isFav ? Colors.white : Colors.white54,
                                size: 20,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                    SizedBox(height: size.height * 0.015),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: const BoxDecoration(color: Color(0xFF1E2D5A), shape: BoxShape.circle),
                                child: const Icon(Icons.calendar_today_outlined, color: Colors.white, size: 12),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Duration", style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 10)),
                                    const SizedBox(height: 2),
                                    Text(
                                      trip.days.contains('/')
                                          ? "${trip.days.split('/')[0].trim()} D / ${trip.days.split('/')[1].trim()} N"
                                          : "${trip.days} Days",
                                      style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
                                      maxLines: 2, overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: const BoxDecoration(color: Color(0xFF1E2D5A), shape: BoxShape.circle),
                                child: const Icon(Icons.access_time_outlined, color: Colors.white, size: 12),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Pace", style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 10)),
                                    const SizedBox(height: 2),
                                    Text(
                                      trip.pace.replaceAll(RegExp(r'\s*pace\s*', caseSensitive: false), '').trim(),
                                      style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
                                      maxLines: 1, overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: size.height * 0.015),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final boxWidth = constraints.maxWidth == double.infinity ? 200.0 : constraints.maxWidth;
                        const dashWidth = 3.0;
                        const dashHeight = 1.0;
                        final dashCount = (boxWidth / (2 * dashWidth)).floor();
                        return Flex(
                          direction: Axis.horizontal,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(dashCount, (_) => SizedBox(
                            width: dashWidth, height: dashHeight,
                            child: DecoratedBox(decoration: BoxDecoration(color: Colors.white.withOpacity(0.2))),
                          )),
                        );
                      },
                    ),
                    SizedBox(height: size.height * 0.01),
                    Text(trip.cost, style: const TextStyle(color: Colors.greenAccent, fontSize: 14, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}