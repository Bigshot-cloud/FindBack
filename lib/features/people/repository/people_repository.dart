import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/person_model.dart';
import '../models/tip_model.dart';
import '../models/emergency_contact_model.dart';

abstract class PeopleRepository {
  /// Fetches a paginated list of people.
  /// [lastDocument] - The last document from the previous page for cursor-based pagination.
  /// [limit] - Number of items to fetch per page.
  Future<(List<PersonModel>, DocumentSnapshot?)> getPeoplePaginated({
    DocumentSnapshot? lastDocument,
    int limit = 10,
  });

  Future<List<PersonModel>> getPeople();
  Future<PersonModel?> getPersonById(String id);
  Future<void> reportPerson(PersonModel person);
  Future<void> submitTip(TipModel tip);
  Future<List<EmergencyContactModel>> getEmergencyContacts(String userId);
  Future<void> addEmergencyContact(EmergencyContactModel contact);
  Future<void> deleteEmergencyContact(String id);
  Future<List<PersonModel>> getMyReports(String userId);
  Future<List<PersonModel>> searchPeople(String query);
}
