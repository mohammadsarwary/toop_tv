import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/match.dart';
import '../utils/mock_data.dart';

/// Provider for Live Matches
final liveMatchesProvider = Provider<List<Match>>((ref) {
  return MockData.liveMatches;
});

/// Provider for Upcoming Matches
final upcomingMatchesProvider = Provider<List<Match>>((ref) {
  return MockData.upcomingMatches;
});

/// Provider for All Matches
final allMatchesProvider = Provider<List<Match>>((ref) {
  final live = ref.watch(liveMatchesProvider);
  final upcoming = ref.watch(upcomingMatchesProvider);
  return [...live, ...upcoming];
});

/// Provider for Matches by Sport Type
final matchesBySportProvider = Provider.family<List<Match>, SportType>((ref, sportType) {
  final allMatches = ref.watch(allMatchesProvider);
  return allMatches.where((match) => match.sportType == sportType).toList();
});

/// State Notifier for Selected Match
class SelectedMatchNotifier extends StateNotifier<Match?> {
  SelectedMatchNotifier() : super(null);

  void selectMatch(Match match) {
    state = match;
  }

  void clearSelection() {
    state = null;
  }
}

/// Provider for Selected Match
final selectedMatchProvider = StateNotifierProvider<SelectedMatchNotifier, Match?>((ref) {
  return SelectedMatchNotifier();
});

