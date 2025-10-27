class Currency {
  int? id;
  String code;
  String name;
  String symbol;
  String country;
  double exchangeRate;
  bool isCrypto;
  String createdAt;

  Currency({
    this.id,
    required this.code,
    required this.name,
    required this.symbol,
    required this.country,
    required this.exchangeRate,
    required this.isCrypto,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'code': code,
      'name': name,
      'symbol': symbol,
      'country': country,
      'exchange_rate': exchangeRate,
      'is_crypto': isCrypto ? 1 : 0,
      'created_at': createdAt,
    };
  }

  factory Currency.fromMap(Map<String, dynamic> map) {
    return Currency(
      id: map['id'],
      code: map['code'],
      name: map['name'],
      symbol: map['symbol'] ?? '',
      country: map['country'] ?? '',
      exchangeRate: map['exchange_rate']?.toDouble() ?? 1.0,
      isCrypto: map['is_crypto'] == 1,
      createdAt: map['created_at'] ?? '',
    );
  }
}
