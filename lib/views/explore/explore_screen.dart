import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/app_theme.dart';
import '../../models/match.dart';
import '../../providers/match_provider.dart';

/// Explore Screen - Browse by Sports Categories
class ExploreScreen extends ConsumerWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
                  'Explore',
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: () {
                      // Implement search
                    },
                  ),
                ],
              ),
              
              // Sports Categories
              SliverPadding(
                padding: const EdgeInsets.all(16),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  delegate: SliverChildListDelegate([
                    _SportCategoryCard(
                      title: 'Football',
                      icon: Icons.sports_soccer,
                      sportType: SportType.football,
                      onTap: () => _navigateToSportDetail(context, SportType.football),
                    ),
                    _SportCategoryCard(
                      title: 'Basketball',
                      icon: Icons.sports_basketball,
                      sportType: SportType.basketball,
                      onTap: () => _navigateToSportDetail(context, SportType.basketball),
                    ),
                    _SportCategoryCard(
                      title: 'Cricket',
                      icon: Icons.sports_cricket,
                      sportType: SportType.cricket,
                      onTap: () => _navigateToSportDetail(context, SportType.cricket),
                    ),
                    _SportCategoryCard(
                      title: 'Volleyball',
                      icon: Icons.sports_volleyball,
                      sportType: SportType.volleyball,
                      onTap: () => _navigateToSportDetail(context, SportType.volleyball),
                    ),
                    _SportCategoryCard(
                      title: 'MMA',
                      icon: Icons.sports_mma,
                      sportType: SportType.mma,
                      onTap: () => _navigateToSportDetail(context, SportType.mma),
                    ),
                    _SportCategoryCard(
                      title: 'eSports',
                      icon: Icons.sports_esports,
                      sportType: SportType.esports,
                      onTap: () => _navigateToSportDetail(context, SportType.esports),
                    ),
                  ]),
                ),
              ),
              
              // Featured Leagues Section
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Featured Leagues',
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      const SizedBox(height: 16),
                      _LeagueCard(
                        title: 'Afghanistan Premier League',
                        sport: 'Cricket',
                        icon: Icons.sports_cricket,
                      ),
                      const SizedBox(height: 12),
                      _LeagueCard(
                        title: 'Afghan Football League',
                        sport: 'Football',
                        icon: Icons.sports_soccer,
                      ),
                      const SizedBox(height: 12),
                      _LeagueCard(
                        title: 'National Basketball League',
                        sport: 'Basketball',
                        icon: Icons.sports_basketball,
                      ),
                    ],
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

  void _navigateToSportDetail(BuildContext context, SportType sportType) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => SportDetailScreen(sportType: sportType),
      ),
    );
  }
}

class _SportCategoryCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final SportType sportType;
  final VoidCallback onTap;

  const _SportCategoryCard({
    required this.title,
    required this.icon,
    required this.sportType,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: AppTheme.cardGradient,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.accentGreen.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 48,
                  color: AppTheme.accentGreen,
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LeagueCard extends StatelessWidget {
  final String title;
  final String sport;
  final IconData icon;

  const _LeagueCard({
    required this.title,
    required this.sport,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: AppTheme.cardGradient,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppTheme.accentGreen.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: AppTheme.accentGreen,
              size: 32,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  sport,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.accentGreen,
                      ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_ios,
            color: AppTheme.textSecondary,
            size: 16,
          ),
        ],
      ),
    );
  }
}

/// Sport Detail Screen - Shows matches for a specific sport
class SportDetailScreen extends ConsumerWidget {
  final SportType sportType;

  const SportDetailScreen({super.key, required this.sportType});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final matches = ref.watch(matchesBySportProvider(sportType));

    return Scaffold(
      backgroundColor: AppTheme.darkBackground,
      appBar: AppBar(
        title: Text(_getSportName(sportType)),
        backgroundColor: Colors.transparent,
      ),
      body: matches.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.sports,
                    size: 64,
                    color: AppTheme.textSecondary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No matches available',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppTheme.textSecondary,
                        ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: matches.length,
              itemBuilder: (context, index) {
                final match = matches[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: AppTheme.cardGradient,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (match.status == MatchStatus.live)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppTheme.liveIndicator,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'LIVE',
                            style: TextStyle(
                              color: AppTheme.darkBackground,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      const SizedBox(height: 12),
                      Text(
                        '${match.homeTeam.name} vs ${match.awayTeam.name}',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        match.league,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppTheme.textSecondary,
                            ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }

  String _getSportName(SportType type) {
    switch (type) {
      case SportType.football:
        return 'Football';
      case SportType.basketball:
        return 'Basketball';
      case SportType.cricket:
        return 'Cricket';
      case SportType.volleyball:
        return 'Volleyball';
      case SportType.mma:
        return 'MMA';
      case SportType.esports:
        return 'eSports';
    }
  }
}

