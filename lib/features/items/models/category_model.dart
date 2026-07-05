class CategoryModel {
  final String id;
  final String name;
  final String iconName; // Store icon as string name to fetch from IconData map

  CategoryModel({
    required this.id,
    required this.name,
    required this.iconName,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'iconName': iconName,
    };
  }

  factory CategoryModel.fromMap(Map<String, dynamic> map) {
    return CategoryModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      iconName: map['iconName'] ?? '',
    );
  }
}
