import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:packmeup/create_group.dart';
import 'package:packmeup/models/travel_group.dart';
import 'package:packmeup/repositories/group_repo.dart';
import 'package:packmeup/group_details.dart';
import 'package:packmeup/favorites_screen.dart';

const _kBg = Color(0xFF1B2754);
const _kCard = Color(0xFF0D142C);

class ExploreGroupsScreen extends ConsumerStatefulWidget {
  final VoidCallback onMenuTapped;
  const ExploreGroupsScreen({super.key, required this.onMenuTapped});

  @override
  ConsumerState<ExploreGroupsScreen> createState() => _ExploreGroupsScreenState();
}

class _ExploreGroupsScreenState extends ConsumerState<ExploreGroupsScreen> {
  int _selectedChip = 0;
  String _searchQuery = '';
  int _deckIndex = 0;

  final List<Map<String, String>> _chips = [
    {'name': 'All', 'emoji': '🗺', 'category': 'all'},
    {'name': 'Mountains', 'emoji': '🏔', 'category': 'mountains'},
    {'name': 'Beaches', 'emoji': '🏝', 'category': 'beaches'},
    {'name': 'Cities', 'emoji': '🏙', 'category': 'cities'},
    {'name': 'Forests', 'emoji': '🌲', 'category': 'forests'},
  ];

  final List<_CardData> _allStaticCards = [
    const _CardData(
      imageUrl: 'https://images.nativeplanet.com/img/2021/04/srinagar-1619440270.jpg',
      locationName: 'Kashmir Valley Group',
      description: 'Explore the breathtaking valleys, lakes and mountains of Kashmir.',
      date: '12 May, 2024',
      duration: '5 Days',
      category: 'mountains',
      price: 4500,
      memberAvatars: [
        'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&q=80',
        'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&q=80',
        'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=100&q=80',
        'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=100&q=80',
      ],
      isFavourite: true,
    ),
    const _CardData(
      imageUrl: 'https://cdn.trekthehimalayas.com/images/ValleyofFlowersTrek/Slider/fa912eb2-7826-430a-b75c-aeaed9a15f56_valley%20of%20flowers%20slider%20desk%20(1).webp',
      locationName: 'Valley of Flowers',
      description: 'Join us for an epic trek through the most vibrant valley in the Himalayas.',
      date: '20 Jun, 2024',
      duration: '4 Days',
      category: 'mountains',
      price: 4500,
      memberAvatars: [
        'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&q=80',
        'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=100&q=80',
      ],
      isFavourite: false,
    ),
    const _CardData(
      imageUrl: 'https://www.tourmyindia.com/states/goa/image/beaches-goa.webp',
      locationName: 'Goa Backpacker Clan',
      description: 'Chill vibes, sunsets, and beach hopping across South Goa.',
      date: '05 Aug, 2024',
      duration: '7 Days',
      category: 'beaches',
      price: 4500,
      memberAvatars: [
        'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&q=80',
        'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=100&q=80',
      ],
      isFavourite: false,
    ),
    const _CardData(
      imageUrl: 'https://d36tnp772eyphs.cloudfront.net/blogs/1/2018/10/Double-Decker-Living-Root-Bridges-of-Meghalaya.jpg',
      locationName: 'Meghalaya Explorer',
      description: 'Living root bridges, waterfalls and misty forests of the northeast.',
      date: '10 Sep, 2024',
      duration: '6 Days',
      category: 'forests',
      price: 4500,
      memberAvatars: [
        'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&q=80',
        'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=100&q=80',
      ],
      isFavourite: false,
    ),
    const _CardData(
      imageUrl: 'https://www.treebo.com/blog/wp-content/uploads/2018/08/Lake-Pichola-in-Udaipur.jpg',
      locationName: 'Udaipur City Walkers',
      description: 'Lakes, palaces and vibrant bazaars — the city of lakes awaits.',
      date: '18 Oct, 2024',
      duration: '3 Days',
      category: 'cities',
      price: 4500,
      memberAvatars: [
        'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&q=80',
        'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=100&q=80',
      ],
      isFavourite: false,
    ),
  ];

  String _formatDateTime(DateTime? d) {
    if (d == null) return 'Flexible';
    final months = ['', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${d.day} ${months[d.month]}, ${d.year}';
  }

  List<_CardData> _getFilteredCards(List<TravelGroup> realGroups) {
    final List<_CardData> liveCards = realGroups.map((tg) {
      return _CardData(
        originalGroup: tg,
        imageUrl: (tg.imageUrl != null && tg.imageUrl!.isNotEmpty)
            ? tg.imageUrl!
            : 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?q=80&w=600',
        locationName: tg.groupName.isNotEmpty ? tg.groupName : 'Untitled Squad',
        description: tg.description.isNotEmpty ? tg.description : 'No description provided.',
        date: _formatDateTime(tg.startDate),
        duration: tg.totalDuration.isNotEmpty ? tg.totalDuration : 'Flexible Days',
        category: tg.category.toLowerCase(),
        price: tg.price,
        memberAvatars: const [
          'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200'
        ],
        isFavourite: false,
      );
    }).toList();

    final List<_CardData> combinedSource = [..._allStaticCards, ...liveCards];
    final chip = _chips[_selectedChip]['category']!;
    final query = _searchQuery.toLowerCase().trim();

    return combinedSource.where((c) {
      final mc = chip == 'all' || c.category == chip;
      final ms = query.isEmpty ||
          c.locationName.toLowerCase().contains(query) ||
          c.description.toLowerCase().contains(query);
      return mc && ms;
    }).toList();
  }

  List<_CardData> _getAllCards() {
    final groupsAsyncValue = ref.read(localGroupsStreamProvider);
    final realGroups = groupsAsyncValue.value ?? [];

    final List<_CardData> liveCards = realGroups.map((tg) {
      return _CardData(
        originalGroup: tg,
        imageUrl: (tg.imageUrl != null && tg.imageUrl!.isNotEmpty)
            ? tg.imageUrl!
            : 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?q=80&w=600',
        locationName: tg.groupName.isNotEmpty ? tg.groupName : 'Untitled Squad',
        description: tg.description.isNotEmpty ? tg.description : 'No description provided.',
        date: _formatDateTime(tg.startDate),
        duration: tg.totalDuration.isNotEmpty ? tg.totalDuration : 'Flexible Days',
        category: tg.category.toLowerCase(),
        price: tg.price,
        memberAvatars: const [
          'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200'
        ],
        isFavourite: false,
      );
    }).toList();

    return [..._allStaticCards, ...liveCards];
  }

  void _navigate(BuildContext context, _CardData card) {
    FocusScope.of(context).unfocus();

    if (card.originalGroup != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => GroupDetailsScreen(group: card.originalGroup!)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('This is a demo card. Create a real group to see full details!'),
          backgroundColor: Colors.blueAccent,
        ),
      );
    }
  }

  void _onCardSwiped(int currentListLength) {
    setState(() {
      if (currentListLength > 0) {
        _deckIndex = (_deckIndex + 1) % currentListLength;
      }
    });
  }

  void _onChipTap(int i) => setState(() {
    _selectedChip = i;
    _deckIndex = 0;
  });

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    final hPad = screenSize.width * 0.04;
    final groupsAsyncValue = ref.watch(localGroupsStreamProvider);

    return Scaffold(
      backgroundColor: _kBg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: hPad),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: screenSize.height * 0.01),
                          _buildTopBar(),
                          const SizedBox(height: 12),
                          _buildTravelGroupsHeader(),
                          const SizedBox(height: 16),
                          _buildSearchBar(),
                          const SizedBox(height: 16),
                          SizedBox(
                            height: 46,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: _chips.length,
                              itemBuilder: (_, i) => _buildFilterButton(_chips[i], i),
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: hPad + 16),
                      child: SizedBox(
                        height: screenSize.height * 0.44,
                        child: groupsAsyncValue.when(
                          loading: () => const Center(child: CircularProgressIndicator(color: Colors.blueAccent)),
                          error: (err, stack) => Center(child: Text('Error: $err', style: const TextStyle(color: Colors.white))),
                          data: (realGroups) {
                            final cards = _getFilteredCards(realGroups);

                            if (cards.isEmpty) {
                              return _buildEmptyState();
                            }

                            return _SwipeDeck(
                              cards: cards,
                              topIndex: _deckIndex,
                              onSwiped: () => _onCardSwiped(cards.length),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: hPad),
                      child: Column(
                        children: [
                          const SizedBox(height: 20),
                          _buildCreateGroupSection(),
                          const SizedBox(height: 28),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              GestureDetector(
                onTap: widget.onMenuTapped,
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF1B2754),
                    boxShadow: [
                      BoxShadow(color: Color(0xFF0A1026), blurRadius: 10, offset: Offset(4, 4)),
                      BoxShadow(color: Color(0xFF2C3C7A), blurRadius: 10, offset: Offset(-4, -4)),
                    ],
                  ),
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
                      child: const Icon(Icons.person_rounded, color: Colors.white70, size: 24),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Hey Ankur 👋',
                      style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      'Ready for your next adventure?',
                      style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 12),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFF1B2754),
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [
              BoxShadow(color: Color(0xFF0A1026), blurRadius: 6, offset: Offset(3, 3)),
              BoxShadow(color: Color(0xFF2C3C7A), blurRadius: 6, offset: Offset(-3, -3)),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(1),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(11),
                gradient: const LinearGradient(
                  colors: [Color(0xFF23326B), Color(0xFF161F45)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Icon(Icons.notifications_none_rounded, color: Colors.white70, size: 20),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(color: Colors.redAccent, shape: BoxShape.circle),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTravelGroupsHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('EXPLORE',
            style: TextStyle(
                color: Colors.blueAccent.withOpacity(0.8), fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.2)),
        const SizedBox(height: 4),
        const Text('Travel Groups',
            style: TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w900, letterSpacing: -0.5, height: 1.1)),
        const SizedBox(height: 6),
        Text('Find your squad and travel the world together',
            style: TextStyle(color: Colors.white.withOpacity(0.55), fontSize: 12, fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: const Color(0xFF1B2754),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          const BoxShadow(color: Color(0xFF0A1026), blurRadius: 8, offset: Offset(4, 4)),
          BoxShadow(color: const Color(0xFF2C3C7A).withOpacity(0.8), blurRadius: 8, offset: const Offset(-4, -4)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(1.5),
        child: Container(
          decoration: BoxDecoration(color: const Color(0xFF141D40), borderRadius: BorderRadius.circular(15)),
          child: Row(
            children: [
              const SizedBox(width: 14),
              Icon(Icons.search, color: Colors.white.withOpacity(0.45), size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Autocomplete<_CardData>(
                  optionsBuilder: (TextEditingValue value) {
                    if (value.text.trim().isEmpty) return const [];
                    final q = value.text.toLowerCase().trim();
                    final all = _getAllCards();
                    final seen = <String>{};

                    var matches = all.where((c) {
                      if (!c.locationName.toLowerCase().contains(q) && !c.description.toLowerCase().contains(q)) return false;
                      return seen.add(c.locationName);
                    }).toList();

                    matches.sort((a, b) {
                      final aStarts = a.locationName.toLowerCase().startsWith(q) ? 0 : 1;
                      final bStarts = b.locationName.toLowerCase().startsWith(q) ? 0 : 1;
                      return aStarts.compareTo(bStarts);
                    });

                    return matches;
                  },
                  displayStringForOption: (c) => c.locationName,
                  onSelected: (c) => _navigate(context, c),
                  fieldViewBuilder: (ctx, controller, focusNode, _) {
                    controller.addListener(() {
                      if (_searchQuery != controller.text) {
                        setState(() {
                          _searchQuery = controller.text;
                          _deckIndex = 0;
                        });
                      }
                    });

                    return Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: controller,
                            focusNode: focusNode,
                            style: const TextStyle(color: Colors.white, fontSize: 14),
                            textInputAction: TextInputAction.search,
                            decoration: InputDecoration(
                              hintText: 'Search communities...',
                              hintStyle: TextStyle(color: Colors.white.withOpacity(0.35), fontSize: 14),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                            onSubmitted: (query) {
                              if (query.trim().isEmpty) return;
                              final q = query.toLowerCase().trim();
                              final all = _getAllCards();

                              final matches = all
                                  .where(
                                      (c) => c.locationName.toLowerCase().contains(q) || c.description.toLowerCase().contains(q))
                                  .toList();

                              if (matches.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                    content: Text('No groups found for "$query"'), backgroundColor: Colors.redAccent));
                                return;
                              }

                              _navigate(context, matches.first);
                            },
                          ),
                        ),
                        if (controller.text.isNotEmpty)
                          GestureDetector(
                            onTap: () {
                              controller.clear();
                              focusNode.unfocus();
                            },
                            child: Icon(Icons.close_rounded, color: Colors.white.withOpacity(0.45), size: 18),
                          ),
                      ],
                    );
                  },
                  optionsViewBuilder: (ctx, onSelected, options) => Align(
                    alignment: Alignment.topLeft,
                    child: Material(
                      color: Colors.transparent,
                      child: Container(
                        width: MediaQuery.sizeOf(ctx).width - 120,
                        margin: const EdgeInsets.only(top: 14),
                        constraints: const BoxConstraints(maxHeight: 240),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1B2754),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.white.withOpacity(0.12)),
                          boxShadow: [
                            const BoxShadow(color: Color(0xFF0A1026), blurRadius: 12, offset: Offset(4, 4)),
                            BoxShadow(
                                color: const Color(0xFF2C3C7A).withOpacity(0.6), blurRadius: 12, offset: const Offset(-4, -4)),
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
                                      CircleAvatar(backgroundImage: NetworkImage(opt.imageUrl), radius: 18),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(opt.locationName,
                                                style: const TextStyle(
                                                    color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis),
                                            const SizedBox(height: 2),
                                            Text('${opt.category.toUpperCase()} • ${opt.duration}',
                                                style: TextStyle(color: Colors.white.withOpacity(0.55), fontSize: 11),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis),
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
              const SizedBox(width: 4),
              Icon(Icons.tune, color: Colors.white.withOpacity(0.45), size: 18),
              const SizedBox(width: 14),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterButton(Map<String, String?> filter, int index) {
    final isSelected = _selectedChip == index;
    final hasEmoji = (filter['emoji'] ?? '').isNotEmpty;
    return GestureDetector(
      onTap: () => _onChipTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 12, top: 4, bottom: 4),
        padding: EdgeInsets.symmetric(horizontal: isSelected ? 20 : 16, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF1B2754),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.blueAccent.withOpacity(0.5) : Colors.white.withOpacity(0.08),
            width: 0.8,
          ),
          boxShadow: isSelected
              ? [
            const BoxShadow(color: Color(0xFF0A1026), blurRadius: 6, offset: Offset(3, 3)),
            BoxShadow(color: const Color(0xFF2C3C7A).withOpacity(0.9), blurRadius: 6, offset: const Offset(-3, -3))
          ]
              : [
            const BoxShadow(color: Color(0xFF0A1026), blurRadius: 4, offset: Offset(-2, -2)),
            BoxShadow(color: const Color(0xFF2C3C7A).withOpacity(0.6), blurRadius: 4, offset: const Offset(2, 2))
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (hasEmoji) ...[
              Text(filter['emoji']!, style: TextStyle(fontSize: isSelected ? 16 : 12)),
              const SizedBox(width: 8),
            ],
            Text(filter['name'] ?? '',
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.white.withOpacity(0.40),
                  fontSize: isSelected ? 15 : 13,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off_rounded, color: Colors.white.withOpacity(0.2), size: 56),
          const SizedBox(height: 12),
          Text('No groups found',
              style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text('Try a different search or filter', style: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildCreateGroupSection() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CreateGroup()),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.03),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white.withOpacity(0.07), width: 1),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF2A3D80), Color(0xFF465EA6)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.group_add_rounded, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Create a Group',
                      style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600, letterSpacing: 0.3)),
                  const SizedBox(height: 2),
                  Text('Start your own travel squad', style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
                ],
              ),
            ),
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: const Color(0xFF1B2754),
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(color: Color(0xFF0A1026), blurRadius: 6, offset: Offset(3, 3)),
                  BoxShadow(color: Color(0xFF2C3C7A), blurRadius: 6, offset: Offset(-3, -3)),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(1),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(11),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF23326B), Color(0xFF161F45)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: const Icon(Icons.arrow_forward_rounded, color: Colors.white70, size: 20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SwipeDeck extends StatefulWidget {
  final List<_CardData> cards;
  final int topIndex;
  final VoidCallback onSwiped;

  const _SwipeDeck({super.key, required this.cards, required this.topIndex, required this.onSwiped});

  @override
  State<_SwipeDeck> createState() => _SwipeDeckState();
}

class _SwipeDeckState extends State<_SwipeDeck> with TickerProviderStateMixin {
  Offset _drag = Offset.zero;
  bool _isDragging = false;
  bool _isFleeing = false;

  late AnimationController _fleeCtrl;
  late Animation<Offset> _fleeAnim;
  late Animation<double> _fleeOpacity;

  late AnimationController _snapCtrl;
  late Animation<Offset> _snapAnim;

  @override
  void initState() {
    super.initState();
    _buildControllers();
  }

  void _buildControllers() {
    _fleeCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 340))..addStatusListener((s) {
      if (s == AnimationStatus.completed) {
        setState(() {
          _isFleeing = false;
          _drag = Offset.zero;
        });
        widget.onSwiped();
      }
    });
    _fleeAnim = const AlwaysStoppedAnimation(Offset.zero);
    _fleeOpacity = const AlwaysStoppedAnimation(1.0);
    _snapCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 420));
    _snapAnim = const AlwaysStoppedAnimation(Offset.zero);
  }

  @override
  void didUpdateWidget(_SwipeDeck old) {
    super.didUpdateWidget(old);
    if (old.cards != widget.cards) {
      _fleeCtrl.stop();
      _snapCtrl.stop();
      _fleeAnim = const AlwaysStoppedAnimation(Offset.zero);
      _fleeOpacity = const AlwaysStoppedAnimation(1.0);
      _snapAnim = const AlwaysStoppedAnimation(Offset.zero);
      setState(() {
        _drag = Offset.zero;
        _isFleeing = false;
        _isDragging = false;
      });
    }
  }

  @override
  void dispose() {
    _fleeCtrl.dispose();
    _snapCtrl.dispose();
    super.dispose();
  }

  void _onPanStart(DragStartDetails _) {
    if (_isFleeing) return;
    _snapCtrl.stop();
    setState(() {
      _isDragging = true;
    });
  }

  void _onPanUpdate(DragUpdateDetails d) {
    if (_isFleeing) return;
    setState(() => _drag += d.delta);
  }

  void _onPanEnd(DragEndDetails d) {
    if (_isFleeing) return;
    _isDragging = false;

    final velocity = d.velocity.pixelsPerSecond;
    final speed = velocity.distance;

    if (_drag.dx.abs() > 100 || (speed > 600 && _drag.dx.abs() > 30)) {
      final dirX = (_drag.dx != 0 ? _drag.dx.sign : (velocity.dx.sign != 0 ? velocity.dx.sign : 1.0));
      final targetX = dirX * 800.0;
      final targetY = _drag.dy + velocity.dy * 0.15;

      _fleeAnim =
          Tween<Offset>(begin: _drag, end: Offset(targetX, targetY)).animate(CurvedAnimation(parent: _fleeCtrl, curve: Curves.easeIn));
      _fleeOpacity =
          Tween<double>(begin: 1.0, end: 0.0).animate(CurvedAnimation(parent: _fleeCtrl, curve: Curves.easeIn));

      setState(() => _isFleeing = true);
      _fleeCtrl.forward(from: 0);
    } else {
      _snapAnim = Tween<Offset>(begin: _drag, end: Offset.zero).animate(CurvedAnimation(parent: _snapCtrl, curve: Curves.elasticOut));
      _snapCtrl.forward(from: 0).then((_) => setState(() => _drag = Offset.zero));
    }
  }

  @override
  Widget build(BuildContext context) {
    final cards = widget.cards;
    final total = cards.length;

    if (total == 0) return const SizedBox.shrink();

    final top = widget.topIndex % total;
    final mid = (top + 1) % total;
    final back = (top + 2) % total;

    return AnimatedBuilder(
      animation: Listenable.merge([_fleeCtrl, _snapCtrl]),
      builder: (_, __) {
        Offset offset = _drag;
        double opacity = 1.0;

        if (_isFleeing) {
          offset = _fleeAnim.value;
          opacity = _fleeOpacity.value;
        } else if (_snapCtrl.isAnimating) {
          offset = _snapAnim.value;
        }

        final angle = (offset.dx / 300).clamp(-0.5, 0.5);
        final progress = (offset.dx / 120).clamp(-1.0, 1.0);
        final swipeLeft = progress < -0.25;
        final swipeRight = progress > 0.25;

        final swipeAmt = (offset.dx.abs() / 120).clamp(0.0, 1.0);

        final midScale = 0.91 + 0.09 * swipeAmt;
        final midTranslateX = 30.0 - 30.0 * swipeAmt;
        final midTranslateY = 14.0 - 14.0 * swipeAmt;
        final midRotate = 0.06 - 0.06 * swipeAmt;
        final midOpacity = 0.60 + 0.40 * swipeAmt;

        final backScale = 0.91 + 0.05 * swipeAmt;
        final backOpacity = 0.60 + 0.20 * swipeAmt;

        return Stack(
          clipBehavior: Clip.none,
          children: [
            if (total > 2)
              Positioned.fill(
                child: Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..translate(-30.0, 14.0)
                    ..rotateZ(-0.06)
                    ..scale(backScale),
                  child: _CardWidget(data: cards[back], opacity: backOpacity),
                ),
              ),
            if (total > 1)
              Positioned.fill(
                child: Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..translate(midTranslateX, midTranslateY)
                    ..rotateZ(midRotate)
                    ..scale(midScale),
                  child: _CardWidget(data: cards[mid], opacity: midOpacity),
                ),
              ),
            Positioned.fill(
              child: GestureDetector(
                onTap: () {
                  if (cards[top].originalGroup != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => GroupDetailsScreen(group: cards[top].originalGroup!),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('This is a demo card. Create a real group to see full details!')),
                    );
                  }
                },
                onHorizontalDragStart: _onPanStart,
                onHorizontalDragUpdate: _onPanUpdate,
                onHorizontalDragEnd: _onPanEnd,
                behavior: HitTestBehavior.opaque,
                child: Transform(
                  alignment: Alignment.bottomCenter,
                  transform: Matrix4.identity()
                    ..translate(offset.dx, offset.dy)
                    ..rotateZ(angle),
                  child: Stack(
                    children: [
                      _CardWidget(data: cards[top], opacity: opacity),
                      if (swipeRight)
                        Positioned(
                          top: 28,
                          left: 24,
                          child: Opacity(
                            opacity: progress.clamp(0.0, 1.0),
                            child: _SwipeLabel(label: 'JOIN', color: Colors.greenAccent.shade400),
                          ),
                        ),
                      if (swipeLeft)
                        Positioned(
                          top: 28,
                          right: 24,
                          child: Opacity(
                            opacity: (-progress).clamp(0.0, 1.0),
                            child: _SwipeLabel(label: 'SKIP', color: Colors.redAccent),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SwipeLabel extends StatelessWidget {
  final String label;
  final Color color;
  const _SwipeLabel({required this.label, required this.color});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
    decoration: BoxDecoration(
      color: color.withOpacity(0.15),
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: color, width: 2),
    ),
    child: Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 14, letterSpacing: 1.2)),
  );
}

class _CardData {
  final TravelGroup? originalGroup;
  final String imageUrl, locationName, description, date, duration, category;
  final List<String> memberAvatars;
  final bool isFavourite;
  final double price;

  const _CardData({
    this.originalGroup,
    required this.imageUrl,
    required this.locationName,
    required this.description,
    required this.date,
    required this.duration,
    required this.category,
    required this.memberAvatars,
    required this.isFavourite,
    required this.price,
  });
}

class _CardWidget extends ConsumerWidget {
  final _CardData data;
  final double opacity;
  const _CardWidget({required this.data, required this.opacity});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool isBookmarked = data.originalGroup != null
        ? ref.watch(bookmarkedGroupsProvider).contains(data.originalGroup!.id)
        : data.isFavourite;

    return Opacity(
      opacity: opacity,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.4), blurRadius: 20, offset: const Offset(0, 10))],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(32),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(data.imageUrl, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(color: const Color(0xFF465EA6))),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withOpacity(0.0), _kCard.withOpacity(0.85), _kCard],
                    stops: const [0.0, 0.45, 0.75, 1.0],
                  ),
                ),
              ),
              Positioned(
                top: 20,
                left: 20,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withOpacity(0.1)),
                  ),
                  child: Row(children: [
                    Container(width: 6, height: 6, decoration: const BoxDecoration(color: Colors.greenAccent, shape: BoxShape.circle)),
                    const SizedBox(width: 6),
                    const Text('Active', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                  ]),
                ),
              ),
              Positioned(
                top: 20,
                right: 20,
                child: GestureDetector(
                  onTap: () {
                    if (data.originalGroup != null) {
                      ref.read(bookmarkedGroupsProvider.notifier).toggleBookmark(data.originalGroup!.id);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Cannot save demo cards. Create a real group!')),
                      );
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white.withOpacity(0.1)),
                    ),
                    child: Icon(
                      isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(data.locationName, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(data.description,
                          style: TextStyle(color: Colors.white.withOpacity(0.75), fontSize: 14, height: 1.4),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 12),
                      Row(children: [
                        SizedBox(
                          width: (data.memberAvatars.length * 20.0) + 10,
                          height: 32,
                          child: Stack(
                            children: List.generate(
                                data.memberAvatars.length,
                                    (i) => Positioned(
                                  left: i * 20.0,
                                  child: Container(
                                    decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: _kCard, width: 2)),
                                    child: CircleAvatar(radius: 14, backgroundImage: NetworkImage(data.memberAvatars[i])),
                                  ),
                                )),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.12), borderRadius: BorderRadius.circular(14)),
                          child: const Text('+1', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 12),
                        const Text('1 member', style: TextStyle(color: Colors.white60, fontSize: 13)),
                      ]),
                      const SizedBox(height: 12),
                      Divider(color: Colors.white.withOpacity(0.1), height: 1, thickness: 1),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(child: _infoItem(Icons.route_outlined, 'STARTING', data.date)),
                          Expanded(
                              child: _infoItem(
                                  Icons.currency_rupee_rounded, 'PRICE', data.price > 0 ? '₹${data.price.toInt()}' : 'Free')),
                          Expanded(child: _infoItem(Icons.calendar_month_outlined, 'DURATION', data.duration)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoItem(IconData icon, String label, String value) => Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Icon(icon, color: Colors.white.withOpacity(0.6), size: 18),
      const SizedBox(width: 6),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label,
                style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 9, letterSpacing: 0.8),
                maxLines: 1,
                overflow: TextOverflow.ellipsis),
            const SizedBox(height: 2),
            Text(value,
                style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                maxLines: 1,
                overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    ],
  );
}