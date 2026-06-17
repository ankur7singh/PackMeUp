import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:packmeup/models/travel_group.dart';
import 'package:packmeup/models/joined_group_isar.dart';
import 'package:packmeup/repositories/group_repo.dart';
import 'package:packmeup/repositories/joined_group_repo.dart';

const _kBackground = Color(0xFF1B2754);
const _kInset = Color(0xFF111A3A);
const _kShadowDark = Color(0xFF0A1026);
const _kShadowLight = Color(0xFF2C3C7A);
const _kAccent = Color(0xFF4A7DFF);
const _kTextPrimary = Colors.white;
const _kTextSecondary = Colors.white70;
const _kGreen = Color(0xFF22C55E);
const _kRed = Color(0xFFEF4444);
const _kOrange = Color(0xFFF59E0B);
const _kDivider = Colors.white12;

BoxDecoration _neuPopDeco({double radius = 16, bool isCircle = false}) => BoxDecoration(
  color: _kBackground,
  shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
  borderRadius: isCircle ? null : BorderRadius.circular(radius),
  boxShadow: [
    const BoxShadow(color: _kShadowDark, blurRadius: 8, offset: Offset(4, 4)),
    BoxShadow(color: _kShadowLight, blurRadius: 8, offset: Offset(-4, -4)),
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

class JoinedGroupData {
  final TravelGroup group;
  final JoinedGroup application;
  JoinedGroupData({required this.group, required this.application});
}

class JoinedGroupsListScreen extends ConsumerWidget {
  const JoinedGroupsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final joinedAsync = ref.watch(joinedGroupsStreamProvider);
    final groupsAsync = ref.watch(localGroupsStreamProvider);
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: _kBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('My Joined Groups', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: joinedAsync.when(
        loading: () => const Center(child: CircularProgressIndicator(color: _kAccent)),
        error: (e, _) => Center(child: Text('Error: $e', style: const TextStyle(color: Colors.white))),
        data: (applications) {
          if (applications.isEmpty) return _buildEmptyState(size);

          return groupsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator(color: _kAccent)),
            error: (e, _) => Center(child: Text('Error: $e', style: const TextStyle(color: Colors.white))),
            data: (allGroups) {
              final joinedDataList = applications.map((app) {
                final group = allGroups.firstWhere(
                      (g) => g.id == app.groupId,
                  orElse: () => TravelGroup(groupName: 'Unknown Group', maxMembers: 0, price: 0),
                );
                return JoinedGroupData(group: group, application: app);
              }).where((d) => d.group.groupName != 'Unknown Group').toList();

              if (joinedDataList.isEmpty) return _buildEmptyState(size);

              return ListView.builder(
                padding: EdgeInsets.all(size.width * 0.05),
                itemCount: joinedDataList.length,
                itemBuilder: (context, index) {
                  final data = joinedDataList[index];
                  return GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => JoinedGroupDetailsScreen(data: data))),
                    child: Container(
                      margin: EdgeInsets.only(bottom: size.height * 0.02),
                      padding: EdgeInsets.all(size.width * 0.04),
                      decoration: _neuPopDeco(),
                      child: Row(
                        children: [
                          Container(
                            width: size.width * 0.15,
                            height: size.width * 0.15,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              image: DecorationImage(
                                image: NetworkImage(data.group.imageUrl ?? 'https://via.placeholder.com/150'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(width: size.width * 0.04),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(data.group.groupName, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                                SizedBox(height: size.height * 0.005),
                                const Text('Status: Approved', style: TextStyle(color: _kGreen, fontSize: 12, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                          const Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 16),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildEmptyState(Size size) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.event_busy, color: Colors.white.withOpacity(0.2), size: size.width * 0.15),
          SizedBox(height: size.height * 0.02),
          Text("You haven't joined any groups yet.", style: TextStyle(color: Colors.white.withOpacity(0.5))),
        ],
      ),
    );
  }
}

class JoinedGroupDetailsScreen extends StatelessWidget {
  final JoinedGroupData data;

  const JoinedGroupDetailsScreen({super.key, required this.data});

  TravelGroup get group => data.group;
  JoinedGroup get application => data.application;

  String _formatDate(DateTime? d) {
    if (d == null) return 'TBD';
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: _kBackground,
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.only(bottom: size.height * 0.15),
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeader(context, size),
                SizedBox(height: size.height * 0.03),
                _buildApplicationDetailsCard(size),
                SizedBox(height: size.height * 0.03),
                _buildRouteOverview(size),
                SizedBox(height: size.height * 0.03),
                if (group.description.isNotEmpty || group.tripType.isNotEmpty || group.category.isNotEmpty) ...[
                  _buildAboutCard(size),
                  SizedBox(height: size.height * 0.03),
                ],
                _buildQuickStats(size),
                SizedBox(height: size.height * 0.03),
                if (group.itinerary.isNotEmpty) ...[
                  _ItineraryAccordion(itinerary: group.itinerary),
                  SizedBox(height: size.height * 0.03),
                ],
                _buildPreferencesRow(size),
                SizedBox(height: size.height * 0.03),
                if (group.inclusions.isNotEmpty || group.exclusions.isNotEmpty) ...[
                  _buildInclusionsExclusions(size),
                  SizedBox(height: size.height * 0.03),
                ],
                _buildRulesAndSafetyCard(size),
                SizedBox(height: size.height * 0.03),
                _buildHostCard(size),
                SizedBox(height: size.height * 0.04),
              ],
            ),
          ),
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: _buildBottomBar(context, size),
          ),
        ],
      ),
    );
  }

  Widget _buildApplicationDetailsCard(Size size) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: size.width * 0.05),
      padding: EdgeInsets.all(size.width * 0.06),
      decoration: _neuPopDeco(radius: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.assignment_turned_in_outlined, color: _kGreen, size: 20),
              SizedBox(width: size.width * 0.03),
              const Text('Your Ticket Details', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          SizedBox(height: size.height * 0.03),
          Container(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.035, vertical: size.height * 0.015),
            decoration: _neuInsetDeco(radius: 12).copyWith(
              border: Border.all(color: _kGreen.withOpacity(0.3)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.check_circle, color: _kGreen, size: 18),
                SizedBox(width: size.width * 0.02),
                const Text('Joined & Confirmed', style: TextStyle(color: _kGreen, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          SizedBox(height: size.height * 0.03),
          _buildListRow(Icons.person_outline, 'Passenger Name', application.name, size),
          SizedBox(height: size.height * 0.02),
          _buildListRow(Icons.cake_outlined, 'Age', application.age, size),
          SizedBox(height: size.height * 0.02),
          _buildListRow(Icons.phone_outlined, 'Phone', application.phone, size),
          SizedBox(height: size.height * 0.02),
          _buildListRow(Icons.medical_services_outlined, 'Emergency Contact', application.emergencyContact, size),

          Padding(
            padding: EdgeInsets.symmetric(vertical: size.height * 0.02),
            child: Divider(color: Colors.white.withOpacity(0.1), height: 1, thickness: 1),
          ),

          _buildListRow(Icons.single_bed_outlined, 'Room Preference', application.roomType, size),
          SizedBox(height: size.height * 0.02),
          _buildListRow(Icons.restaurant_outlined, 'Dietary Preference', application.diet, size),
          SizedBox(height: size.height * 0.02),
          _buildListRow(Icons.fitness_center_outlined, 'Fitness Level', application.fitness, size),
        ],
      ),
    );
  }

  Widget _buildListRow(IconData icon, String label, String value, Size size, {Color valueColor = _kTextPrimary}) {
    return Row(
      children: [
        Icon(icon, color: _kTextSecondary, size: 18),
        SizedBox(width: size.width * 0.035),
        Expanded(child: Text(label, style: const TextStyle(color: _kTextSecondary, fontSize: 13))),
        Text(value, style: TextStyle(color: valueColor, fontSize: 13, fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildHeader(BuildContext context, Size size) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            Container(
              height: size.height * 0.35,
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
                    colors: [_kBackground.withOpacity(0.3), Colors.transparent, _kBackground],
                    stops: const [0.0, 0.8, 1.0],
                  ),
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: size.width * 0.05, vertical: size.height * 0.01),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildIconButton(Icons.arrow_back, () => Navigator.pop(context)),
                    _buildIconButton(Icons.share_outlined, () {}),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 0, left: size.width * 0.05, right: size.width * 0.05,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: size.height * 0.015),
                  Text(
                    group.groupName.isEmpty ? 'Untitled Trip' : group.groupName,
                    style: const TextStyle(color: _kTextPrimary, fontSize: 28, fontWeight: FontWeight.bold, height: 1.2),
                  ),
                  SizedBox(height: size.height * 0.02),
                  Row(
                    children: [
                      const Icon(Icons.calendar_today_outlined, color: _kTextSecondary, size: 14),
                      const SizedBox(width: 6),
                      Text('${_formatDate(group.startDate)} - ${_formatDate(group.endDate)}',
                          style: const TextStyle(color: _kTextSecondary, fontSize: 13, fontWeight: FontWeight.w500)),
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
        SizedBox(height: size.height * 0.03),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.04, vertical: size.height * 0.02),
            decoration: _neuInsetDeco(radius: 100),
            child: Row(
              children: [
                const Icon(Icons.location_on, color: _kAccent, size: 18),
                const SizedBox(width: 8),
                Text(group.startCity.isNotEmpty ? group.startCity : 'Start', style: const TextStyle(color: _kTextPrimary, fontSize: 14, fontWeight: FontWeight.bold)),
                const SizedBox(width: 12),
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
                const SizedBox(width: 12),
                const Icon(Icons.location_on, color: _kAccent, size: 18),
                const SizedBox(width: 8),
                Text(group.endDestination.isNotEmpty ? group.endDestination : 'Destination', style: const TextStyle(color: _kTextPrimary, fontSize: 14, fontWeight: FontWeight.bold)),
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

  Widget _buildRouteOverview(Size size) {
    final List<Map<String, dynamic>> routeNodes = [
      {'name': group.startCity.isNotEmpty ? group.startCity : 'Delhi', 'icon': Icons.account_balance},
      {'name': 'Dharamshala', 'icon': Icons.church_outlined},
      {'name': 'Dharmakot', 'icon': Icons.landscape_outlined},
      {'name': 'Barot', 'icon': Icons.park_outlined},
      {'name': group.endDestination.isNotEmpty ? group.endDestination : 'Bir', 'icon': Icons.paragliding_outlined},
    ];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: size.width * 0.05),
      padding: EdgeInsets.all(size.width * 0.06),
      decoration: _neuPopDeco(radius: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.map_outlined, color: _kAccent, size: 20),
              SizedBox(width: size.width * 0.03),
              const Text('Route Overview', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          SizedBox(height: size.height * 0.04),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(routeNodes.length * 2 - 1, (index) {
              if (index.isOdd) {
                return Expanded(
                  child: Container(height: 1.5, margin: EdgeInsets.only(top: size.height * 0.01), color: _kDivider),
                );
              }
              final nodeIndex = index ~/ 2;
              return SizedBox(
                width: size.width * 0.15,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 16, height: 16,
                      decoration: BoxDecoration(
                        color: _kBackground, shape: BoxShape.circle, border: Border.all(color: _kAccent, width: 2.5),
                        boxShadow: [BoxShadow(color: _kAccent.withOpacity(0.5), blurRadius: 6)],
                      ),
                    ),
                    SizedBox(height: size.height * 0.015),
                    Text(
                      routeNodes[nodeIndex]['name'], textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.fade,
                      softWrap: false, style: const TextStyle(color: _kTextPrimary, fontSize: 10, fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: size.height * 0.01),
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

  Widget _buildAboutCard(Size size) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: size.width * 0.05),
      padding: EdgeInsets.all(size.width * 0.06),
      decoration: _neuPopDeco(radius: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.info_outline, color: _kAccent, size: 20),
              SizedBox(width: size.width * 0.03),
              const Text('About this trip', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          if (group.description.isNotEmpty) ...[
            SizedBox(height: size.height * 0.02),
            Text(group.description, style: const TextStyle(color: _kTextSecondary, fontSize: 13, height: 1.6)),
          ],
          if (group.tripType.isNotEmpty || group.category.isNotEmpty) ...[
            SizedBox(height: size.height * 0.03),
            Wrap(
              spacing: size.width * 0.03,
              runSpacing: size.height * 0.015,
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
          Text(text, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildQuickStats(Size size) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: size.width * 0.05),
      padding: EdgeInsets.all(size.width * 0.06),
      decoration: _neuPopDeco(radius: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.bar_chart, color: _kAccent, size: 20),
              SizedBox(width: size.width * 0.03),
              const Text('Quick Stats', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          SizedBox(height: size.height * 0.03),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: [
                _buildNeuChip(Icons.calendar_today, group.totalDuration.replaceAll(RegExp(r'[^0-9]'), '').isEmpty ? 'TBD' : group.totalDuration.replaceAll(RegExp(r'[^0-9]'), ''), 'Days'),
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

  Widget _buildPreferencesRow(Size size) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: size.width * 0.05),
      padding: EdgeInsets.all(size.width * 0.06),
      decoration: _neuPopDeco(radius: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.tune, color: _kAccent, size: 20),
              SizedBox(width: size.width * 0.03),
              const Text('Trip Preferences', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          SizedBox(height: size.height * 0.03),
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

  Widget _buildInclusionsExclusions(Size size) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: size.width * 0.05),
      decoration: _neuPopDeco(radius: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (group.inclusions.isNotEmpty) ...[
            Padding(
              padding: EdgeInsets.all(size.width * 0.06),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.check_circle_outline, color: _kGreen, size: 20),
                      SizedBox(width: size.width * 0.03),
                      const Text("What's Included", style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  SizedBox(height: size.height * 0.02),
                  ...group.inclusions.map((item) => Padding(
                    padding: EdgeInsets.only(bottom: size.height * 0.015),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.check, color: _kGreen, size: 16),
                        SizedBox(width: size.width * 0.03),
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
              padding: EdgeInsets.all(size.width * 0.06),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.cancel_outlined, color: _kRed, size: 20),
                      SizedBox(width: size.width * 0.03),
                      const Text("What's Excluded", style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  SizedBox(height: size.height * 0.02),
                  ...group.exclusions.map((item) => Padding(
                    padding: EdgeInsets.only(bottom: size.height * 0.015),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.close, color: _kRed, size: 16),
                        SizedBox(width: size.width * 0.03),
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

  Widget _buildRulesAndSafetyCard(Size size) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: size.width * 0.05),
      padding: EdgeInsets.all(size.width * 0.06),
      decoration: _neuPopDeco(radius: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.shield_outlined, color: _kAccent, size: 20),
              SizedBox(width: size.width * 0.03),
              const Text('Rules & Safety', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          SizedBox(height: size.height * 0.03),
          Wrap(
            spacing: size.width * 0.03,
            runSpacing: size.height * 0.015,
            children: [
              if (group.ageLimit.isNotEmpty) _buildRuleChip(Icons.person, 'Age', group.ageLimit),
              if (group.groupType.isNotEmpty) _buildRuleChip(Icons.groups, 'Type', group.groupType),
              _buildRuleChip(group.smokingAllowed ? Icons.smoking_rooms : Icons.smoke_free, 'Smoking', group.smokingAllowed ? 'Allowed' : 'Not Allowed', isAllowed: group.smokingAllowed),
              _buildRuleChip(group.alcoholAllowed ? Icons.local_drink : Icons.no_drinks, 'Alcohol', group.alcoholAllowed ? 'Allowed' : 'Not Allowed', isAllowed: group.alcoholAllowed),
              _buildRuleChip(group.petsAllowed ? Icons.pets : Icons.do_not_disturb_alt, 'Pets', group.petsAllowed ? 'Allowed' : 'Not Allowed', isAllowed: group.petsAllowed),
              _buildRuleChip(Icons.person_add, 'Solo Travelers', group.soloAllowed ? 'Allowed' : 'Not Allowed', isAllowed: group.soloAllowed),
            ],
          ),
          SizedBox(height: size.height * 0.03),
          Container(height: 1, color: _kDivider),
          SizedBox(height: size.height * 0.03),
          const Text('Safety Features', style: TextStyle(color: _kTextPrimary, fontSize: 14, fontWeight: FontWeight.bold)),
          SizedBox(height: size.height * 0.02),
          Row(
            children: [
              Expanded(child: _buildSafetyFeature(Icons.medical_services_outlined, 'First Aid', group.firstAidAvailable)),
              Expanded(child: _buildSafetyFeature(Icons.person_pin_outlined, 'Guide', group.guideProvided)),
              Expanded(child: _buildSafetyFeature(Icons.health_and_safety_outlined, 'Insurance', group.insuranceIncluded)),
            ],
          ),
          if (group.emergencyContact != null && (group.emergencyContact!.name.isNotEmpty || group.emergencyContact!.phone.isNotEmpty)) ...[
            SizedBox(height: size.height * 0.03),
            Container(
              padding: EdgeInsets.all(size.width * 0.04),
              decoration: _neuInsetDeco(radius: 12),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(size.width * 0.025),
                    decoration: BoxDecoration(color: _kRed.withOpacity(0.15), shape: BoxShape.circle),
                    child: const Icon(Icons.emergency, color: _kRed, size: 20),
                  ),
                  SizedBox(width: size.width * 0.04),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Emergency Contact', style: TextStyle(color: _kTextSecondary, fontSize: 11)),
                        SizedBox(height: size.height * 0.005),
                        Text(group.emergencyContact!.name.isNotEmpty ? group.emergencyContact!.name : 'Organizer', style: const TextStyle(color: _kTextPrimary, fontSize: 14, fontWeight: FontWeight.bold)),
                        SizedBox(height: size.height * 0.002),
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
    if (isAllowed != null) valColor = isAllowed ? _kGreen : _kRed;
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

  Widget _buildHostCard(Size size) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: size.width * 0.05),
      padding: EdgeInsets.all(size.width * 0.06),
      decoration: _neuPopDeco(radius: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.person_outline, color: _kAccent, size: 20),
              SizedBox(width: size.width * 0.03),
              const Text('Trip Host', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          SizedBox(height: size.height * 0.03),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: size.width * 0.16, height: size.width * 0.16,
                decoration: _neuPopDeco(isCircle: true).copyWith(
                  image: const DecorationImage(
                    image: NetworkImage('https://via.placeholder.com/150'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(width: size.width * 0.05),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      group.emergencyContact?.name.isNotEmpty == true ? group.emergencyContact!.name : 'Ankur Singh',
                      style: const TextStyle(color: _kTextPrimary, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: size.height * 0.01),
                    Row(
                      children: [
                        const Icon(Icons.verified, color: _kGreen, size: 14),
                        SizedBox(width: size.width * 0.015),
                        const Text('Verified Host', style: TextStyle(color: _kGreen, fontSize: 12)),
                      ],
                    ),
                    SizedBox(height: size.height * 0.02),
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

  Widget _buildBottomBar(BuildContext context, Size size) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: size.width * 0.05, vertical: size.height * 0.025),
      decoration: const BoxDecoration(
        color: _kBackground,
        boxShadow: [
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
                  SizedBox(height: size.height * 0.005),
                  const Text('Paid & Secured', style: TextStyle(color: _kGreen, fontSize: 12, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            SizedBox(width: size.width * 0.04),
            Container(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.06, vertical: size.height * 0.02),
              decoration: _neuInsetDeco(radius: 16).copyWith(
                border: Border.all(color: _kGreen.withOpacity(0.5)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.how_to_reg, color: _kGreen, size: 18),
                  SizedBox(width: size.width * 0.02),
                  const Text('Confirmed', style: TextStyle(color: _kGreen, fontSize: 15, fontWeight: FontWeight.bold)),
                ],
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

  const _ItineraryAccordion({required this.itinerary});

  @override
  State<_ItineraryAccordion> createState() => _ItineraryAccordionState();
}

class _ItineraryAccordionState extends State<_ItineraryAccordion> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Container(
      margin: EdgeInsets.symmetric(horizontal: size.width * 0.05),
      padding: EdgeInsets.all(size.width * 0.06),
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
                    children: [
                      const Icon(Icons.timeline, color: _kAccent, size: 20),
                      SizedBox(width: size.width * 0.03),
                      const Text('Itinerary', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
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
            SizedBox(height: size.height * 0.04),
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
                              margin: EdgeInsets.symmetric(vertical: size.height * 0.01),
                              color: _kDivider,
                            ),
                          ),
                      ],
                    ),
                    SizedBox(width: size.width * 0.04),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(bottom: isLast ? 0 : size.height * 0.03),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(day.title.isNotEmpty ? day.title : 'Day ${index + 1}', style: const TextStyle(color: _kTextPrimary, fontSize: 14, fontWeight: FontWeight.bold)),
                            SizedBox(height: size.height * 0.01),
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