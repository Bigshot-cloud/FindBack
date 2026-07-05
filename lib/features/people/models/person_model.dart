enum PersonStatus { missing, found }
enum PersonCategory { child, adult, elderly }

class PersonModel {
  final String id;
  final String name;
  final int age;
  final String gender;
  final PersonStatus status;
  final PersonCategory category;
  final String lastSeenLocation;
  final DateTime lastSeenDate;
  final String clothingDescription;
  final String otherDetails;
  final List<String> imageUrls;
  final String reportedBy;
  final DateTime reportedAt;
  final String? contactNumber;

  PersonModel({
    required this.id,
    required this.name,
    required this.age,
    required this.gender,
    required this.status,
    required this.category,
    required this.lastSeenLocation,
    required this.lastSeenDate,
    required this.clothingDescription,
    required this.otherDetails,
    required this.imageUrls,
    required this.reportedBy,
    required this.reportedAt,
    this.contactNumber,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'gender': gender,
      'status': status.name,
      'category': category.name,
      'lastSeenLocation': lastSeenLocation,
      'lastSeenDate': lastSeenDate.toIso8601String(),
      'clothingDescription': clothingDescription,
      'otherDetails': otherDetails,
      'imageUrls': imageUrls,
      'reportedBy': reportedBy,
      'reportedAt': reportedAt.toIso8601String(),
      'contactNumber': contactNumber,
    };
  }

  factory PersonModel.fromMap(Map<String, dynamic> map) {
    return PersonModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      age: map['age']?.toInt() ?? 0,
      gender: map['gender'] ?? '',
      status: PersonStatus.values.byName(map['status'] ?? 'missing'),
      category: PersonCategory.values.byName(map['category'] ?? 'adult'),
      lastSeenLocation: map['lastSeenLocation'] ?? '',
      lastSeenDate: DateTime.parse(map['lastSeenDate']),
      clothingDescription: map['clothingDescription'] ?? '',
      otherDetails: map['otherDetails'] ?? '',
      imageUrls: List<String>.from(map['imageUrls'] ?? []),
      reportedBy: map['reportedBy'] ?? '',
      reportedAt: DateTime.parse(map['reportedAt']),
      contactNumber: map['contactNumber'],
    );
  }
}
