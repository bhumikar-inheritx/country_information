class Country {
  final Name? name;
  final List<String>? capital;
  final Flags? flags;

  Country({required this.name, required this.capital, required this.flags});

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      flags: json['flags'] != null ? Flags.fromJson(json['flags']) : null,
      name: json['name'] != null ? Name.fromJson(json['name']) : null,
      capital: json['capital'] != null
          ? List<String>.from(json['capital'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {'flags': flags, 'name': name, 'capital': capital};
  }
}

class Name {
  final String? common;

  Name({required this.common});

  factory Name.fromJson(Map<String, dynamic> json) {
    return Name(common: json['common']);
  }

  Map<String, dynamic> toJson() {
    return {'common': common};
  }
}

class Flags {
  final String? png;

  Flags({required this.png});

  factory Flags.fromJson(Map<String, dynamic> json) {
    return Flags(png: json['png']);
  }
  Map<String, dynamic> toJson() {
    return {'png': png};
  }
}
