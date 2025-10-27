import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/app_theme.dart';
import '../../models/match.dart';
import '../../providers/highlight_provider.dart';
import '../../widgets/highlight_card.dart';

/// Highlights Screen with Filtered Grid View
class HighlightsScreen extends ConsumerWidget {
  const HighlightsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedFilter = ref.watch(selectedSportFilterProvider);
    final filteredHighlights = ref.watch(filteredHighlightsProvider);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.backgroundGradient,
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              // App Bar
              SliverAppBar(
                floating: true,
                backgroundColor: Colors.transparent,
                elevation: 0,
                title: Text(
                  'Highlights',
                  style: Theme.of(context).textTheme.displaySmall,
                ),
              ),
              
              // Filter Chips
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _FilterChip(
                          label: 'All',
                          isSelected: selectedFilter == null,
                          onTap: () {
                            ref.read(selectedSportFilterProvider.notifier).clearFilter();
                          },
                        ),
                        const SizedBox(width: 8),
                        _FilterChip(
                          label: 'Football',
                          isSelected: selectedFilter == SportType.football,
                          onTap: () {
                            ref.read(selectedSportFilterProvider.notifier)
                                .selectSport(SportType.football);
                          },
                        ),
                        const SizedBox(width: 8),
                        _FilterChip(
                          label: 'Basketball',
                          isSelected: selectedFilter == SportType.basketball,
                          onTap: () {
                            ref.read(selectedSportFilterProvider.notifier)
                                .selectSport(SportType.basketball);
                          },
                        ),
                        const SizedBox(width: 8),
                        _FilterChip(
                          label: 'Cricket',
                          isSelected: selectedFilter == SportType.cricket,
                          onTap: () {
                            ref.read(selectedSportFilterProvider.notifier)
                                .selectSport(SportType.cricket);
                          },
                        ),
                        const SizedBox(width: 8),
                        _FilterChip(
                          label: 'MMA',
                          isSelected: selectedFilter == SportType.mma,
                          onTap: () {
                            ref.read(selectedSportFilterProvider.notifier)
                                .selectSport(SportType.mma);
                          },
                        ),
                        const SizedBox(width: 8),
                        _FilterChip(
                          label: 'eSports',
                          isSelected: selectedFilter == SportType.esports,
                          onTap: () {
                            ref.read(selectedSportFilterProvider.notifier)
                                .selectSport(SportType.esports);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              
              // Highlights Grid
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: filteredHighlights.isEmpty
                    ? SliverToBoxAdapter(
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.all(32),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.video_library_outlined,
                                  size: 64,
                                  color: AppTheme.textSecondary,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'No highlights available',
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                        color: AppTheme.textSecondary,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                    : SliverGrid(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.75,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final highlight = filteredHighlights[index];
                            return HighlightCard(
                              highlight: highlight,
                              onTap: () {
                                _showHighlightPlayer(context, highlight.title);
                              },
                            );
                          },
                          childCount: filteredHighlights.length,
                        ),
                      ),
              ),
              
              // Bottom Padding
              const SliverToBoxAdapter(
                child: SizedBox(height: 100),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showHighlightPlayer(BuildContext context, String title) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.darkBackground,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.8,
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.cardBackground,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Icon(
                    Icons.play_circle_outline,
                    size: 80,
                    color: AppTheme.accentGreen,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.accentGreen : AppTheme.cardBackground,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppTheme.accentGreen : AppTheme.textSecondary.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: isSelected ? AppTheme.darkBackground : AppTheme.textPrimary,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
        ),
      ),
    );
  }
}

