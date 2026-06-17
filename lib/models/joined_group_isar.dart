import 'package:isar/isar.dart';
part 'joined_group_isar.g.dart';

@collection
class JoinedGroup {
  Id id = Isar.autoIncrement;

  late int groupId;
  late String groupFirestoreId;

  late String name;
  late String age;
  late String phone;
  late String emergencyContact;
  late String roomType;
  late String diet;
  late String fitness;
}