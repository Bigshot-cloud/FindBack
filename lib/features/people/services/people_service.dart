import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/person_model.dart';
import '../models/tip_model.dart';
import '../models/emergency_contact_model.dart';
import '../repository/people_repository.dart';

class PeopleService implements PeopleRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<(List<PersonModel>, DocumentSnapshot?)> getPeoplePaginated({
    DocumentSnapshot? lastDocument,
    int limit = 10,
  }) async {
    Query query = _firestore
        .collection('people')
        .orderBy('reportedAt', descending: true)
        .limit(limit);

    if (lastDocument != null) {
      query = query.startAfterDocument(lastDocument);
    }

    final snapshot = await query.get();
    final people = snapshot.docs.map((doc) => PersonModel.fromMap(doc.data() as Map<String, dynamic>)).toList();
    final lastDoc = snapshot.docs.isNotEmpty ? snapshot.docs.last : null;

    return (people, lastDoc);
  }

  @override
  Future<List<PersonModel>> getPeople() async {
    final snapshot = await _firestore.collection('people').orderBy('reportedAt', descending: true).get();
    return snapshot.docs.map((doc) => PersonModel.fromMap(doc.data())).toList();
  }

  @override
  Future<PersonModel?> getPersonById(String id) async {
    final doc = await _firestore.collection('people').doc(id).get();
    if (doc.exists) {
      return PersonModel.fromMap(doc.data()!);
    }
    return null;
  }

  @override
  Future<void> reportPerson(PersonModel person) async {
    await _firestore.collection('people').doc(person.id).set(person.toMap());
  }

  @override
  Future<void> submitTip(TipModel tip) async {
    await _firestore.collection('tips').doc(tip.id).set(tip.toMap());
  }

  @override
  Future<List<EmergencyContactModel>> getEmergencyContacts(String userId) async {
    final snapshot = await _firestore
        .collection('emergency_contacts')
        .where('userId', isEqualTo: userId)
        .get();
    return snapshot.docs.map((doc) => EmergencyContactModel.fromMap(doc.data())).toList();
  }

  @override
  Future<void> addEmergencyContact(EmergencyContactModel contact) async {
    await _firestore.collection('emergency_contacts').doc(contact.id).set(contact.toMap());
  }

  @override
  Future<void> deleteEmergencyContact(String id) async {
    await _firestore.collection('emergency_contacts').doc(id).delete();
  }

  @override
  Future<List<PersonModel>> getMyReports(String userId) async {
    final snapshot = await _firestore
        .collection('people')
        .where('reportedBy', isEqualTo: userId)
        .get();
    return snapshot.docs.map((doc) => PersonModel.fromMap(doc.data())).toList();
  }

  @override
  Future<List<PersonModel>> searchPeople(String query) async {
    final snapshot = await _firestore
        .collection('people')
        .where('name', isGreaterThanOrEqualTo: query)
        .where('name', isLessThanOrEqualTo: '$query\uf8ff')
        .get();
    return snapshot.docs.map((doc) => PersonModel.fromMap(doc.data())).toList();
  }
}
