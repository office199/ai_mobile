import 'package:flutter/material.dart';

void main() {
  runApp(const AstroCustomerApp());
}

class AstroCustomerApp extends StatelessWidget {
  const AstroCustomerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AstroConnect',
      debugShowCheckedModeBanner: false,
      theme: _buildDarkAstrologyTheme(),
      home: const MainNavigation(),
    );
  }

  ThemeData _buildDarkAstrologyTheme() {
    const primaryPurple = Color(0xFF6A1B9A);
    const accentGold = Color(0xFFD4AF37);
    const darkBg = Color(0xFF0F0F1A);
    const cardBg = Color(0xFF1A1A2E);
    const surfaceDark = Color(0xFF12121F);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBg,
      colorScheme: const ColorScheme.dark(
        primary: primaryPurple,
        secondary: accentGold,
        surface: surfaceDark,
        background: darkBg,
        onPrimary: Colors.white,
        onSecondary: Colors.black,
        onSurface: Colors.white,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: darkBg,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      cardTheme: CardTheme(
        color: cardBg,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryPurple,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardBg,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        hintStyle: TextStyle(color: Colors.grey[400]),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),
      textTheme: const TextTheme(
        bodyMedium: TextStyle(color: Colors.white70),
        titleLarge: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    DiscoverScreen(),
    LiveScreen(),
    BookingsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          backgroundColor: Colors.transparent,
          selectedItemColor: const Color(0xFFD4AF37),
          unselectedItemColor: Colors.white54,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.explore_outlined),
              activeIcon: Icon(Icons.explore),
              label: 'Discover',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.live_tv_outlined),
              activeIcon: Icon(Icons.live_tv),
              label: 'Live',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today_outlined),
              activeIcon: Icon(Icons.calendar_today),
              label: 'Bookings',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== DISCOVER SCREEN ====================
class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  String searchQuery = '';
  String selectedCategory = 'All';

  final List<String> categories = [
    'All', 'Vedic', 'Tarot', 'Kundli', 'Numerology', 'Vastu', 'Palmistry'
  ];

  final List<Astrologer> astrologers = [
    Astrologer(
      id: 1,
      name: 'Pandit Rajesh Sharma',
      avatar: '👳‍♂️',
      specialties: ['Vedic', 'Kundli'],
      rating: 4.9,
      reviews: 1240,
      experience: 14,
      chatRate: 25,
      callRate: 35,
      videoRate: 55,
      isOnline: true,
      bio: 'Expert in Vedic astrology with 14+ years experience. Specializes in marriage and career predictions.',
      languages: ['Hindi', 'English'],
    ),
    Astrologer(
      id: 2,
      name: 'Acharya Meera Devi',
      avatar: '🧕',
      specialties: ['Tarot', 'Vedic'],
      rating: 4.8,
      reviews: 892,
      experience: 11,
      chatRate: 20,
      callRate: 30,
      videoRate: 48,
      isOnline: true,
      bio: 'Renowned Tarot reader and Vedic astrologer. Helping thousands find clarity in love and life.',
      languages: ['English', 'Hindi', 'Marathi'],
    ),
    Astrologer(
      id: 3,
      name: 'Dr. Vikram Rao',
      avatar: '👨‍⚕️',
      specialties: ['Numerology', 'Vedic'],
      rating: 4.7,
      reviews: 673,
      experience: 9,
      chatRate: 18,
      callRate: 28,
      videoRate: 45,
      isOnline: false,
      bio: 'Numerologist and Vedic scholar. Accurate predictions for business and personal growth.',
      languages: ['Hindi', 'English'],
    ),
    Astrologer(
      id: 4,
      name: 'Maa Anjali',
      avatar: '🙏',
      specialties: ['Vastu', 'Palmistry'],
      rating: 4.9,
      reviews: 1156,
      experience: 18,
      chatRate: 22,
      callRate: 32,
      videoRate: 50,
      isOnline: true,
      bio: 'Vastu expert and Palm reader with 18 years of experience. Brings harmony to homes and lives.',
      languages: ['Hindi', 'English', 'Gujarati'],
    ),
    Astrologer(
      id: 5,
      name: 'Guru Arjun Singh',
      avatar: '🧔',
      specialties: ['Vedic', 'Kundli'],
      rating: 4.6,
      reviews: 548,
      experience: 7,
      chatRate: 15,
      callRate: 25,
      videoRate: 40,
      isOnline: true,
      bio: 'Young and dynamic Vedic astrologer. Specializes in horoscope matching and remedies.',
      languages: ['Hindi', 'English'],
    ),
  ];

  List<Astrologer> get filteredAstrologers {
    return astrologers.where((astro) {
      final matchesSearch = astro.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          astro.specialties.any((s) => s.toLowerCase().contains(searchQuery.toLowerCase()));
      
      final matchesCategory = selectedCategory == 'All' ||
          astro.specialties.contains(selectedCategory);
      
      return matchesSearch && matchesCategory;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: const Color(0xFFD4AF37),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text('✨', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(width: 10),
            const Text('AstroConnect'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_balance_wallet_outlined),
            onPressed: () {
              _showWalletDialog(context);
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Namaste, Priya 👋',
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Find clarity in the stars today',
                    style: TextStyle(color: Colors.white70, fontSize: 15),
                  ),
                ],
              ),
            ),

            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: TextField(
                onChanged: (value) {
                  setState(() => searchQuery = value);
                },
                decoration: InputDecoration(
                  hintText: 'Search astrologers or specialties...',
                  prefixIcon: const Icon(Icons.search, color: Colors.white70),
                  suffixIcon: searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () => setState(() => searchQuery = ''),
                        )
                      : null,
                ),
              ),
            ),

            // Categories
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Categories', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 38,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        final cat = categories[index];
                        final isSelected = selectedCategory == cat;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(cat),
                            selected: isSelected,
                            onSelected: (_) {
                              setState(() => selectedCategory = cat);
                            },
                            selectedColor: const Color(0xFFD4AF37),
                            backgroundColor: const Color(0xFF1A1A2E),
                            labelStyle: TextStyle(
                              color: isSelected ? Colors.black : Colors.white,
                              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // Live Now Section
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('🔴 Live Now', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  TextButton(
                    onPressed: () {
                      // Navigate to Live tab
                      final navState = context.findAncestorStateOfType<_MainNavigationState>();
                      if (navState != null) navState.setState(() => navState._currentIndex = 1);
                    },
                    child: const Text('See all', style: TextStyle(color: Color(0xFFD4AF37))),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 140,
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                itemBuilder: (context, index) {
                  final liveAstros = astrologers.where((a) => a.isOnline).toList();
                  if (index >= liveAstros.length) return const SizedBox.shrink();
                  final astro = liveAstros[index];
                  return _buildLiveCard(context, astro);
                },
              ),
            ),

            const SizedBox(height: 24),

            // All Astrologers / Recommended
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    searchQuery.isEmpty && selectedCategory == 'All' 
                        ? 'Recommended for you' 
                        : 'Matching Astrologers (${filteredAstrologers.length})',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  if (searchQuery.isEmpty && selectedCategory == 'All')
                    TextButton(
                      onPressed: () {},
                      child: const Text('View all', style: TextStyle(color: Color(0xFFD4AF37))),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Astrologer Cards
            ...filteredAstrologers.map((astro) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: _buildAstrologerCard(context, astro),
            )),

            if (filteredAstrologers.isEmpty)
              const Padding(
                padding: EdgeInsets.all(40),
                child: Center(
                  child: Column(
                    children: [
                      Icon(Icons.search_off, size: 48, color: Colors.white30),
                      SizedBox(height: 12),
                      Text('No astrologers found', style: TextStyle(color: Colors.white54)),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLiveCard(BuildContext context, Astrologer astro) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => LiveViewerScreen(astrologer: astro)),
        );
      },
      child: Container(
        width: 130,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.red.withOpacity(0.3)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: const Color(0xFF6A1B9A).withOpacity(0.3),
                    child: Text(astro.avatar, style: const TextStyle(fontSize: 28)),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text('LIVE', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.white)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                astro.name.split(' ').first,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                '${astro.specialties.first} • ${astro.rating}★',
                style: TextStyle(fontSize: 11, color: Colors.white70),
              ),
              const Spacer(),
              Row(
                children: [
                  const Icon(Icons.visibility, size: 12, color: Colors.redAccent),
                  const SizedBox(width: 4),
                  Text('${(1200 + astro.id * 80)}', style: const TextStyle(fontSize: 11, color: Colors.redAccent)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAstrologerCard(BuildContext context, Astrologer astro) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _showAstrologerProfile(context, astro),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar
              Stack(
                children: [
                  Container(
                    width: 68,
                    height: 68,
                    decoration: BoxDecoration(
                      color: const Color(0xFF6A1B9A).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: Text(astro.avatar, style: const TextStyle(fontSize: 32)),
                    ),
                  ),
                  if (astro.isOnline)
                    Positioned(
                      bottom: 4,
                      right: 4,
                      child: Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          border: Border.all(color: const Color(0xFF1A1A2E), width: 2),
                          borderRadius: BorderRadius.circular(7),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 16),

              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            astro.name,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                            maxLines: 1,
                          ),
                        ),
                        if (astro.isOnline)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.green.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Text(
                              'Online',
                              style: TextStyle(fontSize: 10, color: Colors.green, fontWeight: FontWeight.w600),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),

                    // Specialties
                    Wrap(
                      spacing: 6,
                      children: astro.specialties.map((spec) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFF6A1B9A).withOpacity(0.15),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          spec,
                          style: const TextStyle(fontSize: 11, color: Color(0xFFD4AF37)),
                        ),
                      )).toList(),
                    ),

                    const SizedBox(height: 8),

                    // Rating and Experience
                    Row(
                      children: [
                        // Stars
                        Row(
                          children: List.generate(5, (i) {
                            return Icon(
                              i < astro.rating.floor() 
                                  ? Icons.star 
                                  : (i < astro.rating ? Icons.star_half : Icons.star_border),
                              color: const Color(0xFFD4AF37),
                              size: 15,
                            );
                          }),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${astro.rating} (${_formatReviews(astro.reviews)})',
                          style: const TextStyle(fontSize: 12, color: Colors.white70),
                        ),
                        const Spacer(),
                        Text('${astro.experience} yrs', style: const TextStyle(fontSize: 12, color: Colors.white70)),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // Rates
                    Row(
                      children: [
                        _buildRateChip('Chat', '₹${astro.chatRate}/min'),
                        const SizedBox(width: 8),
                        _buildRateChip('Call', '₹${astro.callRate}/min'),
                        const SizedBox(width: 8),
                        _buildRateChip('Video', '₹${astro.videoRate}/min'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatReviews(int count) {
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}k';
    return count.toString();
  }

  Widget _buildRateChip(String label, String price) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        '$label • $price',
        style: const TextStyle(fontSize: 10, color: Colors.white70),
      ),
    );
  }

  void _showAstrologerProfile(BuildContext context, Astrologer astro) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _AstrologerProfileSheet(astro: astro),
    );
  }

  void _showWalletDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        title: const Text('My Wallet'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Current Balance', style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 8),
            const Text('₹2,450', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFFD4AF37))),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.add),
              label: const Text('Add Money'),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== ASTROLOGER PROFILE SHEET ====================
class _AstrologerProfileSheet extends StatelessWidget {
  final Astrologer astro;

  const _AstrologerProfileSheet({required this.astro});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1A1A2E),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Header
          Row(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFF6A1B9A).withOpacity(0.25),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(child: Text(astro.avatar, style: const TextStyle(fontSize: 42))),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(astro.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        ),
                        if (astro.isOnline)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.green.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.circle, color: Colors.green, size: 10),
                                SizedBox(width: 4),
                                Text('Online', style: TextStyle(color: Colors.green, fontSize: 12, fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text('${astro.experience} years experience', style: const TextStyle(color: Colors.white70)),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        ...List.generate(5, (i) => Icon(
                          i < astro.rating.floor() ? Icons.star : Icons.star_border,
                          color: const Color(0xFFD4AF37),
                          size: 18,
                        )),
                        const SizedBox(width: 6),
                        Text('${astro.rating} (${astro.reviews} reviews)', style: const TextStyle(fontSize: 13)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Specialties
          const Text('Specialties', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: astro.specialties.map((s) => Chip(
              label: Text(s),
              backgroundColor: const Color(0xFF6A1B9A).withOpacity(0.2),
              labelStyle: const TextStyle(color: Color(0xFFD4AF37)),
            )).toList(),
          ),

          const SizedBox(height: 16),

          // Bio
          const Text('About', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
          const SizedBox(height: 6),
          Text(astro.bio, style: const TextStyle(color: Colors.white70, height: 1.4)),

          const SizedBox(height: 16),

          // Languages
          Row(
            children: [
              const Icon(Icons.language, size: 18, color: Colors.white70),
              const SizedBox(width: 8),
              Text('Speaks: ${astro.languages.join(', ')}', style: const TextStyle(color: Colors.white70)),
            ],
          ),

          const SizedBox(height: 24),

          // Connect Buttons
          const Text('Connect Now', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: _connectButton(
                  context,
                  icon: Icons.chat_bubble_outline,
                  label: 'Chat',
                  price: '₹${astro.chatRate}/min',
                  color: const Color(0xFF6A1B9A),
                  onPressed: () {
                    Navigator.pop(context);
                    _startChat(context, astro);
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _connectButton(
                  context,
                  icon: Icons.call,
                  label: 'Audio Call',
                  price: '₹${astro.callRate}/min',
                  color: const Color(0xFF00897B),
                  onPressed: () {
                    Navigator.pop(context);
                    _startCall(context, astro, isVideo: false);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: _connectButton(
              context,
              icon: Icons.videocam,
              label: 'Video Call',
              price: '₹${astro.videoRate}/min',
              color: const Color(0xFF5C6BC0),
              onPressed: () {
                Navigator.pop(context);
                _startCall(context, astro, isVideo: true);
              },
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _connectButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String price,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          Text(price, style: const TextStyle(fontSize: 11, color: Colors.white70)),
        ],
      ),
    );
  }

  void _startChat(BuildContext context, Astrologer astro) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ChatScreen(astrologer: astro)),
    );
  }

  void _startCall(BuildContext context, Astrologer astro, {required bool isVideo}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CallScreen(astrologer: astro, isVideo: isVideo),
      ),
    );
  }
}

// ==================== LIVE SCREEN ====================
class LiveScreen extends StatelessWidget {
  const LiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final liveAstros = [
      Astrologer(id: 1, name: 'Pandit Rajesh Sharma', avatar: '👳‍♂️', specialties: ['Vedic'], rating: 4.9, reviews: 1240, experience: 14, chatRate: 25, callRate: 35, videoRate: 55, isOnline: true, bio: '', languages: []),
      Astrologer(id: 2, name: 'Acharya Meera Devi', avatar: '🧕', specialties: ['Tarot'], rating: 4.8, reviews: 892, experience: 11, chatRate: 20, callRate: 30, videoRate: 48, isOnline: true, bio: '', languages: []),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Live Astrologers')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: liveAstros.length,
          itemBuilder: (context, index) {
            final astro = liveAstros[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: Stack(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: const Color(0xFF6A1B9A).withOpacity(0.2),
                      child: Text(astro.avatar, style: const TextStyle(fontSize: 28)),
                    ),
                    const Positioned(
                      bottom: 2,
                      right: 2,
                      child: CircleAvatar(
                        radius: 10,
                        backgroundColor: Colors.red,
                        child: Text('LIVE', style: TextStyle(fontSize: 8, color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
                title: Text(astro.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${astro.specialties.join(', ')} • ${astro.rating}★'),
                    const SizedBox(height: 4),
                    const Row(
                      children: [
                        Icon(Icons.visibility, size: 14, color: Colors.redAccent),
                        SizedBox(width: 4),
                        Text('1.4k watching', style: TextStyle(color: Colors.redAccent)),
                      ],
                    ),
                  ],
                ),
                trailing: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => LiveViewerScreen(astrologer: astro)),
                    );
                  },
                  child: const Text('Join'),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ==================== LIVE VIEWER SCREEN ====================
class LiveViewerScreen extends StatefulWidget {
  final Astrologer astrologer;

  const LiveViewerScreen({super.key, required this.astrologer});

  @override
  State<LiveViewerScreen> createState() => _LiveViewerScreenState();
}

class _LiveViewerScreenState extends State<LiveViewerScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<String> messages = [
    'User123: Namaste Guruji 🙏',
    'Priya: Very accurate prediction!',
    'Rahul: Thank you for the guidance',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: const Color(0xFF6A1B9A).withOpacity(0.3),
              child: Text(widget.astrologer.avatar, style: const TextStyle(fontSize: 16)),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.astrologer.name, style: const TextStyle(fontSize: 16)),
                const Text('LIVE • 2.1k viewers', style: TextStyle(fontSize: 11, color: Colors.redAccent)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.gift),
            onPressed: () => _showGiftDialog(context),
          ),
        ],
      ),
      body: Column(
        children: [
          // Video Area
          Expanded(
            child: Container(
              color: const Color(0xFF0F0F1A),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.videocam, size: 80, color: Colors.white24),
                    const SizedBox(height: 16),
                    Text(
                      'Live stream with\n${widget.astrologer.name}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white54, fontSize: 18),
                    ),
                    const SizedBox(height: 30),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.circle, color: Colors.red, size: 12),
                          SizedBox(width: 8),
                          Text('LIVE', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Chat
          Container(
            height: 260,
            color: const Color(0xFF12121F),
            child: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          messages[index],
                          style: const TextStyle(color: Colors.white, fontSize: 14),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _messageController,
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(
                            hintText: 'Send a message...',
                            hintStyle: TextStyle(color: Colors.white54),
                            filled: true,
                            fillColor: Color(0xFF1A1A2E),
                          ),
                          onSubmitted: (_) => _sendMessage(),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.send, color: Color(0xFFD4AF37)),
                        onPressed: _sendMessage,
                      ),
                      IconButton(
                        icon: const Icon(Icons.card_giftcard, color: Colors.amber),
                        onPressed: () => _showGiftDialog(context),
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

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;
    setState(() {
      messages.add('You: ${_messageController.text.trim()}');
      _messageController.clear();
    });
  }

  void _showGiftDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        title: const Text('Send a Gift'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _giftOption('🌟 Star', '₹50'),
            _giftOption('🌙 Moon', '₹100'),
            _giftOption('✨ Sparkle', '₹250'),
            _giftOption('💎 Diamond', '₹500'),
          ],
        ),
      ),
    );
  }

  Widget _giftOption(String emoji, String price) {
    return ListTile(
      leading: Text(emoji, style: const TextStyle(fontSize: 24)),
      title: Text(price),
      onTap: () {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Thank you! $emoji sent to ${widget.astrologer.name}')),
        );
      },
    );
  }
}

// ==================== CHAT SCREEN ====================
class ChatScreen extends StatefulWidget {
  final Astrologer astrologer;

  const ChatScreen({super.key, required this.astrologer});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<String> chatMessages = [
    'Pandit Rajesh: Namaste! How can I help you today?',
    'You: I want to know about my career.',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text(widget.astrologer.avatar),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.astrologer.name, style: const TextStyle(fontSize: 16)),
                const Text('Online • ₹25/min', style: TextStyle(fontSize: 11, color: Colors.green)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.call),
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => CallScreen(astrologer: widget.astrologer, isVideo: false)),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: chatMessages.length,
              itemBuilder: (context, index) {
                final isMe = chatMessages[index].startsWith('You:');
                return Align(
                  alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: isMe ? const Color(0xFF6A1B9A) : const Color(0xFF1A1A2E),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Text(
                      chatMessages[index].replaceFirst(isMe ? 'You: ' : '${widget.astrologer.name.split(' ').first}: ', ''),
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(hintText: 'Type your message...'),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Color(0xFFD4AF37)),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return;
    setState(() {
      chatMessages.add('You: ${_controller.text.trim()}');
      _controller.clear();
    });
  }
}

// ==================== CALL SCREEN ====================
class CallScreen extends StatelessWidget {
  final Astrologer astrologer;
  final bool isVideo;

  const CallScreen({super.key, required this.astrologer, required this.isVideo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text('${isVideo ? "Video" : "Audio"} Call with ${astrologer.name.split(' ').first}'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 70,
              backgroundColor: const Color(0xFF6A1B9A).withOpacity(0.3),
              child: Text(astrologer.avatar, style: const TextStyle(fontSize: 56)),
            ),
            const SizedBox(height: 24),
            Text(astrologer.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(
              isVideo ? 'Video Call • ₹${astrologer.videoRate}/min' : 'Audio Call • ₹${astrologer.callRate}/min',
              style: const TextStyle(color: Colors.green, fontSize: 15),
            ),
            const SizedBox(height: 40),
            if (isVideo)
              Container(
                width: 280,
                height: 180,
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Text('Your camera preview', style: TextStyle(color: Colors.white54)),
                ),
              ),
            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _callActionButton(Icons.mic_off, 'Mute'),
                const SizedBox(width: 30),
                _callActionButton(Icons.call_end, 'End', isEnd: true, onTap: () => Navigator.pop(context)),
                const SizedBox(width: 30),
                if (isVideo) _callActionButton(Icons.switch_camera, 'Flip'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _callActionButton(IconData icon, String label, {bool isEnd = false, VoidCallback? onTap}) {
    return Column(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: isEnd ? Colors.red : const Color(0xFF1A1A2E),
          child: Icon(icon, color: Colors.white, size: 26),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }
}

// ==================== BOOKINGS SCREEN ====================
class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Bookings')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            _bookingCard(
              name: 'Acharya Meera Devi',
              avatar: '🧕',
              time: 'Today, 7:30 PM',
              type: 'Video Call',
              status: 'Upcoming',
              price: '₹240',
            ),
            _bookingCard(
              name: 'Pandit Rajesh Sharma',
              avatar: '👳‍♂️',
              time: 'Yesterday',
              type: 'Chat',
              status: 'Completed',
              price: '₹125',
            ),
            const SizedBox(height: 30),
            Center(
              child: Text(
                'No more bookings',
                style: TextStyle(color: Colors.white.withOpacity(0.4)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bookingCard({
    required String name,
    required String avatar,
    required String time,
    required String type,
    required String status,
    required String price,
  }) {
    final isUpcoming = status == 'Upcoming';
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Text(avatar, style: const TextStyle(fontSize: 30)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text('$time • $type', style: const TextStyle(color: Colors.white70, fontSize: 13)),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    color: isUpcoming ? Colors.blue.withOpacity(0.2) : Colors.green.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: isUpcoming ? Colors.blue : Colors.green,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(price, style: const TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.w600)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== PROFILE SCREEN ====================
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Color(0xFF6A1B9A),
              child: Text('👩', style: TextStyle(fontSize: 48)),
            ),
            const SizedBox(height: 16),
            const Text('Priya Sharma', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Text('Mumbai, Maharashtra', style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 30),

            _profileMenuItem(Icons.person, 'Edit Profile'),
            _profileMenuItem(Icons.history, 'Consultation History'),
            _profileMenuItem(Icons.favorite_border, 'Saved Astrologers'),
            _profileMenuItem(Icons.payment, 'Payment Methods'),
            _profileMenuItem(Icons.help_outline, 'Help & Support'),
            _profileMenuItem(Icons.settings, 'Settings'),

            const SizedBox(height: 40),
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

  Widget _profileMenuItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.white70),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right, color: Colors.white54),
      onTap: () {},
    );
  }
}

// ==================== DATA MODEL ====================
class Astrologer {
  final int id;
  final String name;
  final String avatar;
  final List<String> specialties;
  final double rating;
  final int reviews;
  final int experience;
  final int chatRate;
  final int callRate;
  final int videoRate;
  final bool isOnline;
  final String bio;
  final List<String> languages;

  Astrologer({
    required this.id,
    required this.name,
    required this.avatar,
    required this.specialties,
    required this.rating,
    required this.reviews,
    required this.experience,
    required this.chatRate,
    required this.callRate,
    required this.videoRate,
    required this.isOnline,
    required this.bio,
    required this.languages,
  });
}
