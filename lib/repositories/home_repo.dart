import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:packmeup/models/destination_model.dart';

class HomeRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instanceFor(
    app: FirebaseFirestore.instance.app,
    databaseId: 'default',
  );

  Future<void> addDestination(Destination destination) async {
    try {
      await _firestore.collection('destinations').add(destination.toJson());
      debugPrint('Destination added: ${destination.locationName}');
    } catch (e) {
      debugPrint('Error adding destination: $e');
    }
  }

  Future<void> uploadAllLocalDataToFirestore() async {
    for (final dest in getDestinations()) {
      try {
        await _firestore.collection('destinations').doc(dest.locationName).set(dest.toJson());
        debugPrint('✅ Uploaded: ${dest.locationName}');
      } catch (e) {
        debugPrint('❌ Failed: ${dest.locationName} — $e');
      }
    }
    for (final adv in getAdventures()) {
      try {
        await _firestore.collection('adventures').doc(adv.title).set(adv.toJson());
        debugPrint('✅ Uploaded adventure: ${adv.title}');
      } catch (e) {
        debugPrint('❌ Failed adventure: ${adv.title} — $e');
      }
    }
    debugPrint('🚀 Upload complete');
  }

  Stream<List<Destination>> getDestinationsStream() async* {
    final local = getDestinations();
    try {
      await for (final snap in _firestore.collection('destinations').snapshots()) {
        if (snap.docs.isEmpty) {
          yield local;
        } else {
          final fsMap = <String, Destination>{
            for (final doc in snap.docs)
              if (Destination.fromFirestore(doc).locationName.isNotEmpty)
                Destination.fromFirestore(doc).locationName: Destination.fromFirestore(doc),
          };
          final merged = local.map((l) => fsMap[l.locationName] ?? l).toList();
          for (final d in fsMap.values) {
            if (!merged.any((m) => m.locationName == d.locationName)) merged.add(d);
          }
          debugPrint('✅ ${merged.length} destinations merged');
          yield merged;
        }
      }
    } catch (e) {
      debugPrint('🚨 Firestore Destinations error: $e');
      yield local;
    }
  }

  Stream<List<AdventureItem>> getAdventuresStream() async* {
    final local = getAdventures();
    try {
      await for (final snap in _firestore.collection('adventures').snapshots()) {
        if (snap.docs.isEmpty) {
          yield local;
        } else {
          final fsMap = <String, AdventureItem>{
            for (final doc in snap.docs)
              if (AdventureItem.fromFirestore(doc).title.isNotEmpty)
                AdventureItem.fromFirestore(doc).title: AdventureItem.fromFirestore(doc),
          };
          final merged = local.map((l) => fsMap[l.title] ?? l).toList();
          for (final a in fsMap.values) {
            if (!merged.any((m) => m.title == a.title)) merged.add(a);
          }
          debugPrint('✅ ${merged.length} adventures merged');
          yield merged;
        }
      }
    } catch (e) {
      debugPrint('🚨 Firestore Adventures error: $e');
      yield local;
    }
  }

  List<Destination> getDestinations() => [
    Destination(
      category: 'Mountains', state: 'Himachal Pradesh',
      imageUrl: 'https://static.thehosteller.com/blogimage/Shangard%20Meadows%20(1)-1702370600330.jpg',
      rating: '4.8', reviewCount: '1,648', locationName: 'Shangarh',
      cost: '₹ 20k-25k', days: '7', pace: '5 Left',
      description: 'A hidden paradise in Himachal Pradesh, known for its lush green meadows and ancient temples.',
      weather: '18°C Breezy', bestTime: 'Mar - Jun',
      topAdventure: 'Trekking',
    ),
    Destination(
      category: 'Mountains', state: 'Himachal Pradesh',
      imageUrl: 'https://www.asapholidays.com/blog/wp-content/uploads/2025/04/Best-Places-to-Visit-in-South-Goa-2025-04-29T172645.434_11zon.webp',
      rating: '4.8', reviewCount: '1,648', locationName: 'Barot Valley',
      cost: '₹ 20k-25k', days: '4/3', pace: 'Moderate',
      description: 'Famous for its trout fishing and quiet trails nestled amidst thick cedar forests.',
      weather: '20°C Mild', bestTime: 'Sep - Nov',
      topAdventure: 'Fishing',
    ),
    Destination(
      category: 'Mountains', state: 'Himachal Pradesh',
      imageUrl: 'https://birbillingparagliding.com/blog/wp-content/uploads/2024/12/Winch-Camp-Trek-1024x597.jpg',
      rating: '4.8', reviewCount: '1,648', locationName: 'Bir Barot',
      cost: '₹ 20k-25k', days: '5/4', pace: 'Moderate',
      description: 'Famous for its trout fishing and quiet trails nestled amidst thick cedar forests.',
      weather: '20°C Mild', bestTime: 'Sep - Nov',
      topAdventure: 'Paragliding',
    ),
    Destination(
      category: 'Mountains',
      imageUrl: 'https://images.nativeplanet.com/img/2021/04/srinagar-1619440270.jpg',
      rating: '4.8', reviewCount: '1,648', locationName: 'Kashmir Valley',
      cost: '₹ 20k-25k', days: '7', pace: '5 Left',
      description: 'Experience heaven on earth with pristine lakes, snow-capped peaks, and Shikara rides.',
      weather: '12°C Clear', bestTime: 'Apr - Oct',
      topAdventure: 'Mountaineering',
    ),
    Destination(
      category: 'Mountains',
      imageUrl: 'https://media.insider.in/image/upload/c_crop,g_custom/v1569331294/xmh76gaqgfckewmbh1lb.jpg',
      rating: '4.8', reviewCount: '1,648', locationName: 'Spiti',
      cost: '₹ 20k-25k', days: '7', pace: '5 Left',
      description: 'Cold desert with ancient monasteries, surreal landscapes, and some of the world\'s highest roads.',
      weather: '-2°C Cold', bestTime: 'May - Oct',
      topAdventure: 'Road Trip',
    ),
    Destination(
      category: 'Beaches',
      imageUrl: 'https://www.tourmyindia.com/states/goa/image/beaches-goa.webp',
      rating: '4.6', reviewCount: '3,410', locationName: 'Goa',
      cost: '₹ 15k-20k', days: '5', pace: '8 Left',
      description: 'Experience the perfect blend of luxury and nature at this beautiful beachfront paradise.',
      weather: '27°C Sunny', bestTime: 'Nov - Feb',
      topAdventure: 'Surfing',
    ),
    Destination(
      category: 'Deserts',
      imageUrl: 'https://i0.wp.com/stampedmoments.com/wp-content/uploads/2025/10/landscape-spiti-valley-winter-2.jpg?fit=946%2C561&ssl=1',
      rating: '4.9', reviewCount: '720', locationName: 'Thar Desert Glamping',
      cost: '₹ 6k-9k', days: '3', pace: '4 Left',
      description: 'Sleep under the stars in premium tents and enjoy thrilling dune bashing safaris.',
      weather: '32°C Hot', bestTime: 'Oct - Mar',
      topAdventure: 'Star gazing',
    ),
    Destination(
      category: 'Treks',
      imageUrl: 'https://cdn.trekthehimalayas.com/images/ValleyofFlowersTrek/Slider/fa912eb2-7826-430a-b75c-aeaed9a15f56_valley%20of%20flowers%20slider%20desk%20(1).webp',
      rating: '4.9', reviewCount: '890', locationName: 'Valley of Flowers',
      cost: '₹ 8k-10k', days: '4', pace: '3 Left',
      description: 'A vibrant UNESCO world heritage site trek blooming with hundreds of alpine flowers.',
      weather: '15°C Foggy', bestTime: 'Jul - Sep',
      topAdventure: '',
    ),
    Destination(
      category: 'Treks',
      imageUrl: 'https://themountainhike.com/wp-content/uploads/2024/08/kedarkantha-02.jpg',
      rating: '4.9', reviewCount: '1,120', locationName: 'Kedarkantha Summit',
      cost: '₹ 7k-9k', days: '5', pace: '6 Left',
      description: 'A classic winter trek offering 360-degree views of mighty Himalayan ranges.',
      weather: '-5°C Snowy', bestTime: 'Dec - Apr',
      topAdventure: '',
    ),
  ];

  List<AdventureItem> getAdventures() => [
    AdventureItem(title: 'Paragliding',          cost: '₹ 3k',   rating: '4.8', imageUrl: 'https://imgcld.yatra.com/ytimages/image/upload/v1517481370/AdvNation/ANN_TRP513/Paragliding-in-India_1438933021_5FIJFm.jpg',              tags: ['Mountains']),
    AdventureItem(title: 'Skiing',               cost: '₹ 1.5k', rating: '4.6', imageUrl: 'https://tse3.mm.bing.net/th/id/OIP.G9pyWv-qa4i9L0vaZfJC_AHaE7?r=0&pid=ImgDetMain&o=7&rm=3',                                                  tags: ['Mountains', 'Forests']),
    AdventureItem(title: 'Mountaineering',       cost: '₹ 1.5k', rating: '4.6', imageUrl: 'https://tse3.mm.bing.net/th/id/OIP.qFYusy01_b36UGMwG0TJGwHaEK?r=0&pid=ImgDetMain&o=7&rm=3',                                                  tags: ['Mountains', 'Forests']),
    AdventureItem(title: 'Rock Climbing',        cost: '₹ 1.5k', rating: '4.6', imageUrl: 'https://tse3.mm.bing.net/th/id/OIP.vxKAV6QeNO2KxOGJVoQd4gHaEA?r=0&pid=ImgDetMain&o=7&rm=3',                                                  tags: ['Mountains', 'Forests']),
    AdventureItem(title: 'Scuba Diving Lesson',  cost: '₹ 4.5k', rating: '4.9', imageUrl: 'https://images.unsplash.com/photo-1544551763-46a013bb70d5?w=500&auto=format&fit=crop&q=60',                                                    tags: ['Beaches']),
    AdventureItem(title: 'Speedboat Parasailing',cost: '₹ 2.2k', rating: '4.7', imageUrl: 'https://images.unsplash.com/photo-1534447677768-be436bb09401?w=500&auto=format&fit=crop&q=60',                                                 tags: ['Beaches']),
    AdventureItem(title: '4x4 Dune Bashing',     cost: '₹ 3.5k', rating: '4.8', imageUrl: 'https://images.unsplash.com/photo-1451187580459-43490279c0fa?w=500&auto=format&fit=crop&q=60',                                                 tags: ['Deserts']),
    AdventureItem(title: 'Desert Sandboarding',  cost: '₹ 1.2k', rating: '4.6', imageUrl: 'https://images.unsplash.com/photo-1509316975850-ff9c5deb0cd9?w=500&auto=format&fit=crop&q=60',                                                 tags: ['Deserts']),
    AdventureItem(title: 'Pro Porter & Mule Pack',cost: '₹ 2.5k',rating: '4.9', imageUrl: 'https://images.unsplash.com/photo-1501555088652-021faa106b9b?w=500&auto=format&fit=crop&q=60',                                                 tags: ['Treks']),
    AdventureItem(title: 'Alpine Tent Rental',   cost: '₹ 1.8k', rating: '4.7', imageUrl: 'https://images.unsplash.com/photo-1470246973918-29a93221c455?w=500&auto=format&fit=crop&q=60',                                                 tags: ['Treks']),
  ];

  List<TrendingLocation> getTrendingLocations() {
    final mountainFeatures = [
      {'icon': 'landscape', 'label': 'Snowy\nMountains'},
      {'icon': 'sailing',   'label': 'Stunning\nLakes'},
      {'icon': 'houseboat', 'label': 'Houseboats\n& Shikaras'},
      {'icon': 'forest',    'label': 'Pine\nForests'},
      {'icon': 'camera',    'label': 'Picture Perfect\nViews'},
    ];
    final beachFeatures = [
      {'icon': 'beach',      'label': 'Sandy\nBeaches'},
      {'icon': 'surfing',    'label': 'Water\nSports'},
      {'icon': 'sunset',     'label': 'Beautiful\nSunsets'},
      {'icon': 'restaurant', 'label': 'Coastal\nFood'},
      {'icon': 'camera',     'label': 'Scenic\nViews'},
    ];
    final religiousFeatures = [
      {'icon': 'temple',   'label': 'Ancient\nTemples'},
      {'icon': 'water',    'label': 'Holy\nRivers'},
      {'icon': 'festival', 'label': 'Spiritual\nVibes'},
      {'icon': 'explore',  'label': 'Local\nCulture'},
      {'icon': 'camera',   'label': 'Peaceful\nViews'},
    ];

    return [
      TrendingLocation(
        name: 'Kashmir',
        imageUrl: 'https://media.cntraveler.com/photos/643d5d0a5722b1af03793a06/16:9/w_2560%2Cc_limit/Dal%2520Lake_GettyImages-1323846766.jpg',
        quote: 'No matter the month you visit, it always remains the heaven on Earth',
        features: mountainFeatures,
      ),
      TrendingLocation(
        name: 'Nainital',
        imageUrl: 'https://www.nainital.info/wp-content/uploads/2014/06/Naina-Peak-Nainital-view-of-nainital-at-night.jpg',
        quote: 'The city of lakes, surrounded by majestic hills',
        features: mountainFeatures,
      ),
      TrendingLocation(
        name: 'Prayagraj',
        imageUrl: 'https://media-cdn.tripadvisor.com/media/photo-s/16/8f/b0/a3/photo2jpg.jpg',
        quote: 'The confluence of faith, history, and holy rivers',
        features: religiousFeatures,
      ),
      TrendingLocation(
        name: 'Rishikesh',
        imageUrl: 'https://www.travelalaska.com/sites/default/files/2021-12/ExploreAlaska_Itineraries_River%20Rafting%20in%20Southcentral%20Alaska_Hero_%28ATIA%2C%20Michael%20DeYoung%29_2.jpg',
        quote: 'The Yoga capital of the world and thrill-seeker paradise',
        features: religiousFeatures,
      ),
      TrendingLocation(
        name: 'Mussoorie',
        imageUrl: 'https://tse3.mm.bing.net/th/id/OIP.xVIoQPDq-JX_zyhvqE-vbAHaEK?r=0&pid=ImgDetMain&o=7&rm=3',
        quote: 'Queen of the hills, offering spectacular views of the Doon Valley',
        features: mountainFeatures,
      ),
      TrendingLocation(
        name: 'Kerala',
        imageUrl: 'https://www.authenticindiatours.com/app/uploads/2022/05/10-reasons-to-visit-Kerala-Kumarakom-Back-Waters-Boat-House-1400x550-c-default.jpg',
        quote: "God's own country with serene backwaters and lush greenery",
        features: beachFeatures,
      ),
      TrendingLocation(
        name: 'Haridwar',
        imageUrl: 'https://abhimantrit.com/wp-content/uploads/2023/03/Timing-of-Ganga-Aarti-Haridwar-742x460.jpg',
        quote: 'Gateway to the Gods and the sacred Ganges',
        features: religiousFeatures,
      ),
      TrendingLocation(
        name: 'Udaipur',
        imageUrl: 'https://s3.india.com/wp-content/uploads/2024/04/Feature-Image_-Udaipur.jpg',
        quote: 'The Venice of the East, famed for its lakes and palaces',
        features: [
          {'icon': 'sailing',    'label': 'Royal\nLakes'},
          {'icon': 'explore',    'label': 'Grand\nPalaces'},
          {'icon': 'festival',   'label': 'Rich\nHeritage'},
          {'icon': 'restaurant', 'label': 'Fine\nDining'},
          {'icon': 'camera',     'label': 'Scenic\nViews'},
        ],
      ),
      TrendingLocation(
        name: 'Goa',
        imageUrl: 'https://www.agoda.com/wp-content/uploads/2023/02/Goa-overview-things-to-do-in-goa.jpg',
        quote: 'Golden sands, swaying palms, and vibrant shores',
        features: beachFeatures,
      ),
      TrendingLocation(
        name: 'Meghalaya',
        imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS4gFSpYmL-ebqp8zDvz8egAWMsmQkRdEOTbKCFdVeKhZXivtfzcNGKm_tDgSqDS3OYI-4&usqp=CAU',
        quote: 'The abode of clouds and living root bridges',
        features: mountainFeatures,
      ),
      TrendingLocation(
        name: 'Himachal Pradesh',
        imageUrl: 'https://tse4.mm.bing.net/th/id/OIP.xMxLVL1NwbTBEB7H3enmOAHaLH?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
        quote: 'A land of apple orchards, ancient temples and breathtaking mountain trails',
        features: mountainFeatures,
        cities: ['Shangarh', 'Barot Valley', 'Bir Barot'],
      ),
    ];
  }
}