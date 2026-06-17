import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:packmeup/models/travel_group.dart';
import 'package:packmeup/repositories/group_repo.dart';

const _kBase = Color(0xFF1B2754);
const _kDark = Color(0xFF0A1026);
const _kLight = Color(0xFF2C3C7A);
const _kInset = Color(0xFF141D40);
const _kAccent = Color(0xFF3D6EF8);
const _kAccentGlow = Color(0xFF5B8BFF);
const _kTextPrimary = Colors.white;
const _kTextSecondary = Colors.white60;
const _kGreen = Color(0xFF22C55E);
const _kRed = Color(0xFFEF4444);
const _kOrange = Color(0xFFF59E0B);

class AppStyles {
  static BoxDecoration get embossDeco => BoxDecoration(
    color: _kBase,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: Colors.white.withOpacity(0.08), width: 0.8),
    boxShadow: [
      const BoxShadow(color: _kDark, blurRadius: 6, offset: Offset(3, 3)),
      BoxShadow(color: _kLight.withOpacity(0.4), blurRadius: 6, offset: const Offset(-3, -3)),
    ],
  );

  static BoxDecoration get debossDeco => BoxDecoration(
    color: _kInset,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: Colors.white.withOpacity(0.05), width: 0.8),
    boxShadow: [
      const BoxShadow(color: _kDark, blurRadius: 4, offset: Offset(-2, -2)),
      BoxShadow(color: _kLight.withOpacity(0.3), blurRadius: 4, offset: const Offset(2, 2)),
    ],
  );

  static BoxDecoration get sectionCardDeco => BoxDecoration(
    color: _kBase,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: Colors.white.withOpacity(0.10), width: 0.8),
    boxShadow: [
      const BoxShadow(color: _kDark, blurRadius: 10, spreadRadius: -2, offset: Offset(5, 5)),
      BoxShadow(color: _kLight.withOpacity(0.3), blurRadius: 10, spreadRadius: -2, offset: const Offset(-5, -5)),
    ],
  );

  static BoxDecoration get tagDeco => BoxDecoration(
    color: _kInset,
    borderRadius: BorderRadius.circular(8),
    border: Border.all(color: Colors.white.withOpacity(0.05), width: 0.8),
  );
}

class ManageGroupsListScreen extends ConsumerWidget {
  const ManageGroupsListScreen({super.key});

  String _fmtDate(DateTime? d) {
    if (d == null) return 'Flexible';
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${d.day} ${months[d.month - 1]}, ${d.year}';
  }

  List<TravelGroup> _getFallbackGroups() {
    return [
      TravelGroup(
        groupName: 'Valley of Flowers Trek',
        destination: 'Uttarakhand, India',
        startCity: 'Rishikesh',
        endDestination: 'Valley of Flowers',
        route: 'Rishikesh → Joshimath → Ghangaria',
        maxMembers: 20,
        price: 32000,
        advance: 5000,
        difficulty: 'Moderate',
        category: 'Mountains',
        tripType: 'Trekking, Camping',
        accommodation: 'Hostel, Camping',
        transport: 'Bus, Trek',
        startDate: DateTime(2024, 6, 20),
        endDate: DateTime(2024, 6, 24),
        imageUrl: 'https://cdn.trekthehimalayas.com/images/ValleyofFlowersTrek/Slider/fa912eb2-7826-430a-b75c-aeaed9a15f56_valley%20of%20flowers%20slider%20desk%20(1).webp',
        inclusions: ['Meals', 'Guide', 'Permits'],
        exclusions: ['Flights', 'Personal Expenses'],
      ),
      TravelGroup(
        groupName: 'Dhauladhar Range Expedition',
        destination: 'Himachal Pradesh, India',
        startCity: 'Dharamshala',
        endDestination: 'Triund / Indrahar Pass',
        route: 'McLeod Ganj → Triund → Snowline',
        maxMembers: 15,
        price: 18500,
        advance: 3000,
        difficulty: 'Difficult',
        category: 'Mountains',
        tripType: 'Backpacking, Trekking',
        accommodation: 'Camping',
        transport: 'Bus',
        startDate: DateTime(2024, 9, 10),
        endDate: DateTime(2024, 9, 15),
        imageUrl: 'https://images.unsplash.com/photo-1626621341517-bbf3d9990a23?q=80&w=800',
        inclusions: ['Tents', 'Meals'],
        exclusions: ['Transport to Base'],
      ),
    ];
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final groupsAsyncValue = ref.watch(localGroupsStreamProvider);

    return Scaffold(
      backgroundColor: _kBase,
      appBar: AppBar(
        backgroundColor: _kBase,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: _kTextPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Column(
          children: [
            Text('My Created Groups', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 2),
            Text('Manage your upcoming trips', style: TextStyle(color: _kTextSecondary, fontSize: 12)),
          ],
        ),
        centerTitle: true,
      ),
      body: groupsAsyncValue.when(
        loading: () => const Center(child: CircularProgressIndicator(color: _kAccentGlow)),
        error: (err, stack) => Center(child: Text('Error: $err', style: const TextStyle(color: _kRed))),
        data: (liveGroups) {
          final List<TravelGroup> combinedGroups = [..._getFallbackGroups(), ...liveGroups];
          if (combinedGroups.isEmpty) return _buildEmptyState();

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            physics: const BouncingScrollPhysics(),
            itemCount: combinedGroups.length,
            itemBuilder: (context, index) {
              return _buildDetailedGroupCard(context, combinedGroups[index]);
            },
          );
        },
      ),
    );
  }

  Widget _buildDetailedGroupCard(BuildContext context, TravelGroup group) {
    final size = MediaQuery.sizeOf(context);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ManageGroupScreen(group: group)),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        decoration: AppStyles.sectionCardDeco,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              child: SizedBox(
                height: size.height * 0.18,
                width: double.infinity,
                child: group.imageUrl != null && group.imageUrl!.isNotEmpty
                    ? Image.network(group.imageUrl!, fit: BoxFit.cover)
                    : Container(color: _kInset, child: const Icon(Icons.landscape, color: _kTextSecondary, size: 40)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          group.groupName.isEmpty ? 'Untitled Group' : group.groupName,
                          style: const TextStyle(color: _kTextPrimary, fontSize: 18, fontWeight: FontWeight.bold),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: _kGreen.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                        child: const Text('Active', style: TextStyle(color: _kGreen, fontSize: 11, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.route_outlined, color: _kAccentGlow, size: 16),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          group.route.isNotEmpty ? group.route : '${group.startCity.isEmpty ? "TBD" : group.startCity} → ${group.endDestination.isEmpty ? group.destination : group.endDestination}',
                          style: const TextStyle(color: _kTextSecondary, fontSize: 13, height: 1.4),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.calendar_month_outlined, color: _kTextSecondary, size: 14),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          '${_fmtDate(group.startDate)}  –  ${_fmtDate(group.endDate)}',
                          style: const TextStyle(color: _kTextSecondary, fontSize: 12),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 8,
                    children: [
                      _buildInfoPill(Icons.payments_outlined, '₹ ${group.price.toInt()} / pp', _kGreen),
                      _buildInfoPill(Icons.groups_outlined, 'Max: ${group.maxMembers}', _kTextPrimary),
                      if (group.difficulty.isNotEmpty) _buildInfoPill(Icons.terrain_outlined, group.difficulty, _kOrange),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Divider(color: Colors.white12, height: 1),
                  const SizedBox(height: 12),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Open Manage Dashboard', style: TextStyle(color: _kAccentGlow, fontSize: 14, fontWeight: FontWeight.w600)),
                      Icon(Icons.arrow_forward_ios, color: _kAccentGlow, size: 14),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoPill(IconData icon, String text, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 16),
        const SizedBox(width: 6),
        Text(text, style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.travel_explore, color: Colors.white.withOpacity(0.2), size: 64),
          const SizedBox(height: 16),
          const Text('No Groups Created Yet', style: TextStyle(color: _kTextPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Groups you create will appear here.', style: TextStyle(color: _kTextSecondary, fontSize: 14)),
        ],
      ),
    );
  }
}

class ManageGroupScreen extends ConsumerStatefulWidget {
  final TravelGroup group;

  const ManageGroupScreen({super.key, required this.group});

  @override
  ConsumerState<ManageGroupScreen> createState() => _ManageGroupScreenState();
}

class _ManageGroupScreenState extends ConsumerState<ManageGroupScreen> {
  int _currentTab = 0;

  final int _seatsFilled = 18;
  final int _pendingRequests = 3;

  String _fmtDate(DateTime? d) => d == null ? '' : '${d.day} ${_monthName(d.month)}, ${d.year}';

  String _monthName(int m) => const ['', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'][m];

  String _getDuration() {
    if (widget.group.startDate != null && widget.group.endDate != null) {
      final days = widget.group.endDate!.difference(widget.group.startDate!).inDays + 1;
      return '$days Days';
    }
    return widget.group.totalDuration.isNotEmpty ? widget.group.totalDuration : 'N/A';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBase,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _buildHeaderCard(),
          const SizedBox(height: 16),
          _buildCustomTabBar(),
          const SizedBox(height: 16),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: _currentTab == 0 ? _buildTripDetailsTab() : _buildMembersRequestsTab(),
            ),
          ),
        ],
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: _kBase,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, color: _kTextPrimary, size: 20),
        onPressed: () => Navigator.pop(context),
      ),
      title: const Column(
        children: [
          Text('Manage Group', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
          SizedBox(height: 2),
          Text('Dashboard', style: TextStyle(color: _kTextSecondary, fontSize: 12)),
        ],
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: const Icon(Icons.more_vert, color: _kTextPrimary),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildHeaderCard() {
    final size = MediaQuery.sizeOf(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: AppStyles.sectionCardDeco,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              child: SizedBox(
                height: size.height * 0.12,
                width: double.infinity,
                child: widget.group.imageUrl != null && widget.group.imageUrl!.isNotEmpty
                    ? Image.network(widget.group.imageUrl!, fit: BoxFit.cover)
                    : Container(color: _kInset),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          widget.group.groupName.isEmpty ? 'Untitled Group' : widget.group.groupName,
                          style: const TextStyle(color: _kTextPrimary, fontSize: 18, fontWeight: FontWeight.bold),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: _kGreen.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                        child: const Text('Live', style: TextStyle(color: _kGreen, fontSize: 11, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${_fmtDate(widget.group.startDate)} – ${_fmtDate(widget.group.endDate)}  •  ${_getDuration()}',
                    style: const TextStyle(color: _kTextSecondary, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomTabBar() {
    final size = MediaQuery.sizeOf(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: size.height * 0.065,
        decoration: AppStyles.debossDeco.copyWith(borderRadius: BorderRadius.circular(25)),
        child: Row(
          children: [
            Expanded(child: _buildTabButton('Trip Details', 0, Icons.info_outline)),
            Expanded(child: _buildTabButton('Requests', 1, Icons.people_outline, badge: _pendingRequests)),
          ],
        ),
      ),
    );
  }

  Widget _buildTabButton(String title, int index, IconData icon, {int? badge}) {
    final isSelected = _currentTab == index;
    return GestureDetector(
      onTap: () => setState(() => _currentTab = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.all(4),
        decoration: isSelected ? AppStyles.embossDeco.copyWith(borderRadius: BorderRadius.circular(20)) : BoxDecoration(color: Colors.transparent, borderRadius: BorderRadius.circular(20)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isSelected ? _kAccentGlow : _kTextSecondary, size: 16),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                title,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: isSelected ? _kTextPrimary : _kTextSecondary,
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                ),
              ),
            ),
            if (badge != null && badge > 0) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.all(5),
                decoration: const BoxDecoration(color: _kRed, shape: BoxShape.circle),
                child: Text('$badge', style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTripDetailsTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildInfoCard(
          title: 'Route & Destinations',
          icon: Icons.alt_route,
          child: Column(
            children: [
              _buildConfigRow('Starting City', widget.group.startCity.isEmpty ? 'N/A' : widget.group.startCity),
              _buildConfigRow('End Destination', widget.group.endDestination.isEmpty ? 'N/A' : widget.group.endDestination),
              _buildConfigRow('Planned Route', widget.group.route.isEmpty ? 'N/A' : widget.group.route, isLast: true),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _buildInfoCard(
          title: 'Trip Preferences',
          icon: Icons.tune,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildConfigRow('Category', widget.group.category.isEmpty ? 'N/A' : widget.group.category),
              _buildConfigRow('Difficulty', widget.group.difficulty.isEmpty ? 'N/A' : widget.group.difficulty),
              _buildConfigRow('Fitness Needed', widget.group.fitnessLevel.isEmpty ? 'N/A' : widget.group.fitnessLevel),
              const SizedBox(height: 8),
              _buildTagSection('Trip Types', widget.group.tripType),
              _buildTagSection('Accommodations', widget.group.accommodation),
              _buildTagSection('Transport', widget.group.transport),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _buildInfoCard(
          title: 'Financials & Capacity',
          icon: Icons.account_balance_wallet_outlined,
          child: Column(
            children: [
              _buildConfigRow('Total Capacity', '${widget.group.maxMembers} Members'),
              _buildConfigRow('Total Price', '₹ ${widget.group.price.toInt()} / person'),
              _buildConfigRow('Advance Needed', '₹ ${widget.group.advance.toInt()} / person', isLast: true),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _buildInfoCard(
          title: 'Rules & Safety',
          icon: Icons.shield_outlined,
          child: Column(
            children: [
              _buildConfigRow('Age Limit', widget.group.ageLimit.isEmpty ? 'No Limit' : widget.group.ageLimit),
              _buildConfigRow('Group Type', widget.group.groupType.isEmpty ? 'Mixed' : widget.group.groupType),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildToggleStatus('Smoking', widget.group.smokingAllowed),
                  _buildToggleStatus('Alcohol', widget.group.alcoholAllowed),
                  _buildToggleStatus('Pets', widget.group.petsAllowed),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(color: Colors.white12, height: 1),
              const SizedBox(height: 16),
              _buildConfigRow('Emergency Contact', widget.group.emergencyContact?.name ?? 'N/A'),
              _buildConfigRow('Emergency Phone', widget.group.emergencyContact?.phone ?? 'N/A', isLast: true),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildToggleStatus('First Aid', widget.group.firstAidAvailable),
                  _buildToggleStatus('Guide', widget.group.guideProvided),
                  _buildToggleStatus('Insurance', widget.group.insuranceIncluded),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (widget.group.itinerary.isNotEmpty)
          _buildInfoCard(
            title: 'Itinerary Overview',
            icon: Icons.view_timeline_outlined,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(widget.group.itinerary.length, (idx) {
                final day = widget.group.itinerary[idx];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: const BoxDecoration(color: _kAccent, shape: BoxShape.circle),
                        alignment: Alignment.center,
                        child: Text('${idx + 1}', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(day.title, style: const TextStyle(color: _kTextPrimary, fontSize: 14, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Text(day.description, style: const TextStyle(color: _kTextSecondary, fontSize: 12, height: 1.4)),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        const SizedBox(height: 16),
        _buildInfoCard(
          title: 'Inclusions & Exclusions',
          icon: Icons.fact_check_outlined,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Included:', style: TextStyle(color: _kTextPrimary, fontSize: 13, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              ...widget.group.inclusions.map((inc) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(children: [
                  const Icon(Icons.check_circle, color: _kGreen, size: 16),
                  const SizedBox(width: 8),
                  Expanded(child: Text(inc, style: const TextStyle(color: _kTextSecondary, fontSize: 13))),
                ]),
              )),
              const SizedBox(height: 16),
              const Text('Excluded:', style: TextStyle(color: _kTextPrimary, fontSize: 13, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              ...widget.group.exclusions.map((exc) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(children: [
                  const Icon(Icons.cancel, color: _kRed, size: 16),
                  const SizedBox(width: 8),
                  Expanded(child: Text(exc, style: const TextStyle(color: _kTextSecondary, fontSize: 13))),
                ]),
              )),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMembersRequestsTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Pending Applications', style: TextStyle(color: _kTextPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
            Text('$_pendingRequests Total', style: const TextStyle(color: _kAccentGlow, fontSize: 14, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 16),
        _buildRequestCard(
          name: 'Rahul Shah',
          age: 25,
          fitness: 'Active',
          avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?q=80&w=200',
          pickup: 'Delhi Airport',
          room: 'Double Sharing',
          diet: 'Veg',
          prefs: 'Adventure, Photography',
          medical: 'None',
          bio: 'Love exploring new mountains and clicking pictures. Travelled to Spiti last year!',
        ),
        _buildRequestCard(
          name: 'Pooja Nair',
          age: 28,
          fitness: 'Moderate',
          avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?q=80&w=200',
          pickup: 'Rishikesh ISBT',
          room: 'Single',
          diet: 'Vegan',
          prefs: 'Sightseeing, Relaxed Travel',
          medical: 'Mild dust allergy',
          bio: 'Looking for a peaceful retreat away from the city noise.',
        ),
        _buildRequestCard(
          name: 'Karan Verma',
          age: 24,
          fitness: 'Beginner',
          avatarUrl: 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?q=80&w=200',
          pickup: 'Dehradun',
          room: 'Dorm',
          diet: 'Non-Veg',
          prefs: 'Adventure, Nightlife',
          medical: 'None',
          bio: 'First time trekking! Super excited.',
        ),
        const SizedBox(height: 30),
      ],
    );
  }

  Widget _buildRequestCard({
    required String name,
    required int age,
    required String fitness,
    required String avatarUrl,
    required String pickup,
    required String room,
    required String diet,
    required String prefs,
    required String medical,
    required String bio,
  }) {
    final size = MediaQuery.sizeOf(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: AppStyles.sectionCardDeco,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(radius: size.width * 0.065, backgroundImage: NetworkImage(avatarUrl)),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: const TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('$age Years Old • $fitness Fitness', style: const TextStyle(color: _kTextSecondary, fontSize: 12)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: AppStyles.debossDeco.copyWith(borderRadius: BorderRadius.circular(20)),
                  child: const Text('Pending', style: TextStyle(color: _kOrange, fontSize: 11, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
          const Divider(color: Colors.white12, height: 1),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Application Details', style: TextStyle(color: _kTextPrimary, fontSize: 14, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                _buildConfigRow('Pickup', pickup),
                _buildConfigRow('Room Type', room),
                _buildConfigRow('Diet', diet),
                _buildConfigRow('Travel Prefs', prefs),
                _buildConfigRow('Medical/Allergy', medical),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: AppStyles.debossDeco,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.format_quote, color: _kAccentGlow, size: 16),
                          SizedBox(width: 6),
                          Text('Bio', style: TextStyle(color: _kTextPrimary, fontSize: 12, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(bio, style: const TextStyle(color: _kTextSecondary, fontSize: 13, height: 1.4, fontStyle: FontStyle.italic)),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.verified, color: _kGreen, size: 14),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text('Agreed to Rules, Cancel Policy & Terms', style: TextStyle(color: _kGreen.withOpacity(0.8), fontSize: 11)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(color: Colors.white12, height: 1),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: size.height * 0.055,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: _kRed.withOpacity(0.5), width: 1.5),
                    ),
                    alignment: Alignment.center,
                    child: const Text('Reject', style: TextStyle(color: _kRed, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Container(
                    height: size.height * 0.055,
                    decoration: BoxDecoration(
                      color: _kGreen,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(color: _kGreen.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4)),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: const Text('Approve', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({required String title, required IconData icon, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppStyles.sectionCardDeco,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: _kAccentGlow, size: 20),
              const SizedBox(width: 10),
              Expanded(child: Text(title, style: const TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold))),
            ],
          ),
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }

  Widget _buildConfigRow(String label, String value, {bool isLast = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 2, child: Text(label, style: const TextStyle(color: _kTextSecondary, fontSize: 13))),
          Expanded(
            flex: 3,
            child: Text(value, textAlign: TextAlign.right, style: const TextStyle(color: _kTextPrimary, fontSize: 13, fontWeight: FontWeight.w500)),
          ),
        ],
      ),
    );
  }

  Widget _buildTagSection(String label, String rawValues) {
    if (rawValues.isEmpty) return const SizedBox.shrink();
    final items = rawValues.split(', ');
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: _kTextSecondary, fontSize: 12)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: items
                .map((t) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: AppStyles.tagDeco,
              child: Text(t, style: const TextStyle(color: _kTextPrimary, fontSize: 11)),
            ))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleStatus(String label, bool isTrue) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(isTrue ? Icons.check_circle : Icons.cancel, color: isTrue ? _kGreen : _kRed, size: 14),
        const SizedBox(width: 6),
        Flexible(child: Text(label, overflow: TextOverflow.ellipsis, style: const TextStyle(color: _kTextSecondary, fontSize: 12))),
      ],
    );
  }
}