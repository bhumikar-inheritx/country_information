class CountryDetail {
  final Currencies? currencies;
  final String? region;
  final Map<String, String>? languages;
  final int? population;

  CountryDetail({
    required this.currencies,
    required this.region,
    required this.languages,
    required this.population,
  });

  factory CountryDetail.fromJson(Map<String, dynamic> json) {
    return CountryDetail(
      currencies: json['currencies'] != null
          ? Currencies.fromJson(json['currencies'])
          : null,
      region: json['region'],
      languages: json['languages'] != null
          ? Map<String, String>.from(json['languages'])
          : null,
      population: (json['population'] is int)
          ? json['population']
          : int.tryParse(json['population'].toString()) ?? 0,
    );
  }
}

class Currencies {
  final String? symbol;
  final String? name;

  Currencies({required this.symbol, required this.name});

  factory Currencies.fromJson(Map<String, dynamic> json) {
    return Currencies(symbol: json['symbol'], name: json['name']);
  }

  Map<String, dynamic> toJson() {
    return {'symbol': symbol, 'name': name};
  }
}
