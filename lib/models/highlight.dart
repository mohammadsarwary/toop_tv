import 'package:equatable/equatable.dart';
import 'match.dart';

/// Highlight Model
class Highlight extends Equatable {
  final String id;
  final String title;
  final String thumbnailUrl;
  final String videoUrl;
  final Duration duration;
  final int viewCount;
  final DateTime uploadTime;
  final SportType sportType;
  final String? matchId;

  const Highlight({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
    required this.videoUrl,
    required this.duration,
    required this.viewCount,
    required this.uploadTime,
    required this.sportType,
    this.matchId,
  });

  factory Highlight.fromJson(Map<String, dynamic> json) {
    return Highlight(
      id: json['id'] as String,
      title: json['title'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String,
      videoUrl: json['videoUrl'] as String,
      duration: Duration(seconds: json['durationSeconds'] as int),
      viewCount: json['viewCount'] as int,
      uploadTime: DateTime.parse(json['uploadTime'] as String),
      sportType: SportType.values.firstWhere(
        (e) => e.name == json['sportType'],
        orElse: () => SportType.football,
      ),
      matchId: json['matchId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'thumbnailUrl': thumbnailUrl,
      'videoUrl': videoUrl,
      'durationSeconds': duration.inSeconds,
      'viewCount': viewCount,
      'uploadTime': uploadTime.toIso8601String(),
      'sportType': sportType.name,
      'matchId': matchId,
    };
  }

  String get formattedDuration {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  List<Object?> get props => [
        id,
        title,
        thumbnailUrl,
        videoUrl,
        duration,
        viewCount,
        uploadTime,
        sportType,
        matchId,
      ];
}

