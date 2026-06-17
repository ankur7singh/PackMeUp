import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'home.dart';
import '../trip_details.dart';
import 'package:packmeup/models/destination_model.dart';
import 'package:packmeup/models/travel_group.dart';
import 'package:packmeup/repositories/group_repo.dart';
import 'package:packmeup/group_details.dart';

final bookmarkedGroupsProvider =
StateNotifierProvider<BookmarkedGroupsNotifier, Set<int>>((ref) {
  return BookmarkedGroupsNotifier();
});

class BookmarkedGroupsNotifier extends StateNotifier<Set<int>> {
  static const String _storageKey = 'saved_group_ids';

  BookmarkedGroupsNotifier() : super({}) {
    _loadFromPrefs();
  }

  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final savedIds = prefs.getStringList(_storageKey);
    if (savedIds != null && mounted) {
      state = savedIds.map((id) => int.parse(id)).toSet();
    }
  }

  Future<void> toggleBookmark(int groupId) async {
    if (state.contains(groupId)) {
      state = {...state}..remove(groupId);
    } else {
      state = {...state, groupId};
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
        _storageKey, state.map((id) => id.toString()).toList());
  }
}

const _kBackground  = Color(0xFF1B2754);
const _kInset       = Color(0xFF111A3A);
const _kShadowDark  = Color(0xFF0A1026);
const _kShadowLight = Color(0xFF2C3C7A);
const _kAccent      = Color(0xFF4A7DFF);
const _kGreen       = Color(0xFF22C55E);

BoxDecoration _neumorphicDeco({double radius = 16, bool isCircle = false}) => BoxDecoration(
  color: _kBackground,
  shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
  borderRadius: isCircle ? null : BorderRadius.circular(radius),
  boxShadow: [
    const BoxShadow(color: _kShadowDark, blurRadius: 6, offset: Offset(3, 3)),
    BoxShadow(color: _kShadowLight.withOpacity(0.8), blurRadius: 6, offset: const Offset(-3, -3)),
  ],
);

BoxDecoration _neumorphicInsetDeco({double radius = 16, bool isCircle = false}) => BoxDecoration(
  color: _kInset,
  shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
  borderRadius: isCircle ? null : BorderRadius.circular(radius),
  border: Border.all(color: Colors.white.withOpacity(0.05)),
  boxShadow: const [
    BoxShadow(color: _kShadowDark, blurRadius: 4, offset: Offset(2, 2)),
    BoxShadow(color: _kShadowLight, blurRadius: 4, offset: Offset(-2, -2)),
  ],
);

class FavoritesScreen extends ConsumerStatefulWidget {
  final List<Destination> allDestinations;

  const FavoritesScreen({super.key, required this.allDestinations});

  @override
  ConsumerState<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends ConsumerState<FavoritesScreen> {
  int _selectedTabIndex = 0;

  String _formatDate(DateTime? date) {
    if (date == null) return 'Flexible';
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${date.day} ${months[date.month - 1]}';
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: _kBackground,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.05, vertical: size.height * 0.02),
              child: Row(
                children: [
                  _buildBackButton(context, size),
                  SizedBox(width: size.width * 0.05),
                  const Text('Saved', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
                ],
              ),
            ),
            _buildTabBar(size),
            SizedBox(height: size.height * 0.01),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: _selectedTabIndex == 0 ? _buildDestinationsList(size) : _buildGroupsList(size),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackButton(BuildContext context, Size size) {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Container(
        width: size.width * 0.11,
        height: size.width * 0.11,
        decoration: _neumorphicDeco(radius: 12),
        child: Icon(Icons.arrow_back, color: Colors.white70, size: size.width * 0.05),
      ),
    );
  }

  Widget _buildTabBar(Size size) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: size.width * 0.05, vertical: size.height * 0.012),
      child: Container(
        height: size.height * 0.065,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: _kBackground,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
          boxShadow: [
            const BoxShadow(color: _kShadowDark, blurRadius: 4, offset: Offset(-2, -2)),
            BoxShadow(color: _kShadowLight.withOpacity(0.6), blurRadius: 4, offset: const Offset(2, 2)),
          ],
        ),
        child: Row(
          children: [
            Expanded(child: _buildSegmentButton(0, 'Destinations', Icons.place_outlined)),
            Expanded(child: _buildSegmentButton(1, 'Travel Groups', Icons.groups_outlined)),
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
          color: isSelected ? _kBackground : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          boxShadow: isSelected
              ? [
            const BoxShadow(color: _kShadowDark, blurRadius: 4, offset: Offset(3, 3)),
            BoxShadow(color: _kShadowLight.withOpacity(0.8), blurRadius: 4, offset: const Offset(-3, -3)),
          ]
              : [],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isSelected ? _kAccent : Colors.white54, size: 16),
            const SizedBox(width: 8),
            Text(title, style: TextStyle(
              color: isSelected ? _kAccent : Colors.white54,
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildDestinationsList(Size size) {
    final favoriteNames = ref.watch(favoritesProvider);
    final favoriteDestinations = widget.allDestinations
        .where((d) => favoriteNames.contains(d.locationName))
        .toList();

    if (favoriteDestinations.isEmpty) {
      return _buildEmptyState(
        icon: Icons.place_outlined,
        message: 'No saved destinations yet.\nStart exploring the map!',
        size: size,
      );
    }

    return ListView.builder(
      key: const ValueKey('destinations'),
      padding: EdgeInsets.symmetric(horizontal: size.width * 0.04, vertical: size.height * 0.012),
      physics: const BouncingScrollPhysics(),
      itemCount: favoriteDestinations.length,
      itemBuilder: (context, index) {
        final destination = favoriteDestinations[index];
        return GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TripDetailsScreen(destination: destination))),
          child: DestinationContainer(destination: destination),
        );
      },
    );
  }

  Widget _buildGroupsList(Size size) {
    final groupsAsync = ref.watch(localGroupsStreamProvider);
    final bookmarkedIds = ref.watch(bookmarkedGroupsProvider);

    return groupsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator(color: _kAccent)),
      error: (e, st) => Center(child: Text('Error loading groups: $e', style: const TextStyle(color: Colors.white))),
      data: (groups) {
        final savedGroups = groups.where((g) => bookmarkedIds.contains(g.id)).toList();

        if (savedGroups.isEmpty) {
          return _buildEmptyState(
            icon: Icons.bookmark_border,
            message: 'No bookmarked groups yet.\nFind your travel squad!',
            size: size,
          );
        }

        return ListView.builder(
          key: const ValueKey('groups'),
          padding: EdgeInsets.symmetric(vertical: size.height * 0.012),
          physics: const BouncingScrollPhysics(),
          itemCount: savedGroups.length,
          itemBuilder: (context, index) => _buildGroupCard(savedGroups[index], size),
        );
      },
    );
  }

  Widget _buildGroupCard(TravelGroup group, Size size) {
    final isBookmarked = ref.watch(bookmarkedGroupsProvider).contains(group.id);

    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => GroupDetailsScreen(group: group))),
      child: Container(
        margin: EdgeInsets.only(bottom: size.height * 0.025, left: size.width * 0.05, right: size.width * 0.05),
        padding: EdgeInsets.all(size.width * 0.04),
        decoration: _neumorphicDeco(radius: 24),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: size.width * 0.25,
                  height: size.width * 0.25,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                        image: NetworkImage((group.imageUrl != null && group.imageUrl!.isNotEmpty)
                            ? group.imageUrl!
                            : 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=200'),
                        fit: BoxFit.cover,
                      ),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 10, offset: const Offset(4, 4)),
                      ]
                  ),
                ),
                SizedBox(width: size.width * 0.04),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        group.groupName.isEmpty ? 'Untitled Group' : group.groupName,
                        style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: size.height * 0.008),
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined, color: _kAccent, size: 14),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              group.destination.isEmpty ? 'No destination' : group.destination,
                              style: const TextStyle(color: Colors.white70, fontSize: 13),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: size.height * 0.012),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: _kAccent.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star, color: _kAccent, size: 12),
                            const SizedBox(width: 4),
                            Text(
                              group.category.isNotEmpty ? group.category : 'Popular',
                              style: const TextStyle(color: _kAccent, fontSize: 11, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: size.height * 0.01),
                      Text(
                        '₹${group.price.toInt()}',
                        style: const TextStyle(color: _kGreen, fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () => ref.read(bookmarkedGroupsProvider.notifier).toggleBookmark(group.id),
                  child: Container(
                    width: size.width * 0.12,
                    height: size.width * 0.12,
                    decoration: _neumorphicDeco(isCircle: true),
                    child: Icon(
                      isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                      color: isBookmarked ? _kAccent : Colors.white54,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: size.height * 0.02),
            Divider(color: Colors.white.withOpacity(0.08), height: 1, thickness: 1),
            SizedBox(height: size.height * 0.02),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildBottomMetric(Icons.schedule_rounded, group.totalDuration.isNotEmpty ? group.totalDuration : 'Flexible'),
                Container(width: 1, height: 16, color: Colors.white.withOpacity(0.1)),
                _buildBottomMetric(Icons.bar_chart_rounded, 'Moderate'),
                Container(width: 1, height: 16, color: Colors.white.withOpacity(0.1)),
                _buildBottomMetric(Icons.calendar_month_outlined, _formatDate(group.startDate)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomMetric(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: _kAccent, size: 16),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _buildEmptyState({required IconData icon, required String message, required Size size}) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: size.width * 0.2,
            height: size.width * 0.2,
            decoration: _neumorphicInsetDeco(isCircle: true),
            child: Icon(icon, color: Colors.white.withOpacity(0.2), size: size.width * 0.09),
          ),
          SizedBox(height: size.height * 0.025),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 15, height: 1.5),
          ),
        ],
      ),
    );
  }
}