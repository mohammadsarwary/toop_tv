import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/app_theme.dart';
import '../../providers/match_provider.dart';
import '../../providers/chat_provider.dart';
import '../../widgets/video_player_placeholder.dart';
import '../../widgets/chat_message_widget.dart';

/// Live Match Screen with Video Player and Chat/Stats Tabs
class LiveMatchScreen extends ConsumerStatefulWidget {
  const LiveMatchScreen({super.key});

  @override
  ConsumerState<LiveMatchScreen> createState() => _LiveMatchScreenState();
}

class _LiveMatchScreenState extends ConsumerState<LiveMatchScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedMatch = ref.watch(selectedMatchProvider);
    final chatMessages = ref.watch(chatMessagesProvider);

    if (selectedMatch == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Live Match'),
        ),
        body: const Center(
          child: Text('No match selected'),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppTheme.darkBackground,
      body: SafeArea(
        child: Column(
          children: [
            // Video Player Section
            Stack(
              children: [
                VideoPlayerPlaceholder(
                  isLive: true,
                  onFullscreen: () {
                    // Handle fullscreen
                  },
                ),
                
                // Back Button
                Positioned(
                  top: 16,
                  left: 16,
                  child: InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            
            // Match Info Header
            Container(
              padding: const EdgeInsets.all(16),
              color: AppTheme.cardBackground,
              child: Column(
                children: [
                  // Team Names and Score
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              selectedMatch.homeTeam.logo,
                              style: const TextStyle(fontSize: 32),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              selectedMatch.homeTeam.name,
                              style: Theme.of(context).textTheme.titleMedium,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      
                      // Score
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                        decoration: BoxDecoration(
                          color: AppTheme.darkBackground,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${selectedMatch.homeScore ?? 0} - ${selectedMatch.awayScore ?? 0}',
                          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                                color: AppTheme.accentGreen,
                              ),
                        ),
                      ),
                      
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              selectedMatch.awayTeam.logo,
                              style: const TextStyle(fontSize: 32),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              selectedMatch.awayTeam.name,
                              style: Theme.of(context).textTheme.titleMedium,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 12),
                  
                  // League and Viewer Count
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.visibility,
                        size: 16,
                        color: AppTheme.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${selectedMatch.viewerCount.toString()} watching',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(width: 16),
                      Text(
                        selectedMatch.league,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppTheme.accentGreen,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Tab Bar
            Container(
              color: AppTheme.cardBackground,
              child: TabBar(
                controller: _tabController,
                indicatorColor: AppTheme.accentGreen,
                labelColor: AppTheme.accentGreen,
                unselectedLabelColor: AppTheme.textSecondary,
                tabs: const [
                  Tab(text: 'Fan Chat'),
                  Tab(text: 'Stats'),
                  Tab(text: 'Timeline'),
                ],
              ),
            ),
            
            // Tab View Content
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  // Fan Chat Tab
                  Column(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          itemCount: chatMessages.length,
                          itemBuilder: (context, index) {
                            final message = chatMessages[index];
                            return ChatMessageWidget(
                              message: message,
                              onReact: (reactionType) {
                                ref.read(chatMessagesProvider.notifier)
                                    .reactToMessage(message.id, reactionType);
                              },
                            );
                          },
                        ),
                      ),
                      
                      // Chat Input
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.cardBackground,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 8,
                              offset: const Offset(0, -2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: 'Type a message...',
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 12,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            IconButton(
                              onPressed: () {
                                // Send message
                              },
                              icon: Icon(
                                Icons.send,
                                color: AppTheme.accentGreen,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  // Stats Tab
                  _buildStatsTab(context),
                  
                  // Timeline Tab
                  _buildTimelineTab(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsTab(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildStatRow(context, 'Possession', '55%', '45%'),
          const SizedBox(height: 16),
          _buildStatRow(context, 'Shots', '12', '8'),
          const SizedBox(height: 16),
          _buildStatRow(context, 'Shots on Target', '6', '4'),
          const SizedBox(height: 16),
          _buildStatRow(context, 'Corners', '7', '3'),
          const SizedBox(height: 16),
          _buildStatRow(context, 'Fouls', '9', '11'),
          const SizedBox(height: 16),
          _buildStatRow(context, 'Yellow Cards', '2', '3'),
          const SizedBox(height: 16),
          _buildStatRow(context, 'Red Cards', '0', '0'),
        ],
      ),
    );
  }

  Widget _buildStatRow(BuildContext context, String label, String home, String away) {
    final homeValue = double.tryParse(home.replaceAll('%', '')) ?? 0;
    final awayValue = double.tryParse(away.replaceAll('%', '')) ?? 0;
    final total = homeValue + awayValue;
    final homePercentage = total > 0 ? homeValue / total : 0.5;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              home,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppTheme.accentGreen,
                  ),
            ),
            Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            Text(
              away,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppTheme.accentGreen,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Row(
            children: [
              Expanded(
                flex: (homePercentage * 100).toInt(),
                child: Container(
                  height: 8,
                  color: AppTheme.accentGreen,
                ),
              ),
              Expanded(
                flex: ((1 - homePercentage) * 100).toInt(),
                child: Container(
                  height: 8,
                  color: AppTheme.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTimelineTab(BuildContext context) {
    final events = [
      {'icon': Icons.sports_soccer, 'title': 'Goal by striker', 'time': "23'"},
      {'icon': Icons.style, 'title': 'Yellow card for defender', 'time': "35'"},
      {'icon': Icons.swap_horiz, 'title': 'Substitution', 'time': "60'"},
      {'icon': Icons.sports_soccer, 'title': 'Goal by midfielder', 'time': "67'"},
      {'icon': Icons.style, 'title': 'Yellow card for midfielder', 'time': "72'"},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: events.length,
      itemBuilder: (context, index) {
        final event = events[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppTheme.accentGreen,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  event['icon'] as IconData,
                  color: AppTheme.darkBackground,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event['title'] as String,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      event['time'] as String,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.textSecondary,
                          ),
                    ),
                  ],
                ),
              ),
              if (index < events.length - 1)
                Container(
                  width: 2,
                  height: 48,
                  color: AppTheme.accentGreen.withOpacity(0.3),
                ),
            ],
          ),
        );
      },
    );
  }
}

