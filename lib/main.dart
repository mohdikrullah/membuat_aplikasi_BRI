import 'package:flutter/material.dart';

void main() {
  runApp(const BrimoApp());
}

class BrimoApp extends StatelessWidget {
  const BrimoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BRImo Clone',
      theme: ThemeData(
        primaryColor: const Color(0xFF00529C), // BRI Blue
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Stack(
            children: [
              // Scrollable Background Header
              Container(
                height: 250,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF00529C), // Darker BRI Blue
                      Color(0xFF0075C9), // Lighter BRI Blue
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
              ),
              
              // Content
              Column(
                children: [
                  _buildHeader(),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 20.0),
                    child: Column(
                      children: [
                        _buildAccountCard(),
                        const SizedBox(height: 30), // Increased spacing between Account Card and Menu Grid
                        _buildMenuGrid(),
                        const SizedBox(height: 30), // Increased spacing between Menu grid and Promo
                        _buildPromoSection(),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 20,
                  child: Icon(Icons.person, color: Colors.grey),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Selamat Datang,',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                      Text(
                        'MOH DIKRULLAH',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Row(
            children: const [
              Icon(Icons.notifications_none, color: Colors.white),
              SizedBox(width: 15),
              Icon(Icons.help_outline, color: Colors.white),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildAccountCard() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(40), // Slightly darker shadow for more pop
            blurRadius: 15, // Higher blur radius for a 'softer' deeper shadow
            spreadRadius: 4, // Larger spread
            offset: const Offset(0, 8), // Pushed lower on the Y-axis
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'BritAma',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Icon(Icons.more_vert),
            ],
          ),
          const SizedBox(height: 5),
          const Text(
            '1234-01-123456-50-1',
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
          const SizedBox(height: 15),
          const Text(
            'Saldo Rekening',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
          Row(
            children: const [
              Text(
                'Rp ',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Color(0xFF00529C),
                ),
              ),
              Text(
                '10.000.000',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
              SizedBox(width: 10),
              Icon(Icons.visibility_off, size: 18, color: Colors.grey),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMenuGrid() {
    final List<Map<String, dynamic>> menuItems = [
      {'icon': Icons.sync_alt, 'label': 'Transfer', 'color': Colors.blue},
      {'icon': Icons.account_balance_wallet, 'label': 'BRIVA', 'color': Colors.blue},
      {'icon': Icons.electrical_services, 'label': 'Listrik', 'color': Colors.orange},
      {'icon': Icons.phone_android, 'label': 'Pulsa/Data', 'color': Colors.red},
      {'icon': Icons.credit_card, 'label': 'E-Wallet', 'color': Colors.purple},
      {'icon': Icons.receipt_long, 'label': 'Tagihan', 'color': Colors.green},
      {'icon': Icons.train, 'label': 'KAI', 'color': Colors.orangeAccent},
      {'icon': Icons.more_horiz, 'label': 'Lainnya', 'color': Colors.grey},
    ];

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        childAspectRatio: 0.8,
        crossAxisSpacing: 10,
        mainAxisSpacing: 15,
      ),
      itemCount: menuItems.length,
      itemBuilder: (context, index) {
        return Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: (menuItems[index]['color'] as Color).withAlpha(26),
                shape: BoxShape.circle,
              ),
              child: Icon(
                menuItems[index]['icon'],
                color: menuItems[index]['color'],
                size: 28,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              menuItems[index]['label'],
              style: const TextStyle(fontSize: 12),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        );
      },
    );
  }

  Widget _buildPromoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Info & Promo Spesial',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              'Lihat Semua',
              style: TextStyle(color: const Color(0xFF00529C), fontSize: 14),
            ),
          ],
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 3,
            itemBuilder: (context, index) {
              return Container(
                width: 250,
                margin: const EdgeInsets.only(right: 15),
                decoration: BoxDecoration(
                  color: Colors.blue[100 * (index % 4 + 1)],
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: Text(
                    'Promo Banner ${index + 1}',
                    style: TextStyle(
                      color: Colors.blue[900],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 30),
      ],
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFF00529C),
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Mutasi'),
        BottomNavigationBarItem(icon: Icon(Icons.qr_code_scanner), label: 'QRIS'),
        BottomNavigationBarItem(icon: Icon(Icons.email_outlined), label: 'Pesan'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Akun'),
      ],
    );
  }
}
