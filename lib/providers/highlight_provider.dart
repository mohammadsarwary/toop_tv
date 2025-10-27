import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/highlight.dart';
import '../models/match.dart';
import '../utils/mock_data.dart';

/// Provider for All Highlights
final highlightsProvider = Provider<List<Highlight>>((ref) {
  return MockData.highlights;
});

/// Provider for Highlights by Sport Type
final highlightsBySportProvider = Provider.family<List<Highlight>, SportType?>((ref, sportType) {
  final highlights = ref.watch(highlightsProvider);
  if (sportType == null) {
    return highlights;
  }
  return highlights.where((h) => h.sportType == sportType).toList();
});

/// State Notifier for Selected Sport Filter
class SelectedSportFilterNotifier extends StateNotifier<SportType?> {
  SelectedSportFilterNotifier() : super(null);

  void selectSport(SportType? sport) {
    state = sport;
  }

  void clearFilter() {
    state = null;
  }
}

/// Provider for Selected Sport Filter
final selectedSportFilterProvider = StateNotifierProvider<SelectedSportFilterNotifier, SportType?>((ref) {
  return SelectedSportFilterNotifier();
});

/// Provider for Filtered Highlights
final filteredHighlightsProvider = Provider<List<Highlight>>((ref) {
  final selectedSport = ref.watch(selectedSportFilterProvider);
  return ref.watch(highlightsBySportProvider(selectedSport));
});

