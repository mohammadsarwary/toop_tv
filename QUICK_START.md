# ToopTV - Quick Start Guide

## 🚀 Getting Started in 3 Steps

### Step 1: Run the App
```bash
cd "C:\Users\Mohammad\Documents\Flutter Projects\toop-tv\toop_tv"
flutter run
```

### Step 2: Test the Features
The app will launch with a beautiful splash screen and navigate to the home screen automatically.

### Step 3: Explore
Navigate through the app using the bottom navigation bar.

---

## 📱 App Navigation Flow

```
Splash Screen (3s auto-transition)
    ↓
Home Screen (Bottom Nav: Index 0)
    ├── Live Now: Click any live match → Live Match Screen
    ├── Upcoming Matches: Click to see countdown
    └── Top Highlights: Click to see preview

Bottom Navigation:
    ├── 🏠 Home (Index 0)
    ├── 🔍 Explore (Index 1) → Sports Categories
    ├── 🎥 Highlights (Index 2) → Filtered Highlights
    └── 👤 Profile (Index 3) → User Settings
```

---

## 🎯 Key Features to Test

### 1. Home Screen
- **Live Matches Carousel**: Scroll horizontally through live matches
- **Live Badges**: See pulsing green "LIVE" badges
- **Scores**: Real-time score display
- **Watch Live Button**: Click to go to live match screen
- **Upcoming Matches**: Auto-updating countdown timers
- **Highlights Grid**: Preview of top 4 highlights

### 2. Live Match Screen
- **Video Player**: Full-screen placeholder with controls
- **Team Info**: Logos, names, and live scores
- **Tabs**: Switch between Chat, Stats, Timeline
  - **Chat Tab**: Real-time fan chat with reactions (😂, ❤️, 🔥)
  - **Stats Tab**: Match statistics with visual bars
  - **Timeline Tab**: Event timeline with icons
- **Chat Input**: Type messages (UI only, no backend)

### 3. Highlights Screen
- **Filter Chips**: Click to filter by sport
  - All, Football, Basketball, Cricket, MMA, eSports
- **Grid View**: 2-column grid of highlight videos
- **Video Cards**: Duration, view count, sport type
- **Play Button**: Click to open video player modal

### 4. Explore Screen
- **Sports Grid**: 2-column grid of sport categories
- **Category Cards**: Click to see sport-specific matches
- **Featured Leagues**: Afghan Premier League, Football League, etc.
- **Sport Detail**: Filtered matches by sport type

### 5. Profile Screen
- **User Avatar**: Gradient circle with initial
- **Premium Badge**: Subscription status
- **Settings**:
  - Language: Click to change (English, Dari, Pashto)
  - Dark Mode: Toggle on/off (functional)
  - Notifications: Toggle on/off (functional)
- **Subscription**: Click to see expiry date and renew
- **Logout**: Click to trigger logout dialog

---

## 🎨 UI Elements to Notice

### Color Scheme
- **Background**: Dark gradient (#0D0D0D to #0A2F1F)
- **Accents**: Neon green (#00FF88)
- **Cards**: Dark gray with soft shadows
- **Text**: White primary, gray secondary

### Animations
- Splash screen logo fade-in and scale
- Loading spinner
- Tab transitions
- Button hover effects
- Countdown timer updates every second

### Interactive Elements
- **Cards**: Tap to navigate
- **Buttons**: Neon green CTAs
- **Toggles**: Functional switches
- **Tabs**: Smooth transitions
- **Bottom Nav**: Active state highlighting

---

## 🔧 Development Commands

### Run the App
```bash
flutter run
```

### Hot Reload (While Running)
Press `r` in terminal or save file in IDE

### Hot Restart (While Running)
Press `R` in terminal

### Build for Release
```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS
flutter build ios --release
```

### Check for Issues
```bash
flutter analyze
```

### Run Tests
```bash
flutter test
```

### Update Dependencies
```bash
flutter pub get
```

---

## 📊 Mock Data Overview

### Teams
- 6 Afghan sports teams with emoji logos
- Kabul Eagles, Herat Lions, Mazar-i-Sharif Falcons, etc.

### Live Matches
- 3 live matches (Cricket, Football, Basketball)
- Real-time scores updating
- Viewer counts

### Upcoming Matches
- 4 upcoming matches with countdown timers
- Various sports (Football, Cricket, Volleyball, MMA)
- Auto-updating every second

### Highlights
- 6 highlight videos across all sports
- Duration, view count, sport type
- Thumbnail placeholders

### Chat Messages
- 3 sample chat messages
- Reactions (likes, laughs, fires)
- Timestamps with "time ago" format

### User Profile
- Username: Ahmad_Sports
- Email: ahmad@example.com
- Premium subscription (30 days remaining)
- Favorite sports: Football, Cricket, Basketball

---

## 🎯 Testing Checklist

### Navigation
- [ ] Splash screen appears and transitions
- [ ] Bottom navigation switches screens
- [ ] Live match card navigates to match screen
- [ ] Back button works on match screen
- [ ] Explore category navigates to sport detail

### State Management
- [ ] Countdown timers update every second
- [ ] Chat reactions increment when clicked
- [ ] Dark mode toggle changes state
- [ ] Notifications toggle changes state
- [ ] Language selection updates display
- [ ] Filter chips update highlight list

### UI/UX
- [ ] Scrolling is smooth
- [ ] Cards have proper shadows
- [ ] Text is readable on dark background
- [ ] Buttons respond to taps
- [ ] Animations are smooth
- [ ] Loading states are visible

### Data Display
- [ ] Match scores display correctly
- [ ] Countdown timers format properly
- [ ] Chat timestamps show "time ago"
- [ ] View counts format (K, M)
- [ ] Subscription days remaining calculate

---

## 🐛 Troubleshooting

### App Won't Run
```bash
# Clean build
flutter clean
flutter pub get
flutter run
```

### Dependencies Issue
```bash
# Clear pub cache
flutter pub cache repair
flutter pub get
```

### Hot Reload Not Working
Press `R` for hot restart instead of `r`

### Black Screen
Check terminal for errors. Usually a widget error.

### Slow Performance
Run in release mode:
```bash
flutter run --release
```

---

## 📞 Need Help?

### Common Questions

**Q: Why don't videos play?**
A: The video player is a placeholder. Integrate actual streaming in production.

**Q: Why doesn't chat send messages?**
A: No backend yet. This is UI only with mock data.

**Q: Can I change the mock data?**
A: Yes! Edit `lib/utils/mock_data.dart`

**Q: How do I add more teams/matches?**
A: Add to the lists in `lib/utils/mock_data.dart`

**Q: Where do I integrate the API?**
A: Replace mock data in `lib/providers/*_provider.dart` files

---

## 🎉 You're All Set!

Your ToopTV app is fully functional and ready for:
- ✅ Testing and demos
- ✅ Backend integration
- ✅ UI/UX refinements
- ✅ Feature additions
- ✅ Production deployment (with backend)

---

**Happy Coding! 🚀**

*ToopTV - Your Ultimate Sports Destination*

