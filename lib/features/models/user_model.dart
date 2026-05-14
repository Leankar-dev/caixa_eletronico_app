class UserModel {
  final String name;
  final double balance;

  UserModel({
    required this.name,
    required this.balance,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'balance': balance,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'],
      balance: json['balance'],
    );
  }
}
