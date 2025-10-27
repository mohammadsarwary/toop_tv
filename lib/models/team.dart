import 'package:equatable/equatable.dart';

/// Team Model
class Team extends Equatable {
  final String id;
  final String name;
  final String logo;
  final String country;

  const Team({
    required this.id,
    required this.name,
    required this.logo,
    required this.country,
  });

  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      id: json['id'] as String,
      name: json['name'] as String,
      logo: json['logo'] as String,
      country: json['country'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'logo': logo,
      'country': country,
    };
  }

  @override
  List<Object?> get props => [id, name, logo, country];
}

