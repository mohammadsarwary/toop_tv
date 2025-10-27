# ToopTV - Sports Streaming Platform

![ToopTV Logo](assets/ui/splash_screen/screen.png)

A modern, feature-rich sports streaming mobile application built with Flutter for Afghan users. ToopTV provides live match streaming, highlights, and comprehensive sports coverage with a beautiful dark-themed UI and neon green accents.

## 🎯 Features

### Core Features
- **Live Match Streaming**: Watch live football, basketball, cricket, volleyball, MMA, and eSports matches
- **Match Highlights**: Browse and watch highlight videos with filtering by sport
- **Real-time Chat**: Engage with other fans during live matches with reactions
- **Match Statistics**: View detailed stats and timelines during live matches
- **Sports Categories**: Explore matches by different sports categories
- **User Profiles**: Manage subscriptions, preferences, and settings
- **Countdown Timers**: Track upcoming matches with live countdown

### Screens
1. **Splash Screen**: Animated logo with smooth transitions
2. **Home Screen**: Live matches carousel, upcoming matches, and top highlights
3. **Live Match Screen**: Video player with chat, stats, and timeline tabs
4. **Highlights Screen**: Grid view of highlight videos with sport filters
5. **Explore Screen**: Browse sports categories and featured leagues
6. **Profile Screen**: User settings, subscription management, and preferences

## 🏗️ Architecture

### Project Structure
```
lib/
├── main.dart                 # App entry point with Riverpod setup
├── models/                   # Data models
│   ├── team.dart
│   ├── match.dart
│   ├── highlight.dart
│   ├── chat_message.dart
│   └── user_profile.dart
├── views/                    # UI Screens
│   ├── splash/
│   │   └── splash_screen.dart
│   ├── home/
│   │   └── home_screen.dart
│   ├── live/
│   │   └── live_match_screen.dart
│   ├── highlights/
│   │   └── highlights_screen.dart
│   ├── explore/
│   │   └── explore_screen.dart
│   ├── profile/
│   │   └── profile_screen.dart
│   └── main_navigation.dart  # Bottom navigation wrapper
├── widgets/                  # Reusable components
│   ├── live_match_card.dart
│   ├── upcoming_match_card.dart
│   ├── highlight_card.dart
│   ├── chat_message_widget.dart
│   └── video_player_placeholder.dart
├── providers/                # Riverpod state management
│   ├── match_provider.dart
│   ├── highlight_provider.dart
│   ├── chat_provider.dart
│   └── user_provider.dart
├── utils/                    # Utilities
│   └── mock_data.dart
└── theme/                    # Theme configuration
    └── app_theme.dart
```

### State Management
- **Riverpod 2.6.1**: Modern, compile-safe state management
- **Provider Pattern**: Separation of business logic from UI
- **State Notifiers**: For complex state management needs

### Design Pattern
- **MVVM (Model-View-ViewModel)**: Clean separation of concerns
- **Repository Pattern**: Ready for API integration
- **Equatable**: Value equality for models

## 🎨 Design System

### Color Palette
- **Primary Green**: `#00FF88` - Neon green for accents and CTAs
- **Dark Background**: `#0D0D0D` - Main background
- **Card Background**: `#1A1A1A` - Card surfaces
- **Dark Green Gradient**: From `#0A2F1F` to `#0D0D0D`

### Typography
- **Display**: Poppins Bold (32-48px)
- **Headings**: Poppins SemiBold (20-28px)
- **Body**: Inter Regular (14-16px)
- **Labels**: Inter Regular (12px)

### Components
- **Rounded Corners**: 12-16px border radius
- **Soft Shadows**: Subtle elevation with opacity
- **Gradient Overlays**: Dark green to black gradients
- **Neon Accents**: Bright green highlights

## 📦 Dependencies

### Core
- `flutter`: SDK
- `flutter_riverpod: ^2.6.1` - State management

### UI & Animations
- `flutter_animate: ^4.5.0` - Smooth animations
- `cached_network_image: ^3.4.1` - Image caching
- `flutter_svg: ^2.0.10+1` - SVG support

### Video
- `video_player: ^2.9.2` - Video playback
- `chewie: ^1.8.5` - Video player UI

### Networking
- `dio: ^5.7.0` - HTTP client (ready for API integration)

### Storage
- `shared_preferences: ^2.3.3` - Local data persistence

### Utilities
- `intl: ^0.19.0` - Internationalization
- `equatable: ^2.0.7` - Value equality

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.x or higher)
- Dart SDK (3.8.1 or higher)
- Android Studio / VS Code with Flutter extensions
- iOS Simulator / Android Emulator

### Installation

1. **Clone the repository**
```bash
cd C:\Users\Mohammad\Documents\Flutter Projects\toop-tv\toop_tv
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
flutter run
```

### Build for Production

**Android:**
```bash
flutter build apk --release
flutter build appbundle --release
```

**iOS:**
```bash
flutter build ios --release
```

## 🔧 Configuration

### API Integration (Future)
The app is structured to easily integrate with a backend API. Update the following files:
- `lib/providers/*_provider.dart` - Replace mock data with API calls
- `lib/utils/api_client.dart` - Create API client using Dio
- `lib/models/*.dart` - Ensure models match API response

### Environment Variables
Create a `.env` file for API keys and configuration:
```
API_BASE_URL=https://api.tooptv.com
API_KEY=your_api_key_here
```

## 📱 Screens Overview

### 1. Splash Screen
- Animated ToopTV logo with neon green glow
- 3-second transition to Home screen
- System UI configuration

### 2. Home Screen
- **Live Now Section**: Horizontal scrollable cards with live matches
- **Upcoming Matches**: Vertical list with countdown timers
- **Top Highlights**: Grid preview of popular highlights
- Bottom navigation for easy access

### 3. Live Match Screen
- Full-screen video player placeholder
- Live badge with pulsing animation
- Team logos, names, and live scores
- Tabbed interface:
  - **Fan Chat**: Real-time chat with reactions (😂, ❤️, 🔥)
  - **Stats**: Match statistics with visual bars
  - **Timeline**: Event timeline with icons

### 4. Highlights Screen
- Filter chips for sport categories
- Grid view of highlight cards
- View count and duration badges
- Modal player for video playback

### 5. Explore Screen
- 2-column grid of sport categories
- Featured leagues section
- Navigation to sport-specific views

### 6. Profile Screen
- User avatar with gradient background
- Premium subscription badge
- Settings:
  - Language (English, Dari, Pashto)
  - Dark Mode toggle
  - Notifications toggle
- Account management
- Help & Support

## 🔮 Future Enhancements

### Backend Integration
- [ ] REST API integration with Dio
- [ ] WebSocket for real-time updates
- [ ] User authentication (Firebase Auth)
- [ ] Cloud storage for user data

### Features
- [ ] Actual video streaming implementation
- [ ] Push notifications for match starts
- [ ] Favorites/Bookmarks
- [ ] Social sharing
- [ ] Payment integration for subscriptions
- [ ] Offline mode for highlights
- [ ] Multiple video quality options
- [ ] Picture-in-Picture mode

### Localization
- [ ] Full support for Dari language
- [ ] Full support for Pashto language
- [ ] RTL text support

### Performance
- [ ] Image optimization
- [ ] Lazy loading for lists
- [ ] Video streaming optimization
- [ ] Analytics integration (Firebase Analytics)

## 🧪 Testing

```bash
# Run unit tests
flutter test

# Run integration tests
flutter test integration_test

# Run with coverage
flutter test --coverage
```

## 📄 License

This project is proprietary software. All rights reserved.

## 👥 Contributors

- **Development Team**: Senior Flutter Developer
- **Design**: Based on provided UI mockups
- **Target Audience**: Afghan sports fans

## 📞 Support

For support and inquiries:
- Email: support@tooptv.com
- Website: https://tooptv.com

---

**Built with ❤️ using Flutter**

*ToopTV - Your Ultimate Sports Destination*
