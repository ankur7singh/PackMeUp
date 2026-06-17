import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'favorites_screen.dart';
import 'home.dart';
import 'package:packmeup/models/destination_model.dart';
import 'joined_group.dart';
import 'package:packmeup/contact_us.dart';
import 'manage_group.dart';
import 'about_us.dart';

class AppDrawerMenu extends ConsumerStatefulWidget {
  const AppDrawerMenu({super.key});

  @override
  ConsumerState<AppDrawerMenu> createState() => _AppDrawerMenuState();
}

class _AppDrawerMenuState extends ConsumerState<AppDrawerMenu> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> _menuItems = [
    {'icon': Icons.groups_rounded, 'title': 'Manage Group'},
    {'icon': Icons.bookmark_rounded, 'title': 'Bookmarks'},
    {'icon': Icons.mail_outline, 'title': 'Messages'},
    {'icon': Icons.headset_mic_rounded, 'title': 'Contact Us'},
    {'icon': Icons.info_outline_rounded, 'title': 'About Us'},
    {'icon': Icons.person_outline, 'title': 'Joined Group'},
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: const Color(0xFF111A3A),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: size.height * 0.05),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.06),
              child: Row(
                children: [
                  Container(
                    width: size.width * 0.14,
                    height: size.width * 0.14,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFF111A3A),
                      boxShadow: [
                        BoxShadow(color: Color(0xFF060A17), blurRadius: 10, offset: Offset(4, 4)),
                        BoxShadow(color: Color(0xFF1D2C63), blurRadius: 10, offset: Offset(-4, -4)),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(3.0),
                      child: Container(
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [Color(0xFF23326B), Color(0xFF161F45)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Icon(Icons.person_rounded, color: Colors.white70, size: size.width * 0.07),
                      ),
                    ),
                  ),
                  SizedBox(width: size.width * 0.04),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Ankur Singh',
                          style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 4),
                        Text(
                          'singhankur.as3@gmail.com',
                          style: TextStyle(color: Colors.white70, fontSize: 11),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: size.height * 0.05),
            ...List.generate(
              _menuItems.length,
                  (index) => _buildNavItem(
                index,
                _menuItems[index]['icon'] as IconData,
                _menuItems[index]['title'] as String,
                size,
              ),
            ),
            const Spacer(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.06, vertical: size.height * 0.04),
              child: Row(
                children: [
                  Icon(Icons.settings, color: Colors.white.withOpacity(0.6), size: size.width * 0.05),
                  SizedBox(width: size.width * 0.03),
                  Text('Settings', style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14)),
                  SizedBox(width: size.width * 0.04),
                  Container(width: 1, height: size.height * 0.015, color: Colors.white.withOpacity(0.2)),
                  SizedBox(width: size.width * 0.04),
                  Text('Log out', style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String title, Size size) {
    final bool isActive = _selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() => _selectedIndex = index);

        if (title == 'Bookmarks') {
          final List<Destination> allDestinations = ref.read(destinationsProvider).value ?? [];
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => FavoritesScreen(allDestinations: allDestinations),
            ),
          );
        } else if (title == 'Manage Group') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ManageGroupsListScreen(),
            ),
          );
        } else if (title == 'Joined Group') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const JoinedGroupsListScreen(),
            ),
          );
        } else if (title == 'Contact Us') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ContactUsScreen(),
            ),
          );
        } else if (title == 'About Us') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AboutUsScreen(),
            ),
          );
        }
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: size.width * 0.04, vertical: size.height * 0.008),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.04, vertical: size.height * 0.015),
          decoration: BoxDecoration(
            color: const Color(0xFF111A3A),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isActive ? Colors.white.withOpacity(0.08) : Colors.transparent,
              width: 1,
            ),
            boxShadow: isActive
                ? [
              const BoxShadow(color: Color(0xFF060A17), blurRadius: 6, offset: Offset(3, 3)),
              const BoxShadow(color: Color(0xFF1D2C63), blurRadius: 6, offset: Offset(-3, -3)),
            ]
                : [],
          ),
          child: Row(
            children: [
              Icon(icon, color: isActive ? Colors.white : Colors.white.withOpacity(0.5), size: size.width * 0.06),
              SizedBox(width: size.width * 0.04),
              Text(
                title,
                style: TextStyle(
                  color: isActive ? Colors.white : Colors.white.withOpacity(0.5),
                  fontSize: 16,
                  fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}