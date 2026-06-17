
part of 'joined_group_isar.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetJoinedGroupCollection on Isar {
  IsarCollection<JoinedGroup> get joinedGroups => this.collection();
}

const JoinedGroupSchema = CollectionSchema(
  name: r'JoinedGroup',
  id: 8932473221879113195,
  properties: {
    r'age': PropertySchema(
      id: 0,
      name: r'age',
      type: IsarType.string,
    ),
    r'diet': PropertySchema(
      id: 1,
      name: r'diet',
      type: IsarType.string,
    ),
    r'emergencyContact': PropertySchema(
      id: 2,
      name: r'emergencyContact',
      type: IsarType.string,
    ),
    r'fitness': PropertySchema(
      id: 3,
      name: r'fitness',
      type: IsarType.string,
    ),
    r'groupFirestoreId': PropertySchema(
      id: 4,
      name: r'groupFirestoreId',
      type: IsarType.string,
    ),
    r'groupId': PropertySchema(
      id: 5,
      name: r'groupId',
      type: IsarType.long,
    ),
    r'name': PropertySchema(
      id: 6,
      name: r'name',
      type: IsarType.string,
    ),
    r'phone': PropertySchema(
      id: 7,
      name: r'phone',
      type: IsarType.string,
    ),
    r'roomType': PropertySchema(
      id: 8,
      name: r'roomType',
      type: IsarType.string,
    )
  },
  estimateSize: _joinedGroupEstimateSize,
  serialize: _joinedGroupSerialize,
  deserialize: _joinedGroupDeserialize,
  deserializeProp: _joinedGroupDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _joinedGroupGetId,
  getLinks: _joinedGroupGetLinks,
  attach: _joinedGroupAttach,
  version: '3.1.0+1',
);

int _joinedGroupEstimateSize(
  JoinedGroup object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.age.length * 3;
  bytesCount += 3 + object.diet.length * 3;
  bytesCount += 3 + object.emergencyContact.length * 3;
  bytesCount += 3 + object.fitness.length * 3;
  bytesCount += 3 + object.groupFirestoreId.length * 3;
  bytesCount += 3 + object.name.length * 3;
  bytesCount += 3 + object.phone.length * 3;
  bytesCount += 3 + object.roomType.length * 3;
  return bytesCount;
}

void _joinedGroupSerialize(
  JoinedGroup object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.age);
  writer.writeString(offsets[1], object.diet);
  writer.writeString(offsets[2], object.emergencyContact);
  writer.writeString(offsets[3], object.fitness);
  writer.writeString(offsets[4], object.groupFirestoreId);
  writer.writeLong(offsets[5], object.groupId);
  writer.writeString(offsets[6], object.name);
  writer.writeString(offsets[7], object.phone);
  writer.writeString(offsets[8], object.roomType);
}

JoinedGroup _joinedGroupDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = JoinedGroup();
  object.age = reader.readString(offsets[0]);
  object.diet = reader.readString(offsets[1]);
  object.emergencyContact = reader.readString(offsets[2]);
  object.fitness = reader.readString(offsets[3]);
  object.groupFirestoreId = reader.readString(offsets[4]);
  object.groupId = reader.readLong(offsets[5]);
  object.id = id;
  object.name = reader.readString(offsets[6]);
  object.phone = reader.readString(offsets[7]);
  object.roomType = reader.readString(offsets[8]);
  return object;
}

P _joinedGroupDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readLong(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _joinedGroupGetId(JoinedGroup object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _joinedGroupGetLinks(JoinedGroup object) {
  return [];
}

void _joinedGroupAttach(
    IsarCollection<dynamic> col, Id id, JoinedGroup object) {
  object.id = id;
}

extension JoinedGroupQueryWhereSort
    on QueryBuilder<JoinedGroup, JoinedGroup, QWhere> {
  QueryBuilder<JoinedGroup, JoinedGroup, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension JoinedGroupQueryWhere
    on QueryBuilder<JoinedGroup, JoinedGroup, QWhereClause> {
  QueryBuilder<JoinedGroup, JoinedGroup, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterWhereClause> idBetween(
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
}

extension JoinedGroupQueryFilter
    on QueryBuilder<JoinedGroup, JoinedGroup, QFilterCondition> {
  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> ageEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'age',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> ageGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'age',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> ageLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'age',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> ageBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'age',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> ageStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'age',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> ageEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'age',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> ageContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'age',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> ageMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'age',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> ageIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'age',
        value: '',
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      ageIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'age',
        value: '',
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> dietEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'diet',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> dietGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'diet',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> dietLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'diet',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> dietBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'diet',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> dietStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'diet',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> dietEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'diet',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> dietContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'diet',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> dietMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'diet',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> dietIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'diet',
        value: '',
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      dietIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'diet',
        value: '',
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      emergencyContactEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'emergencyContact',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      emergencyContactGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'emergencyContact',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      emergencyContactLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'emergencyContact',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      emergencyContactBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'emergencyContact',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      emergencyContactStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'emergencyContact',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      emergencyContactEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'emergencyContact',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      emergencyContactContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'emergencyContact',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      emergencyContactMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'emergencyContact',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      emergencyContactIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'emergencyContact',
        value: '',
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      emergencyContactIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'emergencyContact',
        value: '',
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> fitnessEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fitness',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      fitnessGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fitness',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> fitnessLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fitness',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> fitnessBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fitness',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      fitnessStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'fitness',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> fitnessEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'fitness',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> fitnessContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'fitness',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> fitnessMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'fitness',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      fitnessIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fitness',
        value: '',
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      fitnessIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'fitness',
        value: '',
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      groupFirestoreIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'groupFirestoreId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      groupFirestoreIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'groupFirestoreId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      groupFirestoreIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'groupFirestoreId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      groupFirestoreIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'groupFirestoreId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      groupFirestoreIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'groupFirestoreId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      groupFirestoreIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'groupFirestoreId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      groupFirestoreIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'groupFirestoreId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      groupFirestoreIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'groupFirestoreId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      groupFirestoreIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'groupFirestoreId',
        value: '',
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      groupFirestoreIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'groupFirestoreId',
        value: '',
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> groupIdEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'groupId',
        value: value,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      groupIdGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'groupId',
        value: value,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> groupIdLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'groupId',
        value: value,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> groupIdBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'groupId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> idBetween(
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

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> nameEqualTo(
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

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> nameGreaterThan(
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

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> nameLessThan(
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

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> nameBetween(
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

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> nameStartsWith(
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

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> nameEndsWith(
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

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> nameContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> nameMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'name',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'name',
        value: '',
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'name',
        value: '',
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> phoneEqualTo(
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

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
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

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> phoneLessThan(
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

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> phoneBetween(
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

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> phoneStartsWith(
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

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> phoneEndsWith(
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

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> phoneContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'phone',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> phoneMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'phone',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> phoneIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'phone',
        value: '',
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      phoneIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'phone',
        value: '',
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> roomTypeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'roomType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      roomTypeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'roomType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      roomTypeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'roomType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> roomTypeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'roomType',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      roomTypeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'roomType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      roomTypeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'roomType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      roomTypeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'roomType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition> roomTypeMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'roomType',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      roomTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'roomType',
        value: '',
      ));
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterFilterCondition>
      roomTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'roomType',
        value: '',
      ));
    });
  }
}

extension JoinedGroupQueryObject
    on QueryBuilder<JoinedGroup, JoinedGroup, QFilterCondition> {}

extension JoinedGroupQueryLinks
    on QueryBuilder<JoinedGroup, JoinedGroup, QFilterCondition> {}

extension JoinedGroupQuerySortBy
    on QueryBuilder<JoinedGroup, JoinedGroup, QSortBy> {
  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> sortByAge() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'age', Sort.asc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> sortByAgeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'age', Sort.desc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> sortByDiet() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'diet', Sort.asc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> sortByDietDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'diet', Sort.desc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy>
      sortByEmergencyContact() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'emergencyContact', Sort.asc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy>
      sortByEmergencyContactDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'emergencyContact', Sort.desc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> sortByFitness() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fitness', Sort.asc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> sortByFitnessDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fitness', Sort.desc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy>
      sortByGroupFirestoreId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'groupFirestoreId', Sort.asc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy>
      sortByGroupFirestoreIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'groupFirestoreId', Sort.desc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> sortByGroupId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'groupId', Sort.asc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> sortByGroupIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'groupId', Sort.desc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> sortByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> sortByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> sortByPhone() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'phone', Sort.asc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> sortByPhoneDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'phone', Sort.desc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> sortByRoomType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'roomType', Sort.asc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> sortByRoomTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'roomType', Sort.desc);
    });
  }
}

extension JoinedGroupQuerySortThenBy
    on QueryBuilder<JoinedGroup, JoinedGroup, QSortThenBy> {
  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> thenByAge() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'age', Sort.asc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> thenByAgeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'age', Sort.desc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> thenByDiet() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'diet', Sort.asc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> thenByDietDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'diet', Sort.desc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy>
      thenByEmergencyContact() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'emergencyContact', Sort.asc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy>
      thenByEmergencyContactDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'emergencyContact', Sort.desc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> thenByFitness() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fitness', Sort.asc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> thenByFitnessDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fitness', Sort.desc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy>
      thenByGroupFirestoreId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'groupFirestoreId', Sort.asc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy>
      thenByGroupFirestoreIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'groupFirestoreId', Sort.desc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> thenByGroupId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'groupId', Sort.asc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> thenByGroupIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'groupId', Sort.desc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> thenByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> thenByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> thenByPhone() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'phone', Sort.asc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> thenByPhoneDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'phone', Sort.desc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> thenByRoomType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'roomType', Sort.asc);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QAfterSortBy> thenByRoomTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'roomType', Sort.desc);
    });
  }
}

extension JoinedGroupQueryWhereDistinct
    on QueryBuilder<JoinedGroup, JoinedGroup, QDistinct> {
  QueryBuilder<JoinedGroup, JoinedGroup, QDistinct> distinctByAge(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'age', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QDistinct> distinctByDiet(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'diet', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QDistinct> distinctByEmergencyContact(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'emergencyContact',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QDistinct> distinctByFitness(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fitness', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QDistinct> distinctByGroupFirestoreId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'groupFirestoreId',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QDistinct> distinctByGroupId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'groupId');
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QDistinct> distinctByName(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'name', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QDistinct> distinctByPhone(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'phone', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JoinedGroup, JoinedGroup, QDistinct> distinctByRoomType(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'roomType', caseSensitive: caseSensitive);
    });
  }
}

extension JoinedGroupQueryProperty
    on QueryBuilder<JoinedGroup, JoinedGroup, QQueryProperty> {
  QueryBuilder<JoinedGroup, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<JoinedGroup, String, QQueryOperations> ageProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'age');
    });
  }

  QueryBuilder<JoinedGroup, String, QQueryOperations> dietProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'diet');
    });
  }

  QueryBuilder<JoinedGroup, String, QQueryOperations>
      emergencyContactProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'emergencyContact');
    });
  }

  QueryBuilder<JoinedGroup, String, QQueryOperations> fitnessProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fitness');
    });
  }

  QueryBuilder<JoinedGroup, String, QQueryOperations>
      groupFirestoreIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'groupFirestoreId');
    });
  }

  QueryBuilder<JoinedGroup, int, QQueryOperations> groupIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'groupId');
    });
  }

  QueryBuilder<JoinedGroup, String, QQueryOperations> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'name');
    });
  }

  QueryBuilder<JoinedGroup, String, QQueryOperations> phoneProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'phone');
    });
  }

  QueryBuilder<JoinedGroup, String, QQueryOperations> roomTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'roomType');
    });
  }
}
