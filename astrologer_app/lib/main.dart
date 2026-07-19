import 'package:flutter/material.dart';

void main() {
  runApp(const AstrologerApp());
}

class AstrologerApp extends StatelessWidget {
  const AstrologerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AstroGuru - Astrologer',
      debugShowCheckedModeBanner: false,
      theme: _buildAstrologerTheme(),
      home: const AstrologerMainNavigation(),
    );
  }

  ThemeData _buildAstrologerTheme() {
    const primaryPurple = Color(0xFF6A1B9A);
    const accentGold = Color(0xFFD4AF37);
    const darkBg = Color(0xFF0F0F1A);
    const cardBg = Color(0xFF1A1A2E);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBg,
      colorScheme: const ColorScheme.dark(
        primary: primaryPurple,
        secondary: accentGold,
        surface: cardBg,
        background: darkBg,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: darkBg,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      cardTheme: CardTheme(
        color: cardBg,
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryPurple,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }
}

class AstrologerMainNavigation extends StatefulWidget {
  const AstrologerMainNavigation({super.key});

  @override
  State<AstrologerMainNavigation> createState() => _AstrologerMainNavigationState();
}

class _AstrologerMainNavigationState extends State<AstrologerMainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    AstrologerDashboard(),
    LiveRequestsScreen(),
    MyEarningsScreen(),
    AstrologerProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF1A1A2E),
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, -2))],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          backgroundColor: Colors.transparent,
          selectedItemColor: const Color(0xFFD4AF37),
          unselectedItemColor: Colors.white54,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.dashboard), activeIcon: Icon(Icons.dashboard), label: 'Dashboard'),
            BottomNavigationBarItem(icon: Icon(Icons.notifications_active), activeIcon: Icon(Icons.notifications_active), label: 'Requests'),
            BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet), activeIcon: Icon(Icons.account_balance_wallet), label: 'Earnings'),
            BottomNavigationBarItem(icon: Icon(Icons.person), activeIcon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}

// ==================== DASHBOARD ====================
class AstrologerDashboard extends StatelessWidget {
  const AstrologerDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(color: const Color(0xFFD4AF37), borderRadius: BorderRadius.circular(8)),
              child: const Text('🔮', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(width: 10),
            const Text('AstroGuru'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting
            const Text('Namaste, Pandit Rajesh', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text('You are currently Online', style: TextStyle(color: Colors.green, fontSize: 15)),
            const SizedBox(height: 24),

            // Stats Cards
            Row(
              children: [
                Expanded(child: _statCard('Today\'s Earnings', '₹3,840', Icons.monetization_on, Colors.green)),
                const SizedBox(width: 12),
                Expanded(child: _statCard('Sessions', '17', Icons.people, const Color(0xFFD4AF37))),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _statCard('Rating', '4.9', Icons.star, const Color(0xFFD4AF37))),
                const SizedBox(width: 12),
                Expanded(child: _statCard('Online Time', '6h 42m', Icons.access_time, const Color(0xFF6A1B9A))),
              ],
            ),

            const SizedBox(height: 32),

            // Go Live Button
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const AstrologerLiveScreen()));
                },
                icon: const Icon(Icons.live_tv, size: 26),
                label: const Text('GO LIVE NOW', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Quick Stats
            const Text('Today\'s Highlights', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _highlightRow('Chat Consultations', '9', '₹1,240'),
                    const Divider(height: 24),
                    _highlightRow('Audio Calls', '5', '₹1,450'),
                    const Divider(height: 24),
                    _highlightRow('Video Calls', '3', '₹1,150'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),
            const Text('Recent Reviews', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),

            _reviewCard('Priya S.', '4.9', 'Very accurate predictions. Thank you!'),
            _reviewCard('Rahul K.', '5.0', 'Best astrologer I have consulted. Highly recommended.'),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String title, String value, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
            const SizedBox(height: 4),
            Text(title, style: const TextStyle(fontSize: 12, color: Colors.white70)),
          ],
        ),
      ),
    );
  }

  Widget _highlightRow(String label, String count, String amount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.white70)),
        Row(
          children: [
            Text(count, style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(width: 16),
            Text(amount, style: const TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.w600)),
          ],
        ),
      ],
    );
  }

  Widget _reviewCard(String name, String rating, String review) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
                const Spacer(),
                Row(
                  children: [
                    const Icon(Icons.star, color: Color(0xFFD4AF37), size: 16),
                    Text(rating, style: const TextStyle(color: Color(0xFFD4AF37))),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(review, style: const TextStyle(color: Colors.white70, fontSize: 14)),
          ],
        ),
      ),
    );
  }
}

// ==================== LIVE REQUESTS ====================
class LiveRequestsScreen extends StatelessWidget {
  const LiveRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final requests = [
      {'name': 'Priya Sharma', 'type': 'Video Call', 'time': 'Now', 'avatar': '👩'},
      {'name': 'Amit Verma', 'type': 'Audio Call', 'time': '2 min ago', 'avatar': '👨'},
      {'name': 'Sneha Patel', 'type': 'Chat', 'time': '8 min ago', 'avatar': '👩‍🦰'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Incoming Requests')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: requests.length,
        itemBuilder: (context, index) {
          final req = requests[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            child: ListTile(
              leading: CircleAvatar(
                radius: 26,
                backgroundColor: const Color(0xFF6A1B9A).withOpacity(0.2),
                child: Text(req['avatar']!, style: const TextStyle(fontSize: 24)),
              ),
              title: Text(req['name']!),
              subtitle: Text('${req['type']} • ${req['time']}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.check_circle, color: Colors.green, size: 32),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => req['type'] == 'Video Call'
                              ? const AstrologerLiveScreen()
                              : CallInProgressScreen(customerName: req['name']!, isVideo: req['type'] == 'Video Call'),
                        ),
                      );
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.cancel, color: Colors.red, size: 32),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ==================== EARNINGS ====================
class MyEarningsScreen extends StatelessWidget {
  const MyEarningsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Earnings')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A2E),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Text('Total Earnings', style: TextStyle(color: Colors.white70)),
                  const SizedBox(height: 8),
                  const Text('₹1,24,650', style: TextStyle(fontSize: 38, fontWeight: FontWeight.bold, color: Color(0xFFD4AF37))),
                  const SizedBox(height: 4),
                  const Text('This Month', style: TextStyle(color: Colors.white54)),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Text('Breakdown', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            _earningTile('Chat Sessions', '₹42,300', '168 sessions'),
            _earningTile('Audio Calls', '₹51,800', '124 calls'),
            _earningTile('Video Calls', '₹30,550', '57 calls'),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.download),
              label: const Text('Download Statement'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _earningTile(String title, String amount, String subtitle) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: Text(amount, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFD4AF37), fontSize: 16)),
      ),
    );
  }
}

// ==================== LIVE STREAM SCREEN (Astrologer) ====================
class AstrologerLiveScreen extends StatelessWidget {
  const AstrologerLiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('You are LIVE'),
        actions: [
          Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(20)),
            child: const Row(
              children: [
                Icon(Icons.circle, color: Colors.white, size: 10),
                SizedBox(width: 6),
                Text('LIVE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: const Color(0xFF111111),
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.videocam, size: 80, color: Colors.white24),
                    SizedBox(height: 16),
                    Text('Your live camera feed', style: TextStyle(color: Colors.white54, fontSize: 16)),
                    SizedBox(height: 8),
                    Text('2,341 viewers', style: TextStyle(color: Colors.redAccent)),
                  ],
                ),
              ),
            ),
          ),
          Container(
            height: 240,
            color: const Color(0xFF12121F),
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(12),
                    children: const [
                      Text('Riya: Very insightful!', style: TextStyle(color: Colors.white)),
                      SizedBox(height: 6),
                      Text('Karan: Sent a gift 🌟', style: TextStyle(color: Colors.amber)),
                      SizedBox(height: 6),
                      Text('Meera: Thank you Guruji', style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: const InputDecoration(
                            hintText: 'Reply to viewers...',
                            filled: true,
                            fillColor: Color(0xFF1A1A2E),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.send, color: Color(0xFFD4AF37)),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== CALL IN PROGRESS ====================
class CallInProgressScreen extends StatelessWidget {
  final String customerName;
  final bool isVideo;

  const CallInProgressScreen({super.key, required this.customerName, required this.isVideo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text('${isVideo ? "Video" : "Audio"} Call'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 65,
              backgroundColor: const Color(0xFF6A1B9A).withOpacity(0.3),
              child: const Text('👩', style: TextStyle(fontSize: 52)),
            ),
            const SizedBox(height: 20),
            Text(customerName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Connected • 12:34', style: TextStyle(color: Colors.green)),
            const SizedBox(height: 60),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _actionButton(Icons.mic_off, 'Mute'),
                const SizedBox(width: 40),
                _actionButton(Icons.call_end, 'End Call', isRed: true, onTap: () => Navigator.pop(context)),
                if (isVideo) ...[
                  const SizedBox(width: 40),
                  _actionButton(Icons.switch_camera, 'Switch'),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionButton(IconData icon, String label, {bool isRed = false, VoidCallback? onTap}) {
    return Column(
      children: [
        CircleAvatar(
          radius: 26,
          backgroundColor: isRed ? Colors.red : const Color(0xFF1A1A2E),
          child: Icon(icon, color: Colors.white),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }
}

// ==================== PROFILE ====================
class AstrologerProfileScreen extends StatelessWidget {
  const AstrologerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Color(0xFF6A1B9A),
              child: Text('👳‍♂️', style: TextStyle(fontSize: 48)),
            ),
            const SizedBox(height: 16),
            const Text('Pandit Rajesh Sharma', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Text('Vedic Astrology • 14 years', style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 30),

            _menuItem('Edit Profile & Bio'),
            _menuItem('Availability Schedule'),
            _menuItem('Pricing & Services'),
            _menuItem('Payment & Payouts'),
            _menuItem('Reviews & Ratings'),

            const Spacer(),
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.logout, color: Colors.redAccent),
              label: const Text('Logout', style: TextStyle(color: Colors.redAccent)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuItem(String title) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
    );
  }
}
