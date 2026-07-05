class TipModel {
  final String id;
  final String personId;
  final String description;
  final String? imageUrl;
  final DateTime date;
  final String submittedBy;
  final bool isAnonymous;

  TipModel({
    required this.id,
    required this.personId,
    required this.description,
    this.imageUrl,
    required this.date,
    required this.submittedBy,
    this.isAnonymous = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'personId': personId,
      'description': description,
      'imageUrl': imageUrl,
      'date': date.toIso8601String(),
      'submittedBy': submittedBy,
      'isAnonymous': isAnonymous,
    };
  }

  factory TipModel.fromMap(Map<String, dynamic> map) {
    return TipModel(
      id: map['id'] ?? '',
      personId: map['personId'] ?? '',
      description: map['description'] ?? '',
      imageUrl: map['imageUrl'],
      date: DateTime.parse(map['date']),
      submittedBy: map['submittedBy'] ?? '',
      isAnonymous: map['isAnonymous'] ?? false,
    );
  }
}
