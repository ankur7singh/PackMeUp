// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'travel_group.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetTravelGroupCollection on Isar {
  IsarCollection<TravelGroup> get travelGroups => this.collection();
}

const TravelGroupSchema = CollectionSchema(
  name: r'TravelGroup',
  id: 321423616803171423,
  properties: {
    r'accommodation': PropertySchema(
      id: 0,
      name: r'accommodation',
      type: IsarType.string,
    ),
    r'advance': PropertySchema(
      id: 1,
      name: r'advance',
      type: IsarType.double,
    ),
    r'ageLimit': PropertySchema(
      id: 2,
      name: r'ageLimit',
      type: IsarType.string,
    ),
    r'alcoholAllowed': PropertySchema(
      id: 3,
      name: r'alcoholAllowed',
      type: IsarType.bool,
    ),
    r'category': PropertySchema(
      id: 4,
      name: r'category',
      type: IsarType.string,
    ),
    r'description': PropertySchema(
      id: 5,
      name: r'description',
      type: IsarType.string,
    ),
    r'destination': PropertySchema(
      id: 6,
      name: r'destination',
      type: IsarType.string,
    ),
    r'difficulty': PropertySchema(
      id: 7,
      name: r'difficulty',
      type: IsarType.string,
    ),
    r'emergencyContact': PropertySchema(
      id: 8,
      name: r'emergencyContact',
      type: IsarType.object,
      target: r'EmergencyContact',
    ),
    r'endDate': PropertySchema(
      id: 9,
      name: r'endDate',
      type: IsarType.dateTime,
    ),
    r'endDestination': PropertySchema(
      id: 10,
      name: r'endDestination',
      type: IsarType.string,
    ),
    r'exclusions': PropertySchema(
      id: 11,
      name: r'exclusions',
      type: IsarType.stringList,
    ),
    r'firestoreId': PropertySchema(
      id: 12,
      name: r'firestoreId',
      type: IsarType.string,
    ),
    r'firstAidAvailable': PropertySchema(
      id: 13,
      name: r'firstAidAvailable',
      type: IsarType.bool,
    ),
    r'fitnessLevel': PropertySchema(
      id: 14,
      name: r'fitnessLevel',
      type: IsarType.string,
    ),
    r'groupName': PropertySchema(
      id: 15,
      name: r'groupName',
      type: IsarType.string,
    ),
    r'groupType': PropertySchema(
      id: 16,
      name: r'groupType',
      type: IsarType.string,
    ),
    r'guideProvided': PropertySchema(
      id: 17,
      name: r'guideProvided',
      type: IsarType.bool,
    ),
    r'imageUrl': PropertySchema(
      id: 18,
      name: r'imageUrl',
      type: IsarType.string,
    ),
    r'inclusions': PropertySchema(
      id: 19,
      name: r'inclusions',
      type: IsarType.stringList,
    ),
    r'insuranceIncluded': PropertySchema(
      id: 20,
      name: r'insuranceIncluded',
      type: IsarType.bool,
    ),
    r'itinerary': PropertySchema(
      id: 21,
      name: r'itinerary',
      type: IsarType.objectList,
      target: r'DayItinerary',
    ),
    r'maxMembers': PropertySchema(
      id: 22,
      name: r'maxMembers',
      type: IsarType.long,
    ),
    r'petsAllowed': PropertySchema(
      id: 23,
      name: r'petsAllowed',
      type: IsarType.bool,
    ),
    r'price': PropertySchema(
      id: 24,
      name: r'price',
      type: IsarType.double,
    ),
    r'route': PropertySchema(
      id: 25,
      name: r'route',
      type: IsarType.string,
    ),
    r'smokingAllowed': PropertySchema(
      id: 26,
      name: r'smokingAllowed',
      type: IsarType.bool,
    ),
    r'soloAllowed': PropertySchema(
      id: 27,
      name: r'soloAllowed',
      type: IsarType.bool,
    ),
    r'startCity': PropertySchema(
      id: 28,
      name: r'startCity',
      type: IsarType.string,
    ),
    r'startDate': PropertySchema(
      id: 29,
      name: r'startDate',
      type: IsarType.dateTime,
    ),
    r'transport': PropertySchema(
      id: 30,
      name: r'transport',
      type: IsarType.string,
    ),
    r'tripType': PropertySchema(
      id: 31,
      name: r'tripType',
      type: IsarType.string,
    )
  },
  estimateSize: _travelGroupEstimateSize,
  serialize: _travelGroupSerialize,
  deserialize: _travelGroupDeserialize,
  deserializeProp: _travelGroupDeserializeProp,
  idName: r'id',
  indexes: {
    r'firestoreId': IndexSchema(
      id: 1863077355534729001,
      name: r'firestoreId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'firestoreId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {
    r'DayItinerary': DayItinerarySchema,
    r'EmergencyContact': EmergencyContactSchema
  },
  getId: _travelGroupGetId,
  getLinks: _travelGroupGetLinks,
  attach: _travelGroupAttach,
  version: '3.1.0+1',
);

int _travelGroupEstimateSize(
  TravelGroup object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.accommodation.length * 3;
  bytesCount += 3 + object.ageLimit.length * 3;
  bytesCount += 3 + object.category.length * 3;
  bytesCount += 3 + object.description.length * 3;
  bytesCount += 3 + object.destination.length * 3;
  bytesCount += 3 + object.difficulty.length * 3;
  {
    final value = object.emergencyContact;
    if (value != null) {
      bytesCount += 3 +
          EmergencyContactSchema.estimateSize(
              value, allOffsets[EmergencyContact]!, allOffsets);
    }
  }
  bytesCount += 3 + object.endDestination.length * 3;
  bytesCount += 3 + object.exclusions.length * 3;
  {
    for (var i = 0; i < object.exclusions.length; i++) {
      final value = object.exclusions[i];
      bytesCount += value.length * 3;
    }
  }
  {
    final value = object.firestoreId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.fitnessLevel.length * 3;
  bytesCount += 3 + object.groupName.length * 3;
  bytesCount += 3 + object.groupType.length * 3;
  {
    final value = object.imageUrl;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.inclusions.length * 3;
  {
    for (var i = 0; i < object.inclusions.length; i++) {
      final value = object.inclusions[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.itinerary.length * 3;
  {
    final offsets = allOffsets[DayItinerary]!;
    for (var i = 0; i < object.itinerary.length; i++) {
      final value = object.itinerary[i];
      bytesCount += DayItinerarySchema.estimateSize(value, offsets, allOffsets);
    }
  }
  bytesCount += 3 + object.route.length * 3;
  bytesCount += 3 + object.startCity.length * 3;
  bytesCount += 3 + object.transport.length * 3;
  bytesCount += 3 + object.tripType.length * 3;
  return bytesCount;
}

void _travelGroupSerialize(
  TravelGroup object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.accommodation);
  writer.writeDouble(offsets[1], object.advance);
  writer.writeString(offsets[2], object.ageLimit);
  writer.writeBool(offsets[3], object.alcoholAllowed);
  writer.writeString(offsets[4], object.category);
  writer.writeString(offsets[5], object.description);
  writer.writeString(offsets[6], object.destination);
  writer.writeString(offsets[7], object.difficulty);
  writer.writeObject<EmergencyContact>(
    offsets[8],
    allOffsets,
    EmergencyContactSchema.serialize,
    object.emergencyContact,
  );
  writer.writeDateTime(offsets[9], object.endDate);
  writer.writeString(offsets[10], object.endDestination);
  writer.writeStringList(offsets[11], object.exclusions);
  writer.writeString(offsets[12], object.firestoreId);
  writer.writeBool(offsets[13], object.firstAidAvailable);
  writer.writeString(offsets[14], object.fitnessLevel);
  writer.writeString(offsets[15], object.groupName);
  writer.writeString(offsets[16], object.groupType);
  writer.writeBool(offsets[17], object.guideProvided);
  writer.writeString(offsets[18], object.imageUrl);
  writer.writeStringList(offsets[19], object.inclusions);
  writer.writeBool(offsets[20], object.insuranceIncluded);
  writer.writeObjectList<DayItinerary>(
    offsets[21],
    allOffsets,
    DayItinerarySchema.serialize,
    object.itinerary,
  );
  writer.writeLong(offsets[22], object.maxMembers);
  writer.writeBool(offsets[23], object.petsAllowed);
  writer.writeDouble(offsets[24], object.price);
  writer.writeString(offsets[25], object.route);
  writer.writeBool(offsets[26], object.smokingAllowed);
  writer.writeBool(offsets[27], object.soloAllowed);
  writer.writeString(offsets[28], object.startCity);
  writer.writeDateTime(offsets[29], object.startDate);
  writer.writeString(offsets[30], object.transport);
  writer.writeString(offsets[31], object.tripType);
}

TravelGroup _travelGroupDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = TravelGroup(
    accommodation: reader.readStringOrNull(offsets[0]) ?? '',
    advance: reader.readDoubleOrNull(offsets[1]) ?? 0,
    ageLimit: reader.readStringOrNull(offsets[2]) ?? '',
    alcoholAllowed: reader.readBoolOrNull(offsets[3]) ?? false,
    category: reader.readStringOrNull(offsets[4]) ?? '',
    description: reader.readStringOrNull(offsets[5]) ?? '',
    destination: reader.readStringOrNull(offsets[6]) ?? '',
    difficulty: reader.readStringOrNull(offsets[7]) ?? '',
    emergencyContact: reader.readObjectOrNull<EmergencyContact>(
      offsets[8],
      EmergencyContactSchema.deserialize,
      allOffsets,
    ),
    endDate: reader.readDateTimeOrNull(offsets[9]),
    endDestination: reader.readStringOrNull(offsets[10]) ?? '',
    exclusions: reader.readStringList(offsets[11]) ?? const [],
    firestoreId: reader.readStringOrNull(offsets[12]),
    firstAidAvailable: reader.readBoolOrNull(offsets[13]) ?? false,
    fitnessLevel: reader.readStringOrNull(offsets[14]) ?? '',
    groupName: reader.readStringOrNull(offsets[15]) ?? '',
    groupType: reader.readStringOrNull(offsets[16]) ?? '',
    guideProvided: reader.readBoolOrNull(offsets[17]) ?? false,
    imageUrl: reader.readStringOrNull(offsets[18]),
    inclusions: reader.readStringList(offsets[19]) ?? const [],
    insuranceIncluded: reader.readBoolOrNull(offsets[20]) ?? false,
    itinerary: reader.readObjectList<DayItinerary>(
          offsets[21],
          DayItinerarySchema.deserialize,
          allOffsets,
          DayItinerary(),
        ) ??
        const [],
    maxMembers: reader.readLongOrNull(offsets[22]) ?? 10,
    petsAllowed: reader.readBoolOrNull(offsets[23]) ?? false,
    price: reader.readDoubleOrNull(offsets[24]) ?? 0,
    route: reader.readStringOrNull(offsets[25]) ?? '',
    smokingAllowed: reader.readBoolOrNull(offsets[26]) ?? false,
    soloAllowed: reader.readBoolOrNull(offsets[27]) ?? false,
    startCity: reader.readStringOrNull(offsets[28]) ?? '',
    startDate: reader.readDateTimeOrNull(offsets[29]),
    transport: reader.readStringOrNull(offsets[30]) ?? '',
    tripType: reader.readStringOrNull(offsets[31]) ?? '',
  );
  object.id = id;
  return object;
}

P _travelGroupDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset) ?? '') as P;
    case 1:
      return (reader.readDoubleOrNull(offset) ?? 0) as P;
    case 2:
      return (reader.readStringOrNull(offset) ?? '') as P;
    case 3:
      return (reader.readBoolOrNull(offset) ?? false) as P;
    case 4:
      return (reader.readStringOrNull(offset) ?? '') as P;
    case 5:
      return (reader.readStringOrNull(offset) ?? '') as P;
    case 6:
      return (reader.readStringOrNull(offset) ?? '') as P;
    case 7:
      return (reader.readStringOrNull(offset) ?? '') as P;
    case 8:
      return (reader.readObjectOrNull<EmergencyContact>(
        offset,
        EmergencyContactSchema.deserialize,
        allOffsets,
      )) as P;
    case 9:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 10:
      return (reader.readStringOrNull(offset) ?? '') as P;
    case 11:
      return (reader.readStringList(offset) ?? const []) as P;
    case 12:
      return (reader.readStringOrNull(offset)) as P;
    case 13:
      return (reader.readBoolOrNull(offset) ?? false) as P;
    case 14:
      return (reader.readStringOrNull(offset) ?? '') as P;
    case 15:
      return (reader.readStringOrNull(offset) ?? '') as P;
    case 16:
      return (reader.readStringOrNull(offset) ?? '') as P;
    case 17:
      return (reader.readBoolOrNull(offset) ?? false) as P;
    case 18:
      return (reader.readStringOrNull(offset)) as P;
    case 19:
      return (reader.readStringList(offset) ?? const []) as P;
    case 20:
      return (reader.readBoolOrNull(offset) ?? false) as P;
    case 21:
      return (reader.readObjectList<DayItinerary>(
            offset,
            DayItinerarySchema.deserialize,
            allOffsets,
            DayItinerary(),
          ) ??
          const []) as P;
    case 22:
      return (reader.readLongOrNull(offset) ?? 10) as P;
    case 23:
      return (reader.readBoolOrNull(offset) ?? false) as P;
    case 24:
      return (reader.readDoubleOrNull(offset) ?? 0) as P;
    case 25:
      return (reader.readStringOrNull(offset) ?? '') as P;
    case 26:
      return (reader.readBoolOrNull(offset) ?? false) as P;
    case 27:
      return (reader.readBoolOrNull(offset) ?? false) as P;
    case 28:
      return (reader.readStringOrNull(offset) ?? '') as P;
    case 29:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 30:
      return (reader.readStringOrNull(offset) ?? '') as P;
    case 31:
      return (reader.readStringOrNull(offset) ?? '') as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _travelGroupGetId(TravelGroup object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _travelGroupGetLinks(TravelGroup object) {
  return [];
}

void _travelGroupAttach(
    IsarCollection<dynamic> col, Id id, TravelGroup object) {
  object.id = id;
}

extension TravelGroupByIndex on IsarCollection<TravelGroup> {
  Future<TravelGroup?> getByFirestoreId(String? firestoreId) {
    return getByIndex(r'firestoreId', [firestoreId]);
  }

  TravelGroup? getByFirestoreIdSync(String? firestoreId) {
    return getByIndexSync(r'firestoreId', [firestoreId]);
  }

  Future<bool> deleteByFirestoreId(String? firestoreId) {
    return deleteByIndex(r'firestoreId', [firestoreId]);
  }

  bool deleteByFirestoreIdSync(String? firestoreId) {
    return deleteByIndexSync(r'firestoreId', [firestoreId]);
  }

  Future<List<TravelGroup?>> getAllByFirestoreId(
      List<String?> firestoreIdValues) {
    final values = firestoreIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'firestoreId', values);
  }

  List<TravelGroup?> getAllByFirestoreIdSync(List<String?> firestoreIdValues) {
    final values = firestoreIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'firestoreId', values);
  }

  Future<int> deleteAllByFirestoreId(List<String?> firestoreIdValues) {
    final values = firestoreIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'firestoreId', values);
  }

  int deleteAllByFirestoreIdSync(List<String?> firestoreIdValues) {
    final values = firestoreIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'firestoreId', values);
  }

  Future<Id> putByFirestoreId(TravelGroup object) {
    return putByIndex(r'firestoreId', object);
  }

  Id putByFirestoreIdSync(TravelGroup object, {bool saveLinks = true}) {
    return putByIndexSync(r'firestoreId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByFirestoreId(List<TravelGroup> objects) {
    return putAllByIndex(r'firestoreId', objects);
  }

  List<Id> putAllByFirestoreIdSync(List<TravelGroup> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'firestoreId', objects, saveLinks: saveLinks);
  }
}

extension TravelGroupQueryWhereSort
    on QueryBuilder<TravelGroup, TravelGroup, QWhere> {
  QueryBuilder<TravelGroup, TravelGroup, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension TravelGroupQueryWhere
    on QueryBuilder<TravelGroup, TravelGroup, QWhereClause> {
  QueryBuilder<TravelGroup, TravelGroup, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterWhereClause> idNotEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterWhereClause>
      firestoreIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'firestoreId',
        value: [null],
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterWhereClause>
      firestoreIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'firestoreId',
        lower: [null],
        includeLower: false,
        upper: [],
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterWhereClause> firestoreIdEqualTo(
      String? firestoreId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'firestoreId',
        value: [firestoreId],
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterWhereClause>
      firestoreIdNotEqualTo(String? firestoreId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'firestoreId',
              lower: [],
              upper: [firestoreId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'firestoreId',
              lower: [firestoreId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'firestoreId',
              lower: [firestoreId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'firestoreId',
              lower: [],
              upper: [firestoreId],
              includeUpper: false,
            ));
      }
    });
  }
}

extension TravelGroupQueryFilter
    on QueryBuilder<TravelGroup, TravelGroup, QFilterCondition> {
  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      accommodationEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'accommodation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      accommodationGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'accommodation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      accommodationLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'accommodation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      accommodationBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'accommodation',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      accommodationStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'accommodation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      accommodationEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'accommodation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      accommodationContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'accommodation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      accommodationMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'accommodation',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      accommodationIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'accommodation',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      accommodationIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'accommodation',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> advanceEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'advance',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      advanceGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'advance',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> advanceLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'advance',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> advanceBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'advance',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> ageLimitEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ageLimit',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      ageLimitGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'ageLimit',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      ageLimitLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'ageLimit',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> ageLimitBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'ageLimit',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      ageLimitStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'ageLimit',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      ageLimitEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'ageLimit',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      ageLimitContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'ageLimit',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> ageLimitMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'ageLimit',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      ageLimitIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ageLimit',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      ageLimitIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'ageLimit',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      alcoholAllowedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'alcoholAllowed',
        value: value,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> categoryEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'category',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      categoryGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'category',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      categoryLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'category',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> categoryBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'category',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      categoryStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'category',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      categoryEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'category',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      categoryContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'category',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> categoryMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'category',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      categoryIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'category',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      categoryIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'category',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      descriptionEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      descriptionGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      descriptionLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      descriptionBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'description',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      descriptionStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      descriptionEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      descriptionContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      descriptionMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'description',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      descriptionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'description',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      descriptionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'description',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      destinationEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'destination',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      destinationGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'destination',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      destinationLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'destination',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      destinationBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'destination',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      destinationStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'destination',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      destinationEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'destination',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      destinationContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'destination',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      destinationMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'destination',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      destinationIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'destination',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      destinationIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'destination',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      difficultyEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'difficulty',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      difficultyGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'difficulty',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      difficultyLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'difficulty',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      difficultyBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'difficulty',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      difficultyStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'difficulty',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      difficultyEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'difficulty',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      difficultyContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'difficulty',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      difficultyMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'difficulty',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      difficultyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'difficulty',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      difficultyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'difficulty',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      emergencyContactIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'emergencyContact',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      emergencyContactIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'emergencyContact',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      endDateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'endDate',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      endDateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'endDate',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> endDateEqualTo(
      DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'endDate',
        value: value,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      endDateGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'endDate',
        value: value,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> endDateLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'endDate',
        value: value,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> endDateBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'endDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      endDestinationEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'endDestination',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      endDestinationGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'endDestination',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      endDestinationLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'endDestination',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      endDestinationBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'endDestination',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      endDestinationStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'endDestination',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      endDestinationEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'endDestination',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      endDestinationContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'endDestination',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      endDestinationMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'endDestination',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      endDestinationIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'endDestination',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      endDestinationIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'endDestination',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      exclusionsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'exclusions',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      exclusionsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'exclusions',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      exclusionsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'exclusions',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      exclusionsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'exclusions',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      exclusionsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'exclusions',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      exclusionsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'exclusions',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      exclusionsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'exclusions',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      exclusionsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'exclusions',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      exclusionsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'exclusions',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      exclusionsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'exclusions',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      exclusionsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exclusions',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      exclusionsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exclusions',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      exclusionsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exclusions',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      exclusionsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exclusions',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      exclusionsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exclusions',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      exclusionsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'exclusions',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      firestoreIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'firestoreId',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      firestoreIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'firestoreId',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      firestoreIdEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'firestoreId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      firestoreIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'firestoreId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      firestoreIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'firestoreId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      firestoreIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'firestoreId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      firestoreIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'firestoreId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      firestoreIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'firestoreId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      firestoreIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'firestoreId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      firestoreIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'firestoreId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      firestoreIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'firestoreId',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      firestoreIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'firestoreId',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      firstAidAvailableEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'firstAidAvailable',
        value: value,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      fitnessLevelEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fitnessLevel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      fitnessLevelGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fitnessLevel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      fitnessLevelLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fitnessLevel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      fitnessLevelBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fitnessLevel',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      fitnessLevelStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'fitnessLevel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      fitnessLevelEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'fitnessLevel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      fitnessLevelContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'fitnessLevel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      fitnessLevelMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'fitnessLevel',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      fitnessLevelIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fitnessLevel',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      fitnessLevelIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'fitnessLevel',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      groupNameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'groupName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      groupNameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'groupName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      groupNameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'groupName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      groupNameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'groupName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      groupNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'groupName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      groupNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'groupName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      groupNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'groupName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      groupNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'groupName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      groupNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'groupName',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      groupNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'groupName',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      groupTypeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'groupType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      groupTypeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'groupType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      groupTypeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'groupType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      groupTypeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'groupType',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      groupTypeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'groupType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      groupTypeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'groupType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      groupTypeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'groupType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      groupTypeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'groupType',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      groupTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'groupType',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      groupTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'groupType',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      guideProvidedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'guideProvided',
        value: value,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      imageUrlIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'imageUrl',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      imageUrlIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'imageUrl',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> imageUrlEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'imageUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      imageUrlGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'imageUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      imageUrlLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'imageUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> imageUrlBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'imageUrl',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      imageUrlStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'imageUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      imageUrlEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'imageUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      imageUrlContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'imageUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> imageUrlMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'imageUrl',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      imageUrlIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'imageUrl',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      imageUrlIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'imageUrl',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      inclusionsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'inclusions',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      inclusionsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'inclusions',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      inclusionsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'inclusions',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      inclusionsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'inclusions',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      inclusionsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'inclusions',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      inclusionsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'inclusions',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      inclusionsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'inclusions',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      inclusionsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'inclusions',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      inclusionsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'inclusions',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      inclusionsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'inclusions',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      inclusionsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'inclusions',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      inclusionsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'inclusions',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      inclusionsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'inclusions',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      inclusionsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'inclusions',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      inclusionsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'inclusions',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      inclusionsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'inclusions',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      insuranceIncludedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'insuranceIncluded',
        value: value,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      itineraryLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'itinerary',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      itineraryIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'itinerary',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      itineraryIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'itinerary',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      itineraryLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'itinerary',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      itineraryLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'itinerary',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      itineraryLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'itinerary',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      maxMembersEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'maxMembers',
        value: value,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      maxMembersGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'maxMembers',
        value: value,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      maxMembersLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'maxMembers',
        value: value,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      maxMembersBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'maxMembers',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      petsAllowedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'petsAllowed',
        value: value,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> priceEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'price',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      priceGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'price',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> priceLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'price',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> priceBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'price',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> routeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'route',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      routeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'route',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> routeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'route',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> routeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'route',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> routeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'route',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> routeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'route',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> routeContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'route',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> routeMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'route',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> routeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'route',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      routeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'route',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      smokingAllowedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'smokingAllowed',
        value: value,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      soloAllowedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'soloAllowed',
        value: value,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      startCityEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'startCity',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      startCityGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'startCity',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      startCityLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'startCity',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      startCityBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'startCity',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      startCityStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'startCity',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      startCityEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'startCity',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      startCityContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'startCity',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      startCityMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'startCity',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      startCityIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'startCity',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      startCityIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'startCity',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      startDateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'startDate',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      startDateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'startDate',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      startDateEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'startDate',
        value: value,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      startDateGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'startDate',
        value: value,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      startDateLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'startDate',
        value: value,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      startDateBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'startDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      transportEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'transport',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      transportGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'transport',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      transportLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'transport',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      transportBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'transport',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      transportStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'transport',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      transportEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'transport',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      transportContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'transport',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      transportMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'transport',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      transportIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'transport',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      transportIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'transport',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> tripTypeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tripType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      tripTypeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'tripType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      tripTypeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'tripType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> tripTypeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'tripType',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      tripTypeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'tripType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      tripTypeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'tripType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      tripTypeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'tripType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition> tripTypeMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'tripType',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      tripTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tripType',
        value: '',
      ));
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      tripTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'tripType',
        value: '',
      ));
    });
  }
}

extension TravelGroupQueryObject
    on QueryBuilder<TravelGroup, TravelGroup, QFilterCondition> {
  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      emergencyContact(FilterQuery<EmergencyContact> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'emergencyContact');
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterFilterCondition>
      itineraryElement(FilterQuery<DayItinerary> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'itinerary');
    });
  }
}

extension TravelGroupQueryLinks
    on QueryBuilder<TravelGroup, TravelGroup, QFilterCondition> {}

extension TravelGroupQuerySortBy
    on QueryBuilder<TravelGroup, TravelGroup, QSortBy> {
  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByAccommodation() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'accommodation', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy>
      sortByAccommodationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'accommodation', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByAdvance() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'advance', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByAdvanceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'advance', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByAgeLimit() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageLimit', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByAgeLimitDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageLimit', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByAlcoholAllowed() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alcoholAllowed', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy>
      sortByAlcoholAllowedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alcoholAllowed', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByCategoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByDescription() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByDescriptionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByDestination() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destination', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByDestinationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destination', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByDifficulty() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'difficulty', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByDifficultyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'difficulty', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByEndDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endDate', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByEndDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endDate', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByEndDestination() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endDestination', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy>
      sortByEndDestinationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endDestination', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByFirestoreId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'firestoreId', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByFirestoreIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'firestoreId', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy>
      sortByFirstAidAvailable() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'firstAidAvailable', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy>
      sortByFirstAidAvailableDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'firstAidAvailable', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByFitnessLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fitnessLevel', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy>
      sortByFitnessLevelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fitnessLevel', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByGroupName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'groupName', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByGroupNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'groupName', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByGroupType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'groupType', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByGroupTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'groupType', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByGuideProvided() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'guideProvided', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy>
      sortByGuideProvidedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'guideProvided', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByImageUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'imageUrl', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByImageUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'imageUrl', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy>
      sortByInsuranceIncluded() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'insuranceIncluded', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy>
      sortByInsuranceIncludedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'insuranceIncluded', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByMaxMembers() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxMembers', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByMaxMembersDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxMembers', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByPetsAllowed() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'petsAllowed', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByPetsAllowedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'petsAllowed', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'price', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'price', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByRoute() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'route', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByRouteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'route', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortBySmokingAllowed() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'smokingAllowed', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy>
      sortBySmokingAllowedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'smokingAllowed', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortBySoloAllowed() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'soloAllowed', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortBySoloAllowedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'soloAllowed', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByStartCity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startCity', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByStartCityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startCity', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByStartDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startDate', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByStartDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startDate', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByTransport() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'transport', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByTransportDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'transport', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByTripType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tripType', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> sortByTripTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tripType', Sort.desc);
    });
  }
}

extension TravelGroupQuerySortThenBy
    on QueryBuilder<TravelGroup, TravelGroup, QSortThenBy> {
  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByAccommodation() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'accommodation', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy>
      thenByAccommodationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'accommodation', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByAdvance() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'advance', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByAdvanceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'advance', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByAgeLimit() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageLimit', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByAgeLimitDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageLimit', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByAlcoholAllowed() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alcoholAllowed', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy>
      thenByAlcoholAllowedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alcoholAllowed', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByCategoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'category', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByDescription() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByDescriptionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByDestination() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destination', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByDestinationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'destination', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByDifficulty() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'difficulty', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByDifficultyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'difficulty', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByEndDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endDate', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByEndDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endDate', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByEndDestination() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endDestination', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy>
      thenByEndDestinationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endDestination', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByFirestoreId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'firestoreId', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByFirestoreIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'firestoreId', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy>
      thenByFirstAidAvailable() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'firstAidAvailable', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy>
      thenByFirstAidAvailableDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'firstAidAvailable', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByFitnessLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fitnessLevel', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy>
      thenByFitnessLevelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fitnessLevel', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByGroupName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'groupName', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByGroupNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'groupName', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByGroupType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'groupType', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByGroupTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'groupType', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByGuideProvided() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'guideProvided', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy>
      thenByGuideProvidedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'guideProvided', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByImageUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'imageUrl', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByImageUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'imageUrl', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy>
      thenByInsuranceIncluded() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'insuranceIncluded', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy>
      thenByInsuranceIncludedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'insuranceIncluded', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByMaxMembers() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxMembers', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByMaxMembersDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxMembers', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByPetsAllowed() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'petsAllowed', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByPetsAllowedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'petsAllowed', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'price', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByPriceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'price', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByRoute() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'route', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByRouteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'route', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenBySmokingAllowed() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'smokingAllowed', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy>
      thenBySmokingAllowedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'smokingAllowed', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenBySoloAllowed() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'soloAllowed', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenBySoloAllowedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'soloAllowed', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByStartCity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startCity', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByStartCityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startCity', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByStartDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startDate', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByStartDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startDate', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByTransport() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'transport', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByTransportDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'transport', Sort.desc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByTripType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tripType', Sort.asc);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QAfterSortBy> thenByTripTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tripType', Sort.desc);
    });
  }
}

extension TravelGroupQueryWhereDistinct
    on QueryBuilder<TravelGroup, TravelGroup, QDistinct> {
  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByAccommodation(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'accommodation',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByAdvance() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'advance');
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByAgeLimit(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ageLimit', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByAlcoholAllowed() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'alcoholAllowed');
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByCategory(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'category', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByDescription(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'description', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByDestination(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'destination', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByDifficulty(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'difficulty', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByEndDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'endDate');
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByEndDestination(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'endDestination',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByExclusions() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'exclusions');
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByFirestoreId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'firestoreId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct>
      distinctByFirstAidAvailable() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'firstAidAvailable');
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByFitnessLevel(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fitnessLevel', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByGroupName(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'groupName', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByGroupType(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'groupType', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByGuideProvided() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'guideProvided');
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByImageUrl(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'imageUrl', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByInclusions() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'inclusions');
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct>
      distinctByInsuranceIncluded() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'insuranceIncluded');
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByMaxMembers() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'maxMembers');
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByPetsAllowed() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'petsAllowed');
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByPrice() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'price');
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByRoute(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'route', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctBySmokingAllowed() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'smokingAllowed');
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctBySoloAllowed() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'soloAllowed');
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByStartCity(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'startCity', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByStartDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'startDate');
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByTransport(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'transport', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<TravelGroup, TravelGroup, QDistinct> distinctByTripType(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tripType', caseSensitive: caseSensitive);
    });
  }
}

extension TravelGroupQueryProperty
    on QueryBuilder<TravelGroup, TravelGroup, QQueryProperty> {
  QueryBuilder<TravelGroup, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<TravelGroup, String, QQueryOperations> accommodationProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'accommodation');
    });
  }

  QueryBuilder<TravelGroup, double, QQueryOperations> advanceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'advance');
    });
  }

  QueryBuilder<TravelGroup, String, QQueryOperations> ageLimitProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ageLimit');
    });
  }

  QueryBuilder<TravelGroup, bool, QQueryOperations> alcoholAllowedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'alcoholAllowed');
    });
  }

  QueryBuilder<TravelGroup, String, QQueryOperations> categoryProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'category');
    });
  }

  QueryBuilder<TravelGroup, String, QQueryOperations> descriptionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'description');
    });
  }

  QueryBuilder<TravelGroup, String, QQueryOperations> destinationProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'destination');
    });
  }

  QueryBuilder<TravelGroup, String, QQueryOperations> difficultyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'difficulty');
    });
  }

  QueryBuilder<TravelGroup, EmergencyContact?, QQueryOperations>
      emergencyContactProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'emergencyContact');
    });
  }

  QueryBuilder<TravelGroup, DateTime?, QQueryOperations> endDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'endDate');
    });
  }

  QueryBuilder<TravelGroup, String, QQueryOperations> endDestinationProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'endDestination');
    });
  }

  QueryBuilder<TravelGroup, List<String>, QQueryOperations>
      exclusionsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'exclusions');
    });
  }

  QueryBuilder<TravelGroup, String?, QQueryOperations> firestoreIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'firestoreId');
    });
  }

  QueryBuilder<TravelGroup, bool, QQueryOperations>
      firstAidAvailableProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'firstAidAvailable');
    });
  }

  QueryBuilder<TravelGroup, String, QQueryOperations> fitnessLevelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fitnessLevel');
    });
  }

  QueryBuilder<TravelGroup, String, QQueryOperations> groupNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'groupName');
    });
  }

  QueryBuilder<TravelGroup, String, QQueryOperations> groupTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'groupType');
    });
  }

  QueryBuilder<TravelGroup, bool, QQueryOperations> guideProvidedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'guideProvided');
    });
  }

  QueryBuilder<TravelGroup, String?, QQueryOperations> imageUrlProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'imageUrl');
    });
  }

  QueryBuilder<TravelGroup, List<String>, QQueryOperations>
      inclusionsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'inclusions');
    });
  }

  QueryBuilder<TravelGroup, bool, QQueryOperations>
      insuranceIncludedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'insuranceIncluded');
    });
  }

  QueryBuilder<TravelGroup, List<DayItinerary>, QQueryOperations>
      itineraryProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'itinerary');
    });
  }

  QueryBuilder<TravelGroup, int, QQueryOperations> maxMembersProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'maxMembers');
    });
  }

  QueryBuilder<TravelGroup, bool, QQueryOperations> petsAllowedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'petsAllowed');
    });
  }

  QueryBuilder<TravelGroup, double, QQueryOperations> priceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'price');
    });
  }

  QueryBuilder<TravelGroup, String, QQueryOperations> routeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'route');
    });
  }

  QueryBuilder<TravelGroup, bool, QQueryOperations> smokingAllowedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'smokingAllowed');
    });
  }

  QueryBuilder<TravelGroup, bool, QQueryOperations> soloAllowedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'soloAllowed');
    });
  }

  QueryBuilder<TravelGroup, String, QQueryOperations> startCityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'startCity');
    });
  }

  QueryBuilder<TravelGroup, DateTime?, QQueryOperations> startDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'startDate');
    });
  }

  QueryBuilder<TravelGroup, String, QQueryOperations> transportProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'transport');
    });
  }

  QueryBuilder<TravelGroup, String, QQueryOperations> tripTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tripType');
    });
  }
}

// **************************************************************************
// IsarEmbeddedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const DayItinerarySchema = Schema(
  name: r'DayItinerary',
  id: -8328665517720317813,
  properties: {
    r'description': PropertySchema(
      id: 0,
      name: r'description',
      type: IsarType.string,
    ),
    r'title': PropertySchema(
      id: 1,
      name: r'title',
      type: IsarType.string,
    )
  },
  estimateSize: _dayItineraryEstimateSize,
  serialize: _dayItinerarySerialize,
  deserialize: _dayItineraryDeserialize,
  deserializeProp: _dayItineraryDeserializeProp,
);

int _dayItineraryEstimateSize(
  DayItinerary object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.description.length * 3;
  bytesCount += 3 + object.title.length * 3;
  return bytesCount;
}

void _dayItinerarySerialize(
  DayItinerary object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.description);
  writer.writeString(offsets[1], object.title);
}

DayItinerary _dayItineraryDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = DayItinerary(
    description: reader.readStringOrNull(offsets[0]) ?? '',
    title: reader.readStringOrNull(offsets[1]) ?? '',
  );
  return object;
}

P _dayItineraryDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset) ?? '') as P;
    case 1:
      return (reader.readStringOrNull(offset) ?? '') as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension DayItineraryQueryFilter
    on QueryBuilder<DayItinerary, DayItinerary, QFilterCondition> {
  QueryBuilder<DayItinerary, DayItinerary, QAfterFilterCondition>
      descriptionEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DayItinerary, DayItinerary, QAfterFilterCondition>
      descriptionGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DayItinerary, DayItinerary, QAfterFilterCondition>
      descriptionLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DayItinerary, DayItinerary, QAfterFilterCondition>
      descriptionBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'description',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DayItinerary, DayItinerary, QAfterFilterCondition>
      descriptionStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DayItinerary, DayItinerary, QAfterFilterCondition>
      descriptionEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DayItinerary, DayItinerary, QAfterFilterCondition>
      descriptionContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DayItinerary, DayItinerary, QAfterFilterCondition>
      descriptionMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'description',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DayItinerary, DayItinerary, QAfterFilterCondition>
      descriptionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'description',
        value: '',
      ));
    });
  }

  QueryBuilder<DayItinerary, DayItinerary, QAfterFilterCondition>
      descriptionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'description',
        value: '',
      ));
    });
  }

  QueryBuilder<DayItinerary, DayItinerary, QAfterFilterCondition> titleEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DayItinerary, DayItinerary, QAfterFilterCondition>
      titleGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DayItinerary, DayItinerary, QAfterFilterCondition> titleLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DayItinerary, DayItinerary, QAfterFilterCondition> titleBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'title',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DayItinerary, DayItinerary, QAfterFilterCondition>
      titleStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DayItinerary, DayItinerary, QAfterFilterCondition> titleEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DayItinerary, DayItinerary, QAfterFilterCondition> titleContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DayItinerary, DayItinerary, QAfterFilterCondition> titleMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'title',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DayItinerary, DayItinerary, QAfterFilterCondition>
      titleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'title',
        value: '',
      ));
    });
  }

  QueryBuilder<DayItinerary, DayItinerary, QAfterFilterCondition>
      titleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'title',
        value: '',
      ));
    });
  }
}

extension DayItineraryQueryObject
    on QueryBuilder<DayItinerary, DayItinerary, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const EmergencyContactSchema = Schema(
  name: r'EmergencyContact',
  id: -9172015596740689216,
  properties: {
    r'name': PropertySchema(
      id: 0,
      name: r'name',
      type: IsarType.string,
    ),
    r'phone': PropertySchema(
      id: 1,
      name: r'phone',
      type: IsarType.string,
    )
  },
  estimateSize: _emergencyContactEstimateSize,
  serialize: _emergencyContactSerialize,
  deserialize: _emergencyContactDeserialize,
  deserializeProp: _emergencyContactDeserializeProp,
);

int _emergencyContactEstimateSize(
  EmergencyContact object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.name.length * 3;
  bytesCount += 3 + object.phone.length * 3;
  return bytesCount;
}

void _emergencyContactSerialize(
  EmergencyContact object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.name);
  writer.writeString(offsets[1], object.phone);
}

EmergencyContact _emergencyContactDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = EmergencyContact(
    name: reader.readStringOrNull(offsets[0]) ?? '',
    phone: reader.readStringOrNull(offsets[1]) ?? '',
  );
  return object;
}

P _emergencyContactDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset) ?? '') as P;
    case 1:
      return (reader.readStringOrNull(offset) ?? '') as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension EmergencyContactQueryFilter
    on QueryBuilder<EmergencyContact, EmergencyContact, QFilterCondition> {
  QueryBuilder<EmergencyContact, EmergencyContact, QAfterFilterCondition>
      nameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EmergencyContact, EmergencyContact, QAfterFilterCondition>
      nameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EmergencyContact, EmergencyContact, QAfterFilterCondition>
      nameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EmergencyContact, EmergencyContact, QAfterFilterCondition>
      nameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'name',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EmergencyContact, EmergencyContact, QAfterFilterCondition>
      nameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EmergencyContact, EmergencyContact, QAfterFilterCondition>
      nameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EmergencyContact, EmergencyContact, QAfterFilterCondition>
      nameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EmergencyContact, EmergencyContact, QAfterFilterCondition>
      nameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'name',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EmergencyContact, EmergencyContact, QAfterFilterCondition>
      nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'name',
        value: '',
      ));
    });
  }

  QueryBuilder<EmergencyContact, EmergencyContact, QAfterFilterCondition>
      nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'name',
        value: '',
      ));
    });
  }

  QueryBuilder<EmergencyContact, EmergencyContact, QAfterFilterCondition>
      phoneEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'phone',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EmergencyContact, EmergencyContact, QAfterFilterCondition>
      phoneGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'phone',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EmergencyContact, EmergencyContact, QAfterFilterCondition>
      phoneLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'phone',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EmergencyContact, EmergencyContact, QAfterFilterCondition>
      phoneBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'phone',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EmergencyContact, EmergencyContact, QAfterFilterCondition>
      phoneStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'phone',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EmergencyContact, EmergencyContact, QAfterFilterCondition>
      phoneEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'phone',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EmergencyContact, EmergencyContact, QAfterFilterCondition>
      phoneContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'phone',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EmergencyContact, EmergencyContact, QAfterFilterCondition>
      phoneMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'phone',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EmergencyContact, EmergencyContact, QAfterFilterCondition>
      phoneIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'phone',
        value: '',
      ));
    });
  }

  QueryBuilder<EmergencyContact, EmergencyContact, QAfterFilterCondition>
      phoneIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'phone',
        value: '',
      ));
    });
  }
}

extension EmergencyContactQueryObject
    on QueryBuilder<EmergencyContact, EmergencyContact, QFilterCondition> {}
