class EmergencyContactModel {
  final String id;
  final String name;
  final String relation;
  final String phoneNumber;
  final String userId;

  EmergencyContactModel({
    required this.id,
    required this.name,
    required this.relation,
    required this.phoneNumber,
    required this.userId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'relation': relation,
      'phoneNumber': phoneNumber,
      'userId': userId,
    };
  }

  factory EmergencyContactModel.fromMap(Map<String, dynamic> map) {
    return EmergencyContactModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      relation: map['relation'] ?? '',
      phoneNumber: map['phoneNumber'] ?? '',
      userId: map['userId'] ?? '',
    );
  }
}
