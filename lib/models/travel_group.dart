import 'package:isar/isar.dart';
part 'travel_group.g.dart';

@embedded
class DayItinerary {
  String title;
  String description;

  DayItinerary({
    this.title = '',
    this.description = '',
  });

  Map<String, dynamic> toMap() => {'title': title, 'description': description};
  factory DayItinerary.fromMap(Map<String, dynamic> map) => DayItinerary(
    title: map['title'] as String? ?? '',
    description: map['description'] as String? ?? '',
  );
}

@embedded
class EmergencyContact {
  String name;
  String phone;

  EmergencyContact({
    this.name = '',
    this.phone = '',
  });

  Map<String, dynamic> toMap() => {'name': name, 'phone': phone};
  factory EmergencyContact.fromMap(Map<String, dynamic> map) => EmergencyContact(
    name: map['name'] as String? ?? '',
    phone: map['phone'] as String? ?? '',
  );
}

@collection
class TravelGroup {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  String? firestoreId;

  // ── Step 1 – Basic Info ──────────────────────────────────────────
  String groupName;
  String description;
  String tripType;
  String category;
  String? imageUrl;

  // ── Step 2 – Trip Details ────────────────────────────────────────
  String destination;
  String startCity;
  String endDestination;
  String route;
  double price;
  double advance;
  DateTime? startDate;
  DateTime? endDate;
  int maxMembers;
  String difficulty;
  String fitnessLevel;
  String accommodation;
  String transport;

  // ── Step 3 – Itinerary ───────────────────────────────────────────
  List<DayItinerary> itinerary;
  List<String> inclusions;
  List<String> exclusions;

  // ── Step 4 – Rules & Safety ──────────────────────────────────────
  EmergencyContact? emergencyContact;
  String ageLimit;
  String groupType;
  bool smokingAllowed;
  bool alcoholAllowed;
  bool petsAllowed;
  bool soloAllowed;
  bool firstAidAvailable;
  bool guideProvided;
  bool insuranceIncluded;

  TravelGroup({
    this.firestoreId,
    this.groupName = '',
    this.description = '',
    this.tripType = '',
    this.category = '',
    this.imageUrl,
    this.destination = '',
    this.startCity = '',
    this.endDestination = '',
    this.route = '',
    this.price = 0,
    this.advance = 0,
    this.startDate,
    this.endDate,
    this.maxMembers = 10,
    this.difficulty = '',
    this.fitnessLevel = '',
    this.accommodation = '',
    this.transport = '',
    this.itinerary = const [],
    this.inclusions = const [],
    this.exclusions = const [],
    this.emergencyContact,
    this.ageLimit = '',
    this.groupType = '',
    this.smokingAllowed = false,
    this.alcoholAllowed = false,
    this.petsAllowed = false,
    this.soloAllowed = false,
    this.firstAidAvailable = false,
    this.guideProvided = false,
    this.insuranceIncluded = false,
  });

  @ignore
  int get numberOfDays {
    if (startDate == null || endDate == null) return 0;
    return endDate!.difference(startDate!).inDays + 1;
  }

  @ignore
  String get totalDuration {
    final days = numberOfDays;
    if (days == 0) return '';
    return '$days ${days == 1 ? 'Day' : 'Days'}';
  }

  @ignore
  static List<String> get defaultInclusions => [
    'Accommodation', 'Meals (Breakfast & Dinner)', 'Local Transport',
    'Guide / Trip Leader', 'Entry Tickets & Permits', 'First Aid Support',
  ];

  @ignore
  static List<String> get defaultExclusions => [
    'Travel to Starting Point', 'Personal Expenses', 'Shopping', 'Travel Insurance',
  ];

  Map<String, dynamic> toMap() => {
    'groupName': groupName, 'description': description, 'tripType': tripType,
    'category': category, 'imageUrl': imageUrl, 'destination': destination,
    'startCity': startCity, 'endDestination': endDestination, 'route': route,
    'price': price, 'advance': advance,
    'startDate': startDate?.toIso8601String(),
    'endDate': endDate?.toIso8601String(),
    'maxMembers': maxMembers, 'difficulty': difficulty, 'fitnessLevel': fitnessLevel,
    'accommodation': accommodation, 'transport': transport,
    'itinerary': itinerary.map((d) => d.toMap()).toList(),
    'inclusions': inclusions, 'exclusions': exclusions,
    'emergencyContact': emergencyContact?.toMap(), 'ageLimit': ageLimit,
    'groupType': groupType, 'smokingAllowed': smokingAllowed, 'alcoholAllowed': alcoholAllowed,
    'petsAllowed': petsAllowed, 'soloAllowed': soloAllowed,
    'firstAidAvailable': firstAidAvailable, 'guideProvided': guideProvided,
    'insuranceIncluded': insuranceIncluded,
  };

  factory TravelGroup.fromMap(Map<String, dynamic> map, String docId) => TravelGroup(
    firestoreId: docId,
    groupName: map['groupName'] as String? ?? '',
    description: map['description'] as String? ?? '',
    tripType: map['tripType'] as String? ?? '',
    category: map['category'] as String? ?? '',
    imageUrl: map['imageUrl'] as String?,
    destination: map['destination'] as String? ?? '',
    startCity: map['startCity'] as String? ?? '',
    endDestination: map['endDestination'] as String? ?? '',
    route: map['route'] as String? ?? '',
    price: (map['price'] as num?)?.toDouble() ?? 0,
    advance: (map['advance'] as num?)?.toDouble() ?? 0,
    startDate: map['startDate'] != null ? DateTime.tryParse(map['startDate'] as String) : null,
    endDate: map['endDate'] != null ? DateTime.tryParse(map['endDate'] as String) : null,
    maxMembers: map['maxMembers'] as int? ?? 10,
    difficulty: map['difficulty'] as String? ?? '',
    fitnessLevel: map['fitnessLevel'] as String? ?? '',
    accommodation: map['accommodation'] as String? ?? '',
    transport: map['transport'] as String? ?? '',
    itinerary: (map['itinerary'] as List<dynamic>?)?.map((e) => DayItinerary.fromMap(e as Map<String, dynamic>)).toList() ?? [],
    inclusions: (map['inclusions'] as List<dynamic>?)?.cast<String>() ?? [],
    exclusions: (map['exclusions'] as List<dynamic>?)?.cast<String>() ?? [],
    emergencyContact: map['emergencyContact'] != null ? EmergencyContact.fromMap(map['emergencyContact'] as Map<String, dynamic>) : null,
    ageLimit: map['ageLimit'] as String? ?? '',
    groupType: map['groupType'] as String? ?? '',
    smokingAllowed: map['smokingAllowed'] as bool? ?? false,
    alcoholAllowed: map['alcoholAllowed'] as bool? ?? false,
    petsAllowed: map['petsAllowed'] as bool? ?? false,
    soloAllowed: map['soloAllowed'] as bool? ?? false,
    firstAidAvailable: map['firstAidAvailable'] as bool? ?? false,
    guideProvided: map['guideProvided'] as bool? ?? false,
    insuranceIncluded: map['insuranceIncluded'] as bool? ?? false,
  );

  TravelGroup copyWith({
    String? groupName, String? description, String? tripType, String? category,
    String? imageUrl, bool clearImageUrl = false, String? destination, String? startCity,
    String? endDestination, String? route, double? price, double? advance,
    DateTime? startDate, DateTime? endDate, bool clearEndDate = false, int? maxMembers,
    String? difficulty, String? fitnessLevel, String? accommodation, String? transport,
    List<DayItinerary>? itinerary, List<String>? inclusions, List<String>? exclusions,
    EmergencyContact? emergencyContact, String? ageLimit, String? groupType,
    bool? smokingAllowed, bool? alcoholAllowed, bool? petsAllowed, bool? soloAllowed,
    bool? firstAidAvailable, bool? guideProvided, bool? insuranceIncluded,
  }) => TravelGroup(
    firestoreId: firestoreId,
    groupName: groupName ?? this.groupName, description: description ?? this.description,
    tripType: tripType ?? this.tripType, category: category ?? this.category,
    imageUrl: clearImageUrl ? null : (imageUrl ?? this.imageUrl),
    destination: destination ?? this.destination, startCity: startCity ?? this.startCity,
    endDestination: endDestination ?? this.endDestination, route: route ?? this.route,
    price: price ?? this.price, advance: advance ?? this.advance,
    startDate: startDate ?? this.startDate, endDate: clearEndDate ? null : (endDate ?? this.endDate),
    maxMembers: maxMembers ?? this.maxMembers, difficulty: difficulty ?? this.difficulty,
    fitnessLevel: fitnessLevel ?? this.fitnessLevel, accommodation: accommodation ?? this.accommodation,
    transport: transport ?? this.transport, itinerary: itinerary ?? this.itinerary,
    inclusions: inclusions ?? this.inclusions, exclusions: exclusions ?? this.exclusions,
    emergencyContact: emergencyContact ?? this.emergencyContact, ageLimit: ageLimit ?? this.ageLimit,
    groupType: groupType ?? this.groupType, smokingAllowed: smokingAllowed ?? this.smokingAllowed,
    alcoholAllowed: alcoholAllowed ?? this.alcoholAllowed, petsAllowed: petsAllowed ?? this.petsAllowed,
    soloAllowed: soloAllowed ?? this.soloAllowed, firstAidAvailable: firstAidAvailable ?? this.firstAidAvailable,
    guideProvided: guideProvided ?? this.guideProvided, insuranceIncluded: insuranceIncluded ?? this.insuranceIncluded,
  );
}