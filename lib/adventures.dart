import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:packmeup/models/destination_model.dart';
import 'home.dart';
import 'trip_details.dart';

class AdventureDestinationsScreen extends ConsumerWidget {
  final AdventureItem adventure;

  const AdventureDestinationsScreen({super.key, required this.adventure});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final destAsync = ref.watch(destinationsProvider);
    final size = MediaQuery.sizeOf(context);
    const Color backgroundColor = Color(0xFF1B2754);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: destAsync.when(
        loading: () => const Center(child: CircularProgressIndicator(color: Colors.white)),
        error: (err, stack) => Center(child: Text('Error: $err', style: const TextStyle(color: Colors.white))),
        data: (allDestinations) {
          final matchingDestinations = allDestinations.where((dest) {
            return dest.topAdventure.toLowerCase() == adventure.title.toLowerCase();
          }).toList();

          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverAppBar(
                expandedHeight: size.height * 0.35,
                pinned: true,
                stretch: true,
                backgroundColor: backgroundColor,
                elevation: 0,
                iconTheme: const IconThemeData(color: Colors.white),
                titleSpacing: 0,
                flexibleSpace: FlexibleSpaceBar(
                  centerTitle: false,
                  titlePadding: EdgeInsets.only(left: size.width * 0.05, bottom: size.height * 0.02),
                  title: Text(
                    '${adventure.title} Spots',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      shadows: [Shadow(color: Colors.black54, blurRadius: 8, offset: Offset(0, 2))],
                    ),
                  ),
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Hero(
                        tag: 'adventure-${adventure.title}',
                        child: Image.network(
                          adventure.imageUrl,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withOpacity(0.4),
                              Colors.transparent,
                              backgroundColor.withOpacity(0.8),
                              backgroundColor,
                            ],
                            stops: const [0.0, 0.4, 0.8, 1.0],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(size.width * 0.05, size.height * 0.02, size.width * 0.05, size.height * 0.01),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white.withOpacity(0.2)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.location_on_outlined, color: Colors.white70, size: 14),
                            const SizedBox(width: 4),
                            Text(
                              "${matchingDestinations.length} Locations",
                              style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      Text(
                        "Starting at ${adventure.cost}",
                        style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),
              if (matchingDestinations.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.travel_explore, size: size.width * 0.15, color: Colors.white.withOpacity(0.2)),
                        SizedBox(height: size.height * 0.02),
                        Text(
                          'No ${adventure.title} spots yet.',
                          style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 16),
                        ),
                        SizedBox(height: size.height * 0.01),
                        Text(
                          'Check back soon for new trips!',
                          style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: EdgeInsets.only(left: size.width * 0.05, bottom: size.height * 0.05),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                          (context, index) {
                        final destination = matchingDestinations[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => TripDetailsScreen(destination: destination)),
                            );
                          },
                          child: DestinationContainer(destination: destination),
                        );
                      },
                      childCount: matchingDestinations.length,
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}