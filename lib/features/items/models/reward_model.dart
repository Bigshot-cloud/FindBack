class RewardModel {
  final String id;
  final String itemId;
  final double amount;
  final String userId;
  final bool isPaid;

  RewardModel({
    required this.id,
    required this.itemId,
    required this.amount,
    required this.userId,
    this.isPaid = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'itemId': itemId,
      'amount': amount,
      'userId': userId,
      'isPaid': isPaid,
    };
  }

  factory RewardModel.fromMap(Map<String, dynamic> map) {
    return RewardModel(
      id: map['id'] ?? '',
      itemId: map['itemId'] ?? '',
      amount: map['amount']?.toDouble() ?? 0.0,
      userId: map['userId'] ?? '',
      isPaid: map['isPaid'] ?? false,
    );
  }
}
