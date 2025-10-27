import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/app_theme.dart';
import '../../providers/match_provider.dart';
import '../../providers/highlight_provider.dart';
import '../../widgets/live_match_card.dart';
import '../../widgets/upcoming_match_card.dart';
import '../../widgets/highlight_card.dart';

/// Home Screen - Main landing page of the app
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final liveMatches = ref.watch(liveMatchesProvider);
    final upcomingMatches = ref.watch(upcomingMatchesProvider);
    final highlights = ref.watch(highlightsProvider);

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
                title: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppTheme.accentGreen,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.sports_soccer,
                        color: AppTheme.darkBackground,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Live Sports',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ],
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.settings),
                    onPressed: () {},
                  ),
                ],
              ),
              
              // Live Now Section
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(left: 16, top: 16, bottom: 12),
                  child: Text(
                    'Live Now',
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                ),
              ),
              
              // Live Matches Horizontal List
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 280,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.only(left: 16),
                    itemCount: liveMatches.length,
                    itemBuilder: (context, index) {
                      final match = liveMatches[index];
                      return LiveMatchCard(
                        match: match,
                        onTap: () {
                          ref.read(selectedMatchProvider.notifier).selectMatch(match);
                          Navigator.of(context).pushNamed('/live-match');
                        },
                      );
                    },
                  ),
                ),
              ),
              
              // Upcoming Matches Section
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(left: 16, top: 24, bottom: 12),
                  child: Text(
                    'Upcoming Matches',
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                ),
              ),
              
              // Upcoming Matches List
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final match = upcomingMatches[index];
                    return UpcomingMatchCard(
                      match: match,
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Match starts ${_formatStartTime(match.startTime)}'),
                            backgroundColor: AppTheme.cardBackground,
                          ),
                        );
                      },
                    );
                  },
                  childCount: upcomingMatches.length,
                ),
              ),
              
              // Top Highlights Section
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(left: 16, top: 24, bottom: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Top Highlights',
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      TextButton(
                        onPressed: () {
                          // Navigate to highlights screen via bottom nav
                          DefaultTabController.of(context).animateTo(2);
                        },
                        child: const Text('See All'),
                      ),
                    ],
                  ),
                ),
              ),
              
              // Highlights Grid
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      if (index >= 4) return null; // Only show first 4
                      final highlight = highlights[index];
                      return HighlightCard(
                        highlight: highlight,
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Playing highlight...'),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        },
                      );
                    },
                    childCount: highlights.length > 4 ? 4 : highlights.length,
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

  String _formatStartTime(DateTime startTime) {
    final difference = startTime.difference(DateTime.now());
    if (difference.inHours < 1) {
      return 'in ${difference.inMinutes} minutes';
    } else if (difference.inHours < 24) {
      return 'in ${difference.inHours} hours';
    } else {
      return 'in ${difference.inDays} days';
    }
  }
}

