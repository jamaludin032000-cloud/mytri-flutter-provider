class UserModel {
  final String name;
  final String phone;
  final int balance;

  UserModel({
    required this.name,
    required this.phone,
    required this.balance,
  });

  /// Untuk convert dari JSON (API / Firebase)
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      balance: map['balance'] ?? 0,
    );
  }

  /// Untuk kirim ke Firebase / API
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phone': phone,
      'balance': balance,
    };
  }

  /// Copy data (berguna untuk Provider / state update)
  UserModel copyWith({
    String? name,
    String? phone,
    int? balance,
  }) {
    return UserModel(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      balance: balance ?? this.balance,
    );
  }

  @override
  String toString() {
    return 'UserModel(name: $name, phone: $phone, balance: $balance)';
  }
}
