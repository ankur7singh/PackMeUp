import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:packmeup/models/travel_group.dart';
import 'package:packmeup/join_group.dart';
import 'package:packmeup/favorites_screen.dart';

const _kBackground = Color(0xFF1B2754);
const _kInset = Color(0xFF111A3A);
const _kShadowDark = Color(0xFF0A1026);
const _kShadowLight = Color(0xFF2C3C7A);
const _kAccent = Color(0xFF4A7DFF);
const _kTextPrimary = Colors.white;
const _kTextSecondary = Colors.white70;
const _kGreen = Color(0xFF22C55E);
const _kRed = Color(0xFFEF4444);
const _kDivider = Colors.white12;

BoxDecoration _neuPopDeco({double radius = 16, bool isCircle = false}) => BoxDecoration(
  color: _kBackground,
  shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
  borderRadius: isCircle ? null : BorderRadius.circular(radius),
  boxShadow: [
    const BoxShadow(color: _kShadowDark, blurRadius: 8, offset: Offset(4, 4)),
    BoxShadow(color: _kShadowLight.withOpacity(0.85), blurRadius: 8, offset: const Offset(-4, -4)),
  ],
);

BoxDecoration _neuInsetDeco({double radius = 12, bool isCircle = false}) => BoxDecoration(
  color: _kInset,
  shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
  borderRadius: isCircle ? null : BorderRadius.circular(radius),
  border: Border.all(color: Colors.white.withOpacity(0.05)),
  boxShadow: const [
    BoxShadow(color: _kShadowDark, blurRadius: 6, offset: Offset(3, 3)),
    BoxShadow(color: _kShadowLight, blurRadius: 6, offset: Offset(-3, -3)),
  ],
);

BoxDecoration _neuGradientBtnDeco({double radius = 16}) => BoxDecoration(
  borderRadius: BorderRadius.circular(radius),
  gradient: const LinearGradient(
    colors: [_kShadowLight, _kBackground],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  ),
  boxShadow: [
    BoxShadow(
      color: _kAccent.withOpacity(0.35),
      blurRadius: 14,
      offset: const Offset(0, 6),
    ),
  ],
);

Widget _glassmorphicContainer({
  required Widget child,
  double radius = 12,
  EdgeInsetsGeometry padding = const EdgeInsets.all(0),
}) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(radius),
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: Colors.white.withOpacity(0.15), width: 1),
        ),
        child: child,
      ),
    ),
  );
}

class GroupDetailsScreen extends ConsumerWidget {
  final TravelGroup group;

  const GroupDetailsScreen({super.key, required this.group});

  String _formatDate(DateTime? d) {
    if (d == null) return 'TBD';
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool isBookmarked = ref.watch(bookmarkedGroupsProvider).contains(group.id);
    final Size screenSize = MediaQuery.sizeOf(context);
    final double horizontalPadding = screenSize.width * 0.05;

    return Scaffold(
      backgroundColor: _kBackground,
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 110),
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeader(context, ref, isBookmarked, screenSize),
                const SizedBox(height: 24),
                _buildRouteOverview(horizontalPadding),
                const SizedBox(height: 24),
                if (group.description.isNotEmpty || group.tripType.isNotEmpty || group.category.isNotEmpty) ...[
                  _buildAboutCard(horizontalPadding),
                  const SizedBox(height: 24),
                ],
                _buildQuickStats(horizontalPadding),
                const SizedBox(height: 24),
                if (group.itinerary.isNotEmpty) ...[
                  _ItineraryAccordion(itinerary: group.itinerary, horizontalPadding: horizontalPadding),
                  const SizedBox(height: 24),
                ],
                _buildPreferencesRow(horizontalPadding),
                const SizedBox(height: 24),
                if (group.inclusions.isNotEmpty || group.exclusions.isNotEmpty) ...[
                  _buildInclusionsExclusions(horizontalPadding),
                  const SizedBox(height: 24),
                ],
                _buildRulesAndSafetyCard(horizontalPadding),
                const SizedBox(height: 24),
                _buildHostCard(horizontalPadding),
                const SizedBox(height: 32),
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildBottomBar(context, screenSize),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, WidgetRef ref, bool isBookmarked, Size screenSize) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            Container(
              height: screenSize.height * 0.38,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(group.imageUrl ?? 'https://via.placeholder.com/600x400'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      _kBackground.withOpacity(0.3),
                      Colors.transparent,
                      _kBackground,
                    ],
                    stops: const [0.0, 0.8, 1.0],
                  ),
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: screenSize.width * 0.05, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildIconButton(Icons.arrow_back, () => Navigator.pop(context)),
                    Row(
                      children: [
                        _buildIconButton(
                            isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                                () {
                              ref.read(bookmarkedGroupsProvider.notifier).toggleBookmark(group.id);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(isBookmarked ? 'Removed from favorites' : 'Saved to favorites'),
                                  duration: const Duration(seconds: 1),
                                ),
                              );
                            }
                        ),
                        const SizedBox(width: 16),
                        _buildIconButton(Icons.share_outlined, () {}),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: screenSize.width * 0.05,
              right: screenSize.width * 0.05,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
                  Text(
                    group.groupName.isEmpty ? 'Untitled Trip' : group.groupName,
                    style: const TextStyle(color: _kTextPrimary, fontSize: 28, fontWeight: FontWeight.bold, height: 1.2),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.calendar_today_outlined, color: _kTextSecondary, size: 14),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text('${_formatDate(group.startDate)} - ${_formatDate(group.endDate)}',
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: _kTextSecondary, fontSize: 13, fontWeight: FontWeight.w500)),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text('•', style: TextStyle(color: _kTextSecondary)),
                      ),
                      const Icon(Icons.access_time, color: _kTextSecondary, size: 14),
                      const SizedBox(width: 6),
                      Text(group.totalDuration, style: const TextStyle(color: _kTextSecondary, fontSize: 13, fontWeight: FontWeight.w500)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 28),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: screenSize.width * 0.05),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: _neuInsetDeco(radius: 100),
            child: Row(
              children: [
                const Icon(Icons.location_on, color: _kAccent, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(group.startCity.isNotEmpty ? group.startCity : 'Start',
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: _kTextPrimary, fontSize: 14, fontWeight: FontWeight.bold)),
                ),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(child: Container(height: 1.5, color: _kDivider)),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.0),
                        child: Icon(Icons.arrow_forward, color: _kTextSecondary, size: 16),
                      ),
                      Expanded(child: Container(height: 1.5, color: _kDivider)),
                    ],
                  ),
                ),
                const Icon(Icons.location_on, color: _kAccent, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(group.endDestination.isNotEmpty ? group.endDestination : 'Destination',
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.right,
                      style: const TextStyle(color: _kTextPrimary, fontSize: 14, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildIconButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: _glassmorphicContainer(
        radius: 12,
        padding: const EdgeInsets.all(10),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }

  Widget _buildRouteOverview(double padding) {
    final List<Map<String, dynamic>> routeNodes = [
      {'name': group.startCity.isNotEmpty ? group.startCity : 'Delhi', 'icon': Icons.account_balance},
      {'name': 'Dharamshala', 'icon': Icons.church_outlined},
      {'name': 'Dharmakot', 'icon': Icons.landscape_outlined},
      {'name': 'Barot', 'icon': Icons.park_outlined},
      {'name': group.endDestination.isNotEmpty ? group.endDestination : 'Bir', 'icon': Icons.paragliding_outlined},
    ];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: padding),
      padding: const EdgeInsets.all(24),
      decoration: _neuPopDeco(radius: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.map_outlined, color: _kAccent, size: 20),
              SizedBox(width: 12),
              Text('Route Overview', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 32),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(routeNodes.length * 2 - 1, (index) {
              if (index.isOdd) {
                return Expanded(
                  child: Container(
                    height: 1.5,
                    margin: const EdgeInsets.only(top: 8),
                    color: _kDivider,
                  ),
                );
              }
              final nodeIndex = index ~/ 2;
              return Expanded(
                flex: 2,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: _kBackground,
                        shape: BoxShape.circle,
                        border: Border.all(color: _kAccent, width: 2.5),
                        boxShadow: [
                          BoxShadow(color: _kAccent.withOpacity(0.5), blurRadius: 6),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      routeNodes[nodeIndex]['name'],
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: _kTextPrimary, fontSize: 10, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Icon(routeNodes[nodeIndex]['icon'], color: _kTextSecondary, size: 22),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutCard(double padding) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: padding),
      padding: const EdgeInsets.all(24),
      decoration: _neuPopDeco(radius: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.info_outline, color: _kAccent, size: 20),
              SizedBox(width: 12),
              Text('About this trip', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          if (group.description.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              group.description,
              style: const TextStyle(color: _kTextSecondary, fontSize: 13, height: 1.6),
            ),
          ],
          if (group.tripType.isNotEmpty || group.category.isNotEmpty) ...[
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                if (group.tripType.isNotEmpty) _buildNeumorphicTag(Icons.hiking, group.tripType),
                if (group.category.isNotEmpty) _buildNeumorphicTag(Icons.landscape, group.category),
              ],
            ),
          ]
        ],
      ),
    );
  }

  Widget _buildNeumorphicTag(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: _neuInsetDeco(radius: 20),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: _kAccent, size: 16),
          const SizedBox(width: 8),
          Flexible(
            child: Text(text, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats(double padding) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: padding),
      padding: const EdgeInsets.all(24),
      decoration: _neuPopDeco(radius: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.bar_chart, color: _kAccent, size: 20),
              SizedBox(width: 12),
              Text('Quick Stats', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 24),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: [
                _buildNeuChip(
                    Icons.calendar_today,
                    group.totalDuration.replaceAll(RegExp(r'[^0-9]'), '').isEmpty ? 'TBD' : group.totalDuration.replaceAll(RegExp(r'[^0-9]'), ''),
                    'Days'
                ),
                const SizedBox(width: 16),
                _buildNeuChip(Icons.person_outline, '${group.maxMembers}', 'Capacity'),
                const SizedBox(width: 16),
                _buildNeuChip(Icons.currency_rupee, '₹ ${group.price.toInt()}', 'Per Person'),
                const SizedBox(width: 16),
                _buildNeuChip(Icons.account_balance_wallet_outlined, '₹ ${group.advance.toInt()}', 'Advance'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreferencesRow(double padding) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: padding),
      padding: const EdgeInsets.all(24),
      decoration: _neuPopDeco(radius: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.tune, color: _kAccent, size: 20),
              SizedBox(width: 12),
              Text('Trip Preferences', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 24),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: [
                if (group.difficulty.isNotEmpty) _buildNeuChip(Icons.terrain, group.difficulty, 'Difficulty'),
                if (group.difficulty.isNotEmpty) const SizedBox(width: 16),

                if (group.fitnessLevel.isNotEmpty) _buildNeuChip(Icons.fitness_center, group.fitnessLevel, 'Fitness'),
                if (group.fitnessLevel.isNotEmpty) const SizedBox(width: 16),

                _buildNeuChip(Icons.directions_bus_outlined, group.transport.isNotEmpty ? group.transport : 'Private Bus', 'Transport'),
                const SizedBox(width: 16),
                _buildNeuChip(Icons.hotel_outlined, group.accommodation.isNotEmpty ? group.accommodation : 'Shared Rooms', 'Stay'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNeuChip(IconData icon, String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: _neuInsetDeco(radius: 16),
      child: Row(
        children: [
          Icon(icon, color: _kAccent, size: 22),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: _kTextPrimary, fontSize: 13, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(subtitle, style: const TextStyle(color: _kTextSecondary, fontSize: 11)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildInclusionsExclusions(double padding) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: padding),
      decoration: _neuPopDeco(radius: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (group.inclusions.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.check_circle_outline, color: _kGreen, size: 20),
                      SizedBox(width: 12),
                      Text("What's Included", style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ...group.inclusions.map((item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.check, color: _kGreen, size: 16),
                        const SizedBox(width: 12),
                        Expanded(child: Text(item, style: const TextStyle(color: _kTextSecondary, fontSize: 13, height: 1.4))),
                      ],
                    ),
                  )),
                ],
              ),
            ),
            if (group.exclusions.isNotEmpty) Container(height: 1, color: _kDivider),
          ],
          if (group.exclusions.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.cancel_outlined, color: _kRed, size: 20),
                      SizedBox(width: 12),
                      Text("What's Excluded", style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ...group.exclusions.map((item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.close, color: _kRed, size: 16),
                        const SizedBox(width: 12),
                        Expanded(child: Text(item, style: const TextStyle(color: _kTextSecondary, fontSize: 13, height: 1.4))),
                      ],
                    ),
                  )),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildRulesAndSafetyCard(double padding) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: padding),
      padding: const EdgeInsets.all(24),
      decoration: _neuPopDeco(radius: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.shield_outlined, color: _kAccent, size: 20),
              SizedBox(width: 12),
              Text('Rules & Safety', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              if (group.ageLimit.isNotEmpty) _buildRuleChip(Icons.person, 'Age', group.ageLimit),
              if (group.groupType.isNotEmpty) _buildRuleChip(Icons.groups, 'Type', group.groupType),
              _buildRuleChip(group.smokingAllowed ? Icons.smoking_rooms : Icons.smoke_free, 'Smoking', group.smokingAllowed ? 'Allowed' : 'Not Allowed', isAllowed: group.smokingAllowed),
              _buildRuleChip(group.alcoholAllowed ? Icons.local_drink : Icons.no_drinks, 'Alcohol', group.alcoholAllowed ? 'Allowed' : 'Not Allowed', isAllowed: group.alcoholAllowed),
              _buildRuleChip(group.petsAllowed ? Icons.pets : Icons.do_not_disturb_alt, 'Pets', group.petsAllowed ? 'Allowed' : 'Not Allowed', isAllowed: group.petsAllowed),
              _buildRuleChip(Icons.person_add, 'Solo Travelers', group.soloAllowed ? 'Allowed' : 'Not Allowed', isAllowed: group.soloAllowed),
            ],
          ),
          const SizedBox(height: 24),
          Container(height: 1, color: _kDivider),
          const SizedBox(height: 24),
          const Text('Safety Features', style: TextStyle(color: _kTextPrimary, fontSize: 14, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _buildSafetyFeature(Icons.medical_services_outlined, 'First Aid', group.firstAidAvailable)),
              Expanded(child: _buildSafetyFeature(Icons.person_pin_outlined, 'Guide', group.guideProvided)),
              Expanded(child: _buildSafetyFeature(Icons.health_and_safety_outlined, 'Insurance', group.insuranceIncluded)),
            ],
          ),
          if (group.emergencyContact != null && (group.emergencyContact!.name.isNotEmpty || group.emergencyContact!.phone.isNotEmpty)) ...[
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: _neuInsetDeco(radius: 12),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: _kRed.withOpacity(0.15), shape: BoxShape.circle),
                    child: const Icon(Icons.emergency, color: _kRed, size: 20),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Emergency Contact', style: TextStyle(color: _kTextSecondary, fontSize: 11)),
                        const SizedBox(height: 4),
                        Text(group.emergencyContact!.name.isNotEmpty ? group.emergencyContact!.name : 'Organizer', style: const TextStyle(color: _kTextPrimary, fontSize: 14, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 2),
                        Text(group.emergencyContact!.phone, style: const TextStyle(color: _kTextSecondary, fontSize: 12)),
                      ],
                    ),
                  ),
                  const Icon(Icons.phone, color: _kAccent, size: 20),
                ],
              ),
            ),
          ]
        ],
      ),
    );
  }

  Widget _buildRuleChip(IconData icon, String label, String value, {bool? isAllowed}) {
    Color valColor = _kTextPrimary;
    if (isAllowed != null) {
      valColor = isAllowed ? _kGreen : _kRed;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: _neuInsetDeco(radius: 12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: _kTextSecondary, size: 16),
          const SizedBox(width: 8),
          Text('$label:', style: const TextStyle(color: _kTextSecondary, fontSize: 11)),
          const SizedBox(width: 6),
          Text(value, style: TextStyle(color: valColor, fontSize: 11, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildSafetyFeature(IconData icon, String label, bool isAvailable) {
    return Column(
      children: [
        Icon(icon, color: isAvailable ? _kGreen : _kTextSecondary.withOpacity(0.5), size: 24),
        const SizedBox(height: 8),
        Text(label, style: TextStyle(color: isAvailable ? _kTextPrimary : _kTextSecondary, fontSize: 11)),
        const SizedBox(height: 4),
        Text(isAvailable ? 'Included' : 'Not Included', style: TextStyle(color: isAvailable ? _kGreen : _kTextSecondary.withOpacity(0.5), fontSize: 10)),
      ],
    );
  }

  Widget _buildHostCard(double padding) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: padding),
      padding: const EdgeInsets.all(24),
      decoration: _neuPopDeco(radius: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.person_outline, color: _kAccent, size: 20),
              SizedBox(width: 12),
              Text('Trip Host', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: _neuPopDeco(isCircle: true).copyWith(
                  image: const DecorationImage(
                    image: NetworkImage('https://via.placeholder.com/150'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      group.emergencyContact?.name.isNotEmpty == true ? group.emergencyContact!.name : 'Ankur Singh',
                      style: const TextStyle(color: _kTextPrimary, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: const [
                        Icon(Icons.verified, color: _kGreen, size: 14),
                        SizedBox(width: 6),
                        Text('Verified Host', style: TextStyle(color: _kGreen, fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 14),
                    const Text('Explorer • Trek Leader • Photographer\nPassionate about Himalayas and responsible travel.',
                        style: TextStyle(color: _kTextSecondary, fontSize: 12, height: 1.5)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context, Size screenSize) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: screenSize.width * 0.05, vertical: 20),
      decoration: BoxDecoration(
        color: _kBackground,
        boxShadow: const [
          BoxShadow(
            color: _kShadowDark,
            blurRadius: 16,
            offset: Offset(0, -8),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text('₹ ${group.price.toInt()}', style: const TextStyle(color: _kTextPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 4),
                  const Text('Per Person', style: TextStyle(color: _kTextSecondary, fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(width: 16),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => JoinGroupScreen(group: group)),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                decoration: _neuGradientBtnDeco(radius: 16),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.send, color: Colors.white, size: 18),
                    SizedBox(width: 8),
                    Flexible(child: Text('Request to Join', overflow: TextOverflow.ellipsis, style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold))),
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

class _ItineraryAccordion extends StatefulWidget {
  final List<DayItinerary> itinerary;
  final double horizontalPadding;

  const _ItineraryAccordion({required this.itinerary, required this.horizontalPadding});

  @override
  State<_ItineraryAccordion> createState() => _ItineraryAccordionState();
}

class _ItineraryAccordionState extends State<_ItineraryAccordion> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: widget.horizontalPadding),
      padding: const EdgeInsets.all(24),
      decoration: _neuPopDeco(radius: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () => setState(() => _isExpanded = !_isExpanded),
            child: Container(
              color: Colors.transparent,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.timeline, color: _kAccent, size: 20),
                      SizedBox(width: 12),
                      Text('Itinerary', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  Icon(
                    _isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    color: _kTextSecondary,
                  ),
                ],
              ),
            ),
          ),

          if (_isExpanded) ...[
            const SizedBox(height: 32),
            ...List.generate(widget.itinerary.length, (index) {
              final day = widget.itinerary[index];
              final isLast = index == widget.itinerary.length - 1;
              return IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 28, height: 28,
                          decoration: _neuInsetDeco(isCircle: true).copyWith(
                            border: Border.all(color: _kAccent, width: 2),
                          ),
                          alignment: Alignment.center,
                          child: Text('${index + 1}', style: const TextStyle(color: _kTextPrimary, fontSize: 11, fontWeight: FontWeight.bold)),
                        ),
                        if (!isLast)
                          Expanded(
                            child: Container(
                              width: 2,
                              margin: const EdgeInsets.symmetric(vertical: 6),
                              color: _kDivider,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(bottom: isLast ? 0 : 24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(day.title.isNotEmpty ? day.title : 'Day ${index + 1}', style: const TextStyle(color: _kTextPrimary, fontSize: 14, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            Text(day.description.isNotEmpty ? day.description : 'Details to be added.', style: const TextStyle(color: _kTextSecondary, fontSize: 12, height: 1.5)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ]
        ],
      ),
    );
  }
}