import 'package:flutter/material.dart';
import '../models/match.dart';
import '../theme/app_theme.dart';

/// Live Match Card Widget
class LiveMatchCard extends StatelessWidget {
  final Match match;
  final VoidCallback onTap;

  const LiveMatchCard({
    super.key,
    required this.match,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 16, bottom: 16),
      width: 320,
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
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Live Badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.liveIndicator,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppTheme.darkBackground,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Live',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppTheme.darkBackground,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                
                // Match Title
                Text(
                  '${match.homeTeam.name} vs. ${match.awayTeam.name}',
                  style: Theme.of(context).textTheme.titleLarge,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                
                // League Info
                Text(
                  '${match.sportDisplayName} - ${match.league}',
                  style: Theme.of(context).textTheme.bodyMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),
                
                // Score Display
                if (match.homeScore != null && match.awayScore != null)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        match.homeTeam.logo,
                        style: const TextStyle(fontSize: 32),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '${match.homeScore}',
                        style: Theme.of(context).textTheme.displayMedium?.copyWith(
                              color: AppTheme.accentGreen,
                            ),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        '-',
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                      const SizedBox(width: 16),
                      Text(
                        '${match.awayScore}',
                        style: Theme.of(context).textTheme.displayMedium?.copyWith(
                              color: AppTheme.accentGreen,
                            ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        match.awayTeam.logo,
                        style: const TextStyle(fontSize: 32),
                      ),
                    ],
                  ),
                const SizedBox(height: 12),
                
                // Watch Live Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: onTap,
                    icon: const Icon(Icons.play_arrow, size: 20),
                    label: const Text('Watch Live'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

