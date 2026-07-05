enum ItemStatus { lost, found }

class ItemModel {
  final String id;
  final String name;
  final String category;
  final String description;
  final ItemStatus status;
  final String location;
  final DateTime date;
  final List<String> imageUrls;
  final double? rewardAmount;
  final String reportedBy;
  final DateTime reportedAt;
  final String? qrCode;

  ItemModel({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.status,
    required this.location,
    required this.date,
    required this.imageUrls,
    this.rewardAmount,
    required this.reportedBy,
    required this.reportedAt,
    this.qrCode,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'description': description,
      'status': status.name,
      'location': location,
      'date': date.toIso8601String(),
      'imageUrls': imageUrls,
      'rewardAmount': rewardAmount,
      'reportedBy': reportedBy,
      'reportedAt': reportedAt.toIso8601String(),
      'qrCode': qrCode,
    };
  }

  factory ItemModel.fromMap(Map<String, dynamic> map) {
    return ItemModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      category: map['category'] ?? '',
      description: map['description'] ?? '',
      status: ItemStatus.values.byName(map['status'] ?? 'lost'),
      location: map['location'] ?? '',
      date: DateTime.parse(map['date']),
      imageUrls: List<String>.from(map['imageUrls'] ?? []),
      rewardAmount: map['rewardAmount']?.toDouble(),
      reportedBy: map['reportedBy'] ?? '',
      reportedAt: DateTime.parse(map['reportedAt']),
      qrCode: map['qrCode'],
    );
  }
}
