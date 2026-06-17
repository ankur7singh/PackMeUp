import 'package:cloud_firestore/cloud_firestore.dart';

class Destination {
  final String category, imageUrl, rating, reviewCount, locationName,
      cost, days, pace, description, weather, bestTime, topAdventure, state;

  Destination({
    required this.category,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
    required this.locationName,
    required this.cost,
    required this.days,
    required this.pace,
    required this.description,
    required this.weather,
    required this.bestTime,
    required this.topAdventure,
    this.state = '',
  });

  factory Destination.fromFirestore(DocumentSnapshot doc) {
    final data = (doc.data() as Map<String, dynamic>?) ?? {};
    return Destination(
      category:     data['category']?.toString()     ?? '',
      imageUrl:     data['imageUrl']?.toString()     ?? '',
      rating:       data['rating']?.toString()       ?? '0',
      reviewCount:  data['reviewCount']?.toString()  ?? '0',
      locationName: data['locationName']?.toString() ?? '',
      cost:         data['cost']?.toString()         ?? '',
      days:         data['days']?.toString()         ?? '',
      pace:         data['pace']?.toString()         ?? '',
      description:  data['description']?.toString()  ?? '',
      weather:      data['weather']?.toString()      ?? '',
      bestTime:     data['bestTime']?.toString()     ?? '',
      topAdventure: data['topAdventure']?.toString() ?? 'Adventure',
      state:        data['state']?.toString()        ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'category': category, 'imageUrl': imageUrl, 'rating': rating,
    'reviewCount': reviewCount, 'locationName': locationName, 'cost': cost,
    'days': days, 'pace': pace, 'description': description,
    'weather': weather, 'bestTime': bestTime, 'topAdventure': topAdventure,
    'state': state,
  };
}

class AdventureItem {
  final String title, cost, rating, imageUrl;
  final List<String> tags;

  AdventureItem({
    required this.title,
    required this.cost,
    required this.rating,
    required this.imageUrl,
    required this.tags,
  });

  factory AdventureItem.fromFirestore(DocumentSnapshot doc) {
    final data = (doc.data() as Map<String, dynamic>?) ?? {};
    return AdventureItem(
      title:    data['title']?.toString()    ?? '',
      cost:     data['cost']?.toString()     ?? '',
      rating:   data['rating']?.toString()   ?? '0',
      imageUrl: data['imageUrl']?.toString() ?? '',
      tags:     List<String>.from(data['tags'] ?? []),
    );
  }

  Map<String, dynamic> toJson() => {
    'title': title, 'cost': cost,
    'rating': rating, 'imageUrl': imageUrl, 'tags': tags,
  };
}

class TrendingLocation {
  final String name;
  final String imageUrl;
  final String quote;
  final List<Map<String, String>> features;
  final List<String> cities;

  const TrendingLocation({
    required this.name,
    required this.imageUrl,
    required this.quote,
    this.features = const [],
    this.cities = const [],
  });

  bool get isState => cities.isNotEmpty;
}

class DestinationDetails {
  final String name;
  final String quote;
  final String heroImageUrl;
  final List<Map<String, String>> features;
  final List<Destination> packages;

  const DestinationDetails({
    required this.name,
    required this.quote,
    required this.heroImageUrl,
    this.features = const [],
    required this.packages,
  });
}