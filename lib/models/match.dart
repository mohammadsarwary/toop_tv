import 'package:equatable/equatable.dart';
import 'team.dart';

/// Match Status Enum
enum MatchStatus { live, upcoming, finished }

/// Sport Type Enum
enum SportType { football, basketball, volleyball, mma, esports, cricket }

/// Match Model
class Match extends Equatable {
  final String id;
  final Team homeTeam;
  final Team awayTeam;
  final int? homeScore;
  final int? awayScore;
  final MatchStatus status;
  final SportType sportType;
  final String league;
  final DateTime startTime;
  final String? streamUrl;
  final int viewerCount;

  const Match({
    required this.id,
    required this.homeTeam,
    required this.awayTeam,
    this.homeScore,
    this.awayScore,
    required this.status,
    required this.sportType,
    required this.league,
    required this.startTime,
    this.streamUrl,
    this.viewerCount = 0,
  });

  factory Match.fromJson(Map<String, dynamic> json) {
    return Match(
      id: json['id'] as String,
      homeTeam: Team.fromJson(json['homeTeam'] as Map<String, dynamic>),
      awayTeam: Team.fromJson(json['awayTeam'] as Map<String, dynamic>),
      homeScore: json['homeScore'] as int?,
      awayScore: json['awayScore'] as int?,
      status: MatchStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => MatchStatus.upcoming,
      ),
      sportType: SportType.values.firstWhere(
        (e) => e.name == json['sportType'],
        orElse: () => SportType.football,
      ),
      league: json['league'] as String,
      startTime: DateTime.parse(json['startTime'] as String),
      streamUrl: json['streamUrl'] as String?,
      viewerCount: json['viewerCount'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'homeTeam': homeTeam.toJson(),
      'awayTeam': awayTeam.toJson(),
      'homeScore': homeScore,
      'awayScore': awayScore,
      'status': status.name,
      'sportType': sportType.name,
      'league': league,
      'startTime': startTime.toIso8601String(),
      'streamUrl': streamUrl,
      'viewerCount': viewerCount,
    };
  }

  String get sportDisplayName {
    switch (sportType) {
      case SportType.football:
        return 'Football';
      case SportType.basketball:
        return 'Basketball';
      case SportType.volleyball:
        return 'Volleyball';
      case SportType.mma:
        return 'MMA';
      case SportType.esports:
        return 'eSports';
      case SportType.cricket:
        return 'Cricket';
    }
  }

  @override
  List<Object?> get props => [
        id,
        homeTeam,
        awayTeam,
        homeScore,
        awayScore,
        status,
        sportType,
        league,
        startTime,
        streamUrl,
        viewerCount,
      ];
}

