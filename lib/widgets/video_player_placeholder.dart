import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Video Player Placeholder Widget
/// This is a placeholder until actual video streaming is implemented
class VideoPlayerPlaceholder extends StatelessWidget {
  final bool isLive;
  final VoidCallback? onFullscreen;

  const VideoPlayerPlaceholder({
    super.key,
    this.isLive = false,
    this.onFullscreen,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.darkBackground,
              AppTheme.darkGreenGradientStart,
            ],
          ),
        ),
        child: Stack(
          children: [
            // Placeholder content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.sports_soccer,
                    size: 80,
                    color: AppTheme.accentGreen.withOpacity(0.5),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Video Player',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: AppTheme.textSecondary,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Stream will start here',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            
            // Play Button Overlay
            Center(
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppTheme.accentGreen.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.play_arrow,
                  size: 50,
                  color: AppTheme.accentGreen,
                ),
              ),
            ),
            
            // Live Badge
            if (isLive)
              Positioned(
                top: 16,
                right: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'LIVE',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              color: AppTheme.darkBackground,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            
            // Control Buttons
            Positioned(
              bottom: 16,
              right: 16,
              child: Row(
                children: [
                  _ControlButton(
                    icon: Icons.chat_bubble_outline,
                    onTap: () {},
                  ),
                  const SizedBox(width: 12),
                  _ControlButton(
                    icon: Icons.bar_chart,
                    onTap: () {},
                  ),
                  const SizedBox(width: 12),
                  _ControlButton(
                    icon: Icons.volume_up,
                    onTap: () {},
                  ),
                  const SizedBox(width: 12),
                  if (onFullscreen != null)
                    _ControlButton(
                      icon: Icons.fullscreen,
                      onTap: onFullscreen!,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ControlButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 24,
        ),
      ),
    );
  }
}

