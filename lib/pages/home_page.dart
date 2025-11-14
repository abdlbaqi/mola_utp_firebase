import 'package:flutter/material.dart';
import 'package:utp/pages/riwayat_pesanan.dart' as riwayat;
import 'package:utp/pages/promo.dart' as promo;
import 'package:utp/pages/profile_page.dart' as profile;

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  // Data untuk film dengan path gambar lokal
  final List<Map<String, dynamic>> advanceTickets = [
    {
      'image': 'assets/poster1.jpeg',
      'duration': '1h 46m',
    },
    {
      'image': 'assets/poster2.jpeg',
      'duration': '2h 15m',
    },
    {
      'image': 'assets/poster3.jpeg',
      'duration': '1h 58m',
    },
  ];

  final List<Map<String, dynamic>> comingSoonMovies = [
    {
      'image': 'assets/poster1.jpeg',
      'title': 'ANDAI IBU TIDAK MENIKAH DENGAN AYAH',
      'date': 'Tayang: 21 Okt'
    },
    {
      'image': 'assets/poster2.jpeg',
      'title': 'F1',
      'date': 'Tayang: 22 Okt'
    },
    {
      'image': 'assets/poster3.jpeg',
      'title': 'VAGABOND',
      'date': 'Tayang: 22 Okt'
    },
    {
      'image': 'assets/poster4.jpeg',
      'title': 'DUNC',
      'date': 'Tayang: 23 Okt'
    },
  ];

  void _onBottomNavTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
    
    Widget destination;
    switch (index) {
      case 0:
        return; // Sudah di Home
      case 1:
        destination = const riwayat.RiwayatPesanan();
        break;
      case 2:
        destination = const promo.PromoPage();
        break;
      case 3:
        destination = const profile.ProfilePage();
        break;
      default:
        return;
    }
    
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => destination),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1A1A),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 15),
              _buildPromoBanner(),
              const SizedBox(height: 25),
              _buildMenuIcons(),
              const SizedBox(height: 30),
              _buildLagiTayangSection(),
              const SizedBox(height: 15),
              _buildAdvanceTicketSection(),
              const SizedBox(height: 30),
              _buildBentarLagiSection(),
              const SizedBox(height: 15),
              _buildNowPlayingMovies(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'm·tix',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A2A2A),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.location_on, color: Colors.white, size: 18),
                    SizedBox(width: 5),
                    Text(
                      'LAMPUNG',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 15),
              const Icon(Icons.search, color: Colors.white, size: 28),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPromoBanner() {
    return Container(
      width: double.infinity,
      height: 160,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.zero,
        gradient: LinearGradient(
          colors: [Color(0xFF6B1E3F), Color(0xFF8B2E5F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'XXI',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Flexible(
                  child: RichText(
                    overflow: TextOverflow.clip,
                    text: const TextSpan(
                      style: TextStyle(fontSize: 12, height: 1.2),
                      children: [
                        TextSpan(
                          text: 'Beli tiket nonton + jajan ',
                          style: TextStyle(color: Colors.white),
                        ),
                        TextSpan(
                          text: '(BUNDLING)\n',
                          style: TextStyle(
                            color: Color(0xFFFFD700),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(
                          text: 'di ',
                          style: TextStyle(color: Colors.white),
                        ),
                        TextSpan(
                          text: 'm·tix\n',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(
                          text: 'bisa bebas biaya admin',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(
                          text: ', loh!',
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD4AF37),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'KLIK DI SINI',
                    style: TextStyle(
                      color: Color(0xFF5A1E3F),
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 10,
            right: 15,
            child: const Text('😍', style: TextStyle(fontSize: 28)),
          ),
          Positioned(
            bottom: 40,
            right: 45,
            child: const Text('🍿', style: TextStyle(fontSize: 22)),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuIcons() {
    final menus = [
      {'icon': Icons.movie, 'label': 'Bioskop', 'color': Color(0xFFFFAA00)},
      {'icon': Icons.local_movies, 'label': 'Film', 'color': Color(0xFF00D9E1)},
      {'icon': Icons.restaurant, 'label': 'm.food', 'color': Color(0xFFFF5722)},
      {'icon': Icons.chair, 'label': 'Sewa\nTempat', 'color': Color(0xFF00BCD4)},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: menus.map((menu) {
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                children: [
                  Container(
                    width: 65,
                    height: 65,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A2A2A),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: (menu['color'] as Color).withOpacity(0.5),
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      menu['icon'] as IconData,
                      color: menu['color'] as Color,
                      size: 32,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    menu['label'] as String,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildLagiTayangSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Flexible(
            child: Text(
              'Lagi tayang',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Color(0xFF00D9E1), width: 1.5),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text(
                  'Lihat semua',
                  style: TextStyle(color: Color(0xFF00D9E1), fontSize: 12),
                ),
                SizedBox(width: 4),
                Icon(Icons.arrow_forward_ios, color: Color(0xFF00D9E1), size: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdvanceTicketSection() {
    return SizedBox(
      height: 320,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: advanceTickets.length,
        itemBuilder: (context, index) {
          return _buildAdvanceTicketCard(advanceTickets[index]);
        },
      ),
    );
  }

  Widget _buildAdvanceTicketCard(Map<String, dynamic> movie) {
    return Container(
      width: 230,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xFF1A2A2A),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              movie['image'],
              width: 230,
              height: 320,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: const Color(0xFF2A3A3A),
                  width: 230,
                  height: 320,
                  child: const Icon(
                    Icons.movie,
                    size: 80,
                    color: Color(0xFF3A4A4A),
                  ),
                );
              },
            ),
          ),
          Positioned(
            top: 8,
            left: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF00D9E1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Advance ticket sales',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 10,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 8,
            left: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                movie['duration'],
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBentarLagiSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Flexible(
            child: Text(
              'Bentar lagi tayang',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Color(0xFF00D9E1), width: 1.5),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text(
                  'Lihat semua',
                  style: TextStyle(color: Color(0xFF00D9E1), fontSize: 12),
                ),
                SizedBox(width: 4),
                Icon(Icons.arrow_forward_ios, color: Color(0xFF00D9E1), size: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNowPlayingMovies() {
    return SizedBox(
      height: 220,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemCount: comingSoonMovies.length,
        itemBuilder: (context, index) {
          return _buildMovieCard(comingSoonMovies[index]);
        },
      ),
    );
  }

  Widget _buildMovieCard(Map<String, dynamic> movie) {
    return Container(
      width: 130,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              movie['image'],
              height: 170,
              width: 130,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 170,
                  width: 130,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: const Color(0xFF2A3A3A),
                  ),
                  child: const Icon(
                    Icons.movie_filter,
                    size: 50,
                    color: Color(0xFF3A4A4A),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 6),
          Text(
            movie['title'],
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            movie['date'],
            style: const TextStyle(
              color: Color(0xFF00D9E1),
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0F1F1F),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onBottomNavTap,
        backgroundColor: Colors.transparent,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF00D9E1),
        unselectedItemColor: Colors.grey,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        elevation: 0,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt),
            label: 'Pesanan Saya',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_offer),
            label: 'Promo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'm.tix Saya',
          ),
        ],
      ),
    );
  }
}

// Placeholder classes untuk navigasi
class RiwayatPesanan extends StatelessWidget {
  const RiwayatPesanan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1A1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F1F1F),
        title: const Text('Riwayat Pesanan'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: const Center(
        child: Text('Riwayat Pesanan Page', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}

class PromoPage extends StatelessWidget {
  const PromoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1A1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F1F1F),
        title: const Text('Promo'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: const Center(
        child: Text('Promo Page', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1A1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F1F1F),
        title: const Text('m.tix Saya'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: const Center(
        child: Text('Profile Page', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}