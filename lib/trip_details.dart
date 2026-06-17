import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'models/destination_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'home.dart';

class TripDetailsScreen extends StatefulWidget {
  final Destination destination;

  const TripDetailsScreen({super.key, required this.destination});

  @override
  State<TripDetailsScreen> createState() => _TripDetailsScreenState();
}

class _TripDetailsScreenState extends State<TripDetailsScreen> {
  final Color backgroundColor = const Color(0xFF1B2754);
  final Color accentColor = const Color(0xFF4A7DFF);

  final FirebaseFirestore _firestore = FirebaseFirestore.instanceFor(
    app: FirebaseFirestore.instance.app,
    databaseId: 'default',
  );

  int _selectedStars = 0;
  bool _isSubmitting = false;
  bool _hasRated = false;

  BoxDecoration _neumorphicBox({double borderRadius = 16}) {
    return BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(color: Colors.white.withOpacity(0.12), width: 1.0),
      boxShadow: [
        BoxShadow(
          color: const Color(0xFF090E21).withOpacity(0.8),
          blurRadius: 14,
          spreadRadius: -3,
          offset: const Offset(6, 6),
        ),
        BoxShadow(
          color: const Color(0xFF2B3B75).withOpacity(0.8),
          blurRadius: 14,
          spreadRadius: -3,
          offset: const Offset(-6, -6),
        ),
      ],
    );
  }

  BoxDecoration _insetBox({double borderRadius = 12}) {
    return BoxDecoration(
      color: const Color(0xFF141D40),
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(color: Colors.white.withOpacity(0.05), width: 1.0),
    );
  }

  Future<void> _submitRating() async {
    if (_selectedStars == 0) return;
    setState(() => _isSubmitting = true);

    try {
      final docRef = _firestore
          .collection('destinations')
          .doc(widget.destination.locationName);

      await _firestore.runTransaction((transaction) async {
        final snapshot = await transaction.get(docRef);

        if (!snapshot.exists) {
          double initialAvg = double.tryParse(widget.destination.rating) ?? 4.5;
          int initialCount = int.tryParse(widget.destination.reviewCount.replaceAll(',', '')) ?? 100;
          double newAvg = ((initialAvg * initialCount) + _selectedStars) / (initialCount + 1);

          transaction.set(docRef, {
            'averageRating': newAvg,
            'ratingCount': initialCount + 1,
          });
        } else {
          final data = snapshot.data() as Map<String, dynamic>;
          double currentAvg = (data['averageRating'] as num?)?.toDouble() ?? 0.0;
          int currentCount = (data['ratingCount'] as num?)?.toInt() ?? 0;
          double newAvg = ((currentAvg * currentCount) + _selectedStars) / (currentCount + 1);

          transaction.set(docRef, {
            'averageRating': newAvg,
            'ratingCount': currentCount + 1,
          }, SetOptions(merge: true));
        }
      });

      setState(() {
        _hasRated = true;
        _isSubmitting = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Thank you for rating!'), backgroundColor: Colors.green),
        );
      }
    } catch (e) {
      setState(() => _isSubmitting = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.redAccent),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeroSection(context),
            _buildMainDetails(),
            _buildInfoGrid(),
            _buildHighlights(context),
            _buildRatingSection(),
            _buildRouteOverviewCard(context),
            _buildNearbyAttractions(context),
            _buildTravelTips(),
            const SizedBox(height: 32),
            const Divider(color: Colors.white12, thickness: 1),
            const SizedBox(height: 24),
            _buildItineraryHeader(),
            _buildItinerarySummaryCard(),
            _buildItineraryMapCard(context),
            _buildTabs(),
            ..._buildDynamicItinerary(),
            _buildTripEssentials(context),
            _buildFooterBanner(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildRatingSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: _neumorphicBox(borderRadius: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Rate your experience", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 12),
            if (_hasRated)
              Row(
                children: [
                  const Icon(Icons.check_circle, color: Colors.greenAccent, size: 20),
                  const SizedBox(width: 8),
                  Text("You rated this $_selectedStars stars", style: const TextStyle(color: Colors.white70)),
                ],
              )
            else
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: List.generate(5, (index) {
                      return GestureDetector(
                        onTap: () => setState(() => _selectedStars = index + 1),
                        child: Padding(
                          padding: const EdgeInsets.only(right: 4.0),
                          child: Icon(
                            index < _selectedStars ? Icons.star : Icons.star_border,
                            color: index < _selectedStars ? Colors.amber : Colors.white30,
                            size: 32,
                          ),
                        ),
                      );
                    }),
                  ),
                  ElevatedButton(
                    onPressed: _selectedStars > 0 && !_isSubmitting ? _submitRating : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accentColor,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                    child: _isSubmitting
                        ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                        : const Text("Submit", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  )
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final heroHeight = size.height * 0.42;

    return Stack(
      children: [
        Hero(
          tag: 'hero-image-${widget.destination.locationName}',
          child: SizedBox(
            height: heroHeight,
            width: double.infinity,
            child: Image.network(
              widget.destination.imageUrl,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(
          height: heroHeight,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.black.withOpacity(0.4), Colors.transparent, backgroundColor],
            ),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.arrow_back, color: Colors.white, size: 28)),
                Row(
                  children: [
                    Consumer(
                      builder: (context, ref, child) {
                        final isFav = ref.watch(favoritesProvider).contains(widget.destination.locationName);

                        return GestureDetector(
                          onTap: () {
                            ref.read(favoritesProvider.notifier).toggleFavorite(widget.destination.locationName);
                          },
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
                              size: 28,
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 16),
                    const Icon(Icons.ios_share, color: Colors.white, size: 28),
                  ],
                )
              ],
            ),
          ),
        ),
        Positioned(
          bottom: size.height * 0.025,
          left: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: Colors.black.withOpacity(0.45), borderRadius: BorderRadius.circular(20)),
            child: Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 16),
                const SizedBox(width: 6),
                Text("${widget.destination.rating} (${widget.destination.reviewCount})", style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMainDetails() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.destination.locationName, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.location_on_outlined, color: Colors.white.withOpacity(0.6), size: 18),
              const SizedBox(width: 4),
              Text("${widget.destination.locationName}, India", style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14)),
            ],
          ),
          const SizedBox(height: 16),
          Text(widget.destination.description, style: TextStyle(color: Colors.white.withOpacity(0.85), fontSize: 15, height: 1.4)),
          const SizedBox(height: 8),
          Text("Read more", style: TextStyle(color: accentColor, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildInfoGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _infoItem(Icons.calendar_today, "Best Time", widget.destination.bestTime),
          _infoItem(Icons.wb_sunny_outlined, "Weather", widget.destination.weather),
          _infoItem(Icons.access_time, "Duration", "${widget.destination.days} Days"),
          _infoItem(Icons.category, "Category", widget.destination.category),
        ],
      ),
    );
  }

  Widget _infoItem(IconData icon, String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.white.withOpacity(0.6), size: 14),
            const SizedBox(width: 4),
            Text(title, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 12)),
          ],
        ),
        const SizedBox(height: 4),
        Text(subtitle, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildHighlights(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text("Highlights", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                _highlightBox(context, Icons.photo_camera_outlined, "Views"),
                _highlightBox(context, Icons.local_dining_outlined, "Local Food"),
                _highlightBox(context, Icons.hiking_outlined, widget.destination.topAdventure),
                _highlightBox(context, Icons.nature_people_outlined, "Nature"),
                _highlightBox(context, Icons.security_outlined, "Safe"),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _highlightBox(BuildContext context, IconData icon, String label) {
    final size = MediaQuery.sizeOf(context);
    return Container(
      width: size.width * 0.22,
      margin: const EdgeInsets.only(right: 14, top: 4, bottom: 8),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: _neumorphicBox(borderRadius: 16),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 24),
          const SizedBox(height: 8),
          Text(label, textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 11)),
        ],
      ),
    );
  }

  List<Widget> _buildDynamicItinerary() {
    int totalDays = int.tryParse(widget.destination.days.replaceAll(RegExp(r'[^0-9]'), '')) ?? 3;
    List<Widget> dayCards = [];

    for (int i = 1; i <= totalDays; i++) {
      String title = "Sightseeing & Exploration";
      IconData icon = Icons.explore_outlined;

      if (i == 1) {
        title = "Arrival & Check-in";
        icon = Icons.flight_land_outlined;
      } else if (i == totalDays) {
        title = "Departure";
        icon = Icons.flight_takeoff_outlined;
      }

      dayCards.add(_buildDayTimeline(
        dayNum: "$i",
        dayTitle: title,
        location: widget.destination.locationName,
        headerIcon: icon,
        events: [
          {"time": "09:00 AM", "task": i == 1 ? "Arrive at Destination" : "Breakfast"},
          {"time": "11:00 AM", "task": i == totalDays ? "Check-out & Travel" : "Local Guided Tour & Activities"},
          if (i != totalDays) {"time": "07:00 PM", "task": "Dinner & Leisure Time"},
        ],
      ));
    }
    return dayCards;
  }

  Widget _buildRouteOverviewCard(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Route Overview", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
              Text("View Map", style: TextStyle(color: accentColor, fontWeight: FontWeight.bold, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            height: size.height * 0.18,
            decoration: _neumorphicBox(borderRadius: 16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: CustomPaint(
                painter: _RoutePainter(accentColor),
                child: Container(color: const Color(0xFF141D40)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNearbyAttractions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Nearby Attractions", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _attractionChip("🏔️ Viewpoint"),
                _attractionChip("🍽️ Local Food"),
                _attractionChip("🏛️ Heritage Site"),
                _attractionChip("🌊 Waterfall"),
                _attractionChip("🛕 Temple"),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _attractionChip(String label) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: _neumorphicBox(borderRadius: 20),
      child: Text(label, style: const TextStyle(color: Colors.white70, fontSize: 13)),
    );
  }

  Widget _buildTravelTips() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Travel Tips", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 12),
          _tipRow(Icons.wb_sunny_outlined, "Carry sunscreen and light layers for temperature shifts."),
          _tipRow(Icons.local_atm_outlined, "Keep cash handy — many local vendors don't accept cards."),
          _tipRow(Icons.health_and_safety_outlined, "Carry a basic first-aid kit and any personal medications."),
        ],
      ),
    );
  }

  Widget _tipRow(IconData icon, String tip) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: accentColor, size: 18),
          const SizedBox(width: 10),
          Expanded(child: Text(tip, style: TextStyle(color: Colors.white.withOpacity(0.75), fontSize: 13, height: 1.4))),
        ],
      ),
    );
  }

  Widget _buildItineraryHeader() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      child: Text("Your Itinerary", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
    );
  }

  Widget _buildItinerarySummaryCard() {
    int totalDays = int.tryParse(widget.destination.days.replaceAll(RegExp(r'[^0-9]'), '')) ?? 3;
    int nights = totalDays - 1;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Container(
        decoration: _neumorphicBox(borderRadius: 16),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(widget.destination.locationName, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: accentColor.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
                    child: Text(widget.destination.pace, style: TextStyle(color: accentColor, fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
            const Divider(color: Colors.white12, height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _itineraryTag(Icons.calendar_month_outlined, "$totalDays Days / $nights Nights"),
                  Container(width: 1, height: 16, color: Colors.white12),
                  _itineraryTag(Icons.map_outlined, "Leisure Trip"),
                  Container(width: 1, height: 16, color: Colors.white12),
                  _itineraryTag(Icons.people_outline, "Group / Couple"),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildItineraryMapCard(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Container(
        height: size.height * 0.14,
        decoration: _insetBox(borderRadius: 12),
        child: Center(
          child: Text("📍 Interactive Map Coming Soon", style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 13)),
        ),
      ),
    );
  }

  Widget _itineraryTag(IconData icon, String label) {
    return Row(children: [Icon(icon, color: Colors.white.withOpacity(0.6), size: 14), const SizedBox(width: 4), Text(label, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 11))]);
  }

  Widget _buildTabs() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Row(
        children: [
          Expanded(child: Column(children: [Text("Itinerary", style: TextStyle(color: accentColor, fontWeight: FontWeight.bold)), const SizedBox(height: 8), Container(height: 2, color: accentColor)])),
          Expanded(child: Column(children: [Text("Inclusions", style: TextStyle(color: Colors.white.withOpacity(0.6), fontWeight: FontWeight.bold)), const SizedBox(height: 8), Container(height: 2, color: Colors.transparent)])),
        ],
      ),
    );
  }

  Widget _buildDayTimeline({required String dayNum, required String dayTitle, required String location, required IconData headerIcon, required List<Map<String, String>> events}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: _neumorphicBox(borderRadius: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: accentColor, shape: BoxShape.circle), child: Text(dayNum, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Day $dayNum  $dayTitle", style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 2),
                      Row(children: [Icon(Icons.location_on_outlined, color: Colors.white.withOpacity(0.6), size: 12), const SizedBox(width: 4), Text(location, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 12))])
                    ],
                  ),
                ),
                Icon(headerIcon, color: Colors.white.withOpacity(0.6)),
              ],
            ),
            const SizedBox(height: 16),
            ...events.asMap().entries.map((entry) {
              int idx = entry.key;
              Map<String, String> event = entry.value;
              bool isLast = idx == events.length - 1;
              return _buildTimelineEventRow(event['time']!, event['task']!, isLast);
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineEventRow(String time, String task, bool isLast) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 8),
        Column(
          children: [
            Container(width: 8, height: 8, margin: const EdgeInsets.only(top: 4), decoration: BoxDecoration(color: Colors.white.withOpacity(0.6), shape: BoxShape.circle)),
            if (!isLast) Container(width: 1, height: 30, color: Colors.white.withOpacity(0.2)),
            if (isLast) const SizedBox(height: 8),
          ],
        ),
        const SizedBox(width: 16),
        SizedBox(width: 65, child: Text(time, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 12))),
        Expanded(child: Text(task, style: const TextStyle(color: Colors.white, fontSize: 13))),
      ],
    );
  }

  Widget _buildTripEssentials(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Trip Essentials", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _essentialItem(Icons.badge_outlined, "ID Proof"),
                _essentialItem(Icons.sanitizer_outlined, "Sunscreen"),
                _essentialItem(Icons.battery_charging_full_outlined, "Power Bank"),
                _essentialItem(Icons.checkroom_outlined, "Comfortable\nClothes"),
                _essentialItem(Icons.water_drop_outlined, "Water\nBottle"),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _essentialItem(IconData icon, String label) {
    return Container(
      margin: const EdgeInsets.only(right: 14, top: 4, bottom: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: _neumorphicBox(borderRadius: 12),
            child: Icon(icon, color: Colors.white.withOpacity(0.6), size: 20),
          ),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildFooterBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        padding: const EdgeInsets.all(20),
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: _neumorphicBox(borderRadius: 16).copyWith(
          gradient: const LinearGradient(colors: [Color(0xFF23326B), Color(0xFF141D40)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Explore the world like never before!", style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text("Plan smart. Travel safe. Create memories.", style: TextStyle(color: Colors.white70, fontSize: 11)),
                ],
              ),
            ),
            Icon(Icons.explore, color: accentColor, size: 40),
          ],
        ),
      ),
    );
  }
}

class _RoutePainter extends CustomPainter {
  final Color lineColor;

  _RoutePainter(this.lineColor);

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = lineColor.withOpacity(0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    Path path = Path();
    path.moveTo(size.width * 0.15, size.height * 0.65);
    path.quadraticBezierTo(size.width * 0.30, size.height * 0.10, size.width * 0.45, size.height * 0.25);
    path.quadraticBezierTo(size.width * 0.55, size.height * 0.50, size.width * 0.65, size.height * 0.75);
    path.quadraticBezierTo(size.width * 0.80, size.height * 0.90, size.width * 0.90, size.height * 0.40);

    const double dashWidth = 6.0;
    const double dashSpace = 4.0;
    double distance = 0.0;

    for (ui.PathMetric pathMetric in path.computeMetrics()) {
      while (distance < pathMetric.length) {
        canvas.drawPath(
          pathMetric.extractPath(distance, distance + dashWidth),
          paint,
        );
        distance += dashWidth + dashSpace;
      }
      distance = 0.0;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}