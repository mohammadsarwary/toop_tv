import '../models/team.dart';
import '../models/match.dart';
import '../models/highlight.dart';
import '../models/chat_message.dart';
import '../models/user_profile.dart';

/// Mock Data for the ToopTV App
class MockData {
  // Mock Teams
  static final List<Team> teams = [
    const Team(
      id: '1',
      name: 'Kabul Eagles',
      logo: '🦅',
      country: 'Afghanistan',
    ),
    const Team(
      id: '2',
      name: 'Herat Lions',
      logo: '🦁',
      country: 'Afghanistan',
    ),
    const Team(
      id: '3',
      name: 'Mazar-i-Sharif Falcons',
      logo: '🦅',
      country: 'Afghanistan',
    ),
    const Team(
      id: '4',
      name: 'Kandahar Rhinos',
      logo: '🦏',
      country: 'Afghanistan',
    ),
    const Team(
      id: '5',
      name: 'Jalalabad Warriors',
      logo: '⚔️',
      country: 'Afghanistan',
    ),
    const Team(
      id: '6',
      name: 'Balkh Legends',
      logo: '⭐',
      country: 'Afghanistan',
    ),
  ];

  // Mock Live Matches
  static List<Match> get liveMatches => [
        Match(
          id: 'live1',
          homeTeam: teams[0],
          awayTeam: teams[1],
          homeScore: 2,
          awayScore: 1,
          status: MatchStatus.live,
          sportType: SportType.cricket,
          league: 'Afghanistan Premier League',
          startTime: DateTime.now().subtract(const Duration(minutes: 45)),
          streamUrl: 'https://example.com/stream1',
          viewerCount: 12543,
        ),
        Match(
          id: 'live2',
          homeTeam: teams[2],
          awayTeam: teams[3],
          homeScore: 1,
          awayScore: 1,
          status: MatchStatus.live,
          sportType: SportType.football,
          league: 'Afghan League',
          startTime: DateTime.now().subtract(const Duration(minutes: 30)),
          streamUrl: 'https://example.com/stream2',
          viewerCount: 8234,
        ),
        Match(
          id: 'live3',
          homeTeam: teams[4],
          awayTeam: teams[5],
          homeScore: 75,
          awayScore: 68,
          status: MatchStatus.live,
          sportType: SportType.basketball,
          league: 'National Basketball League',
          startTime: DateTime.now().subtract(const Duration(minutes: 20)),
          streamUrl: 'https://example.com/stream3',
          viewerCount: 5421,
        ),
      ];

  // Mock Upcoming Matches
  static List<Match> get upcomingMatches => [
        Match(
          id: 'upcoming1',
          homeTeam: teams[0],
          awayTeam: teams[3],
          status: MatchStatus.upcoming,
          sportType: SportType.football,
          league: 'Afghan Super Cup',
          startTime: DateTime.now().add(const Duration(hours: 2)),
          viewerCount: 0,
        ),
        Match(
          id: 'upcoming2',
          homeTeam: teams[1],
          awayTeam: teams[4],
          status: MatchStatus.upcoming,
          sportType: SportType.cricket,
          league: 'APL Championship',
          startTime: DateTime.now().add(const Duration(hours: 4)),
          viewerCount: 0,
        ),
        Match(
          id: 'upcoming3',
          homeTeam: teams[2],
          awayTeam: teams[5],
          status: MatchStatus.upcoming,
          sportType: SportType.volleyball,
          league: 'Volleyball Premier League',
          startTime: DateTime.now().add(const Duration(hours: 6)),
          viewerCount: 0,
        ),
        Match(
          id: 'upcoming4',
          homeTeam: teams[3],
          awayTeam: teams[0],
          status: MatchStatus.upcoming,
          sportType: SportType.mma,
          league: 'MMA Fight Night',
          startTime: DateTime.now().add(const Duration(days: 1)),
          viewerCount: 0,
        ),
      ];

  // Mock Highlights
  static List<Highlight> get highlights => [
        Highlight(
          id: 'h1',
          title: 'Highlights: Kabul vs. Herat',
          thumbnailUrl: 'https://picsum.photos/400/225?random=1',
          videoUrl: 'https://example.com/highlight1',
          duration: const Duration(minutes: 5, seconds: 30),
          viewCount: 15234,
          uploadTime: DateTime.now().subtract(const Duration(hours: 2)),
          sportType: SportType.cricket,
          matchId: 'live1',
        ),
        Highlight(
          id: 'h2',
          title: 'Goals: Mazar vs. Kandahar',
          thumbnailUrl: 'https://picsum.photos/400/225?random=2',
          videoUrl: 'https://example.com/highlight2',
          duration: const Duration(minutes: 3, seconds: 15),
          viewCount: 8543,
          uploadTime: DateTime.now().subtract(const Duration(hours: 5)),
          sportType: SportType.football,
          matchId: 'live2',
        ),
        Highlight(
          id: 'h3',
          title: 'Best Plays: Basketball Finals',
          thumbnailUrl: 'https://picsum.photos/400/225?random=3',
          videoUrl: 'https://example.com/highlight3',
          duration: const Duration(minutes: 4, seconds: 20),
          viewCount: 6234,
          uploadTime: DateTime.now().subtract(const Duration(hours: 8)),
          sportType: SportType.basketball,
        ),
        Highlight(
          id: 'h4',
          title: 'MMA: Epic Knockout Compilation',
          thumbnailUrl: 'https://picsum.photos/400/225?random=4',
          videoUrl: 'https://example.com/highlight4',
          duration: const Duration(minutes: 6, seconds: 45),
          viewCount: 23456,
          uploadTime: DateTime.now().subtract(const Duration(days: 1)),
          sportType: SportType.mma,
        ),
        Highlight(
          id: 'h5',
          title: 'eSports: CS2 Championship Final',
          thumbnailUrl: 'https://picsum.photos/400/225?random=5',
          videoUrl: 'https://example.com/highlight5',
          duration: const Duration(minutes: 7, seconds: 10),
          viewCount: 34567,
          uploadTime: DateTime.now().subtract(const Duration(days: 2)),
          sportType: SportType.esports,
        ),
        Highlight(
          id: 'h6',
          title: 'Volleyball: Intense Rally',
          thumbnailUrl: 'https://picsum.photos/400/225?random=6',
          videoUrl: 'https://example.com/highlight6',
          duration: const Duration(minutes: 2, seconds: 50),
          viewCount: 4321,
          uploadTime: DateTime.now().subtract(const Duration(days: 3)),
          sportType: SportType.volleyball,
        ),
      ];

  // Mock Chat Messages
  static List<ChatMessage> get chatMessages => [
        ChatMessage(
          id: 'msg1',
          userId: 'user1',
          username: 'Ahmadzai',
          avatarUrl: 'https://i.pravatar.cc/150?img=1',
          message: 'What a goal! This match is on fire! 🔥👏',
          timestamp: DateTime.now().subtract(const Duration(minutes: 2)),
          likes: 34,
          laughs: 12,
          fires: 21,
        ),
        ChatMessage(
          id: 'msg2',
          userId: 'user2',
          username: 'Farhad',
          avatarUrl: 'https://i.pravatar.cc/150?img=2',
          message: 'The defense needs to tighten up. Too many chances given away.',
          timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
          likes: 22,
          laughs: 8,
          fires: 0,
        ),
        ChatMessage(
          id: 'msg3',
          userId: 'user3',
          username: 'Nasir',
          avatarUrl: 'https://i.pravatar.cc/150?img=3',
          message: 'Great save by the keeper! 🧤',
          timestamp: DateTime.now().subtract(const Duration(minutes: 8)),
          likes: 45,
          laughs: 5,
          fires: 15,
        ),
      ];

  // Mock User Profile
  static UserProfile get currentUser => UserProfile(
        id: 'user1',
        username: 'Ahmad_Sports',
        email: 'ahmad@example.com',
        avatarUrl: 'https://i.pravatar.cc/150?img=10',
        subscriptionPlan: 'Premium',
        subscriptionExpiry: DateTime.now().add(const Duration(days: 30)),
        favoriteSports: ['Football', 'Cricket', 'Basketball'],
        language: 'English',
        darkModeEnabled: true,
        notificationsEnabled: true,
      );
}

