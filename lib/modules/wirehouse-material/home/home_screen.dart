import 'package:flutter/material.dart';

class HomeScreenWH extends StatefulWidget {
  const HomeScreenWH({super.key});

  @override
  State<HomeScreenWH> createState() => _HomeScreenWHState();
}

class _HomeScreenWHState extends State<HomeScreenWH> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomeTab(),
    Placeholder(), // Bon di-handle manual (BottomSheet)
    StockTab(),
    ProfileTab(),
  ];

  void _onItemTapped(int index) {
    if (index == 1) {
      // Saat ikon Bon ditekan → tampilkan modal bottom sheet
      _showBonOptions(context);
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  void _showBonOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Wrap(
            children: [
              const Center(
                child: Text(
                  "Pilih Jenis Bon",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 15),
              ListTile(
                leading: const Icon(Icons.assignment, color: Colors.blue),
                title: const Text("Bon Reguler"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const BonRegulerScreen()),
                  );
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.assignment_turned_in,
                  color: Colors.green,
                ),
                title: const Text("Bon Sample"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const BonSampleScreen()),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        iconSize: 30,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'Bon'),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2),
            label: 'Stock',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

//
// =================== TAB: HOME ===================
//
class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> menuItems = [
      {'title': 'Waiting List', 'screen': const WaitingListScreen()},
      {'title': 'Return Produk', 'screen': const ReturnProdukScreen()},
      {'title': 'History Transaksi', 'screen': const HistoryTransaksiScreen()},
      {'title': 'Search Area', 'screen': const SearchAreaScreen()},
      {'title': 'Flow Process', 'screen': const FlowProcessScreen()},
      {'title': 'Layout', 'screen': const LayoutScreen()},
      {'title': 'Label and Standard', 'screen': const LabelStandardScreen()},
    ];

    final List<Color> boxColors = [
      const Color.fromARGB(255, 230, 69, 221),
      const Color.fromARGB(255, 26, 152, 255),
      const Color.fromARGB(255, 0, 0, 0),
      const Color.fromARGB(255, 255, 103, 33),
      const Color.fromARGB(255, 16, 192, 0),
      const Color.fromARGB(255, 255, 206, 44),
      const Color.fromARGB(255, 255, 0, 0),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Warehouse Material',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: GridView.builder(
          itemCount: menuItems.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 2,
          ),
          itemBuilder: (context, index) {
            final item = menuItems[index];
            final color = boxColors[index % boxColors.length];

            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => item['screen'] as Widget),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Text(
                  item['title'] as String,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

//
// =================== TAB: STOCK ===================
//
class StockTab extends StatelessWidget {
  const StockTab({super.key});

  @override
  Widget build(BuildContext context) {
    final stockList = ['Kain', 'Benang', 'Tinta', 'Karton', 'Label'];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Stok'),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: stockList.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) => ListTile(
          title: Text(stockList[index]),
          trailing: const Icon(Icons.inventory),
        ),
      ),
    );
  }
}

//
// =================== TAB: PROFILE ===================
//
class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
        backgroundColor: Colors.blueAccent,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/images/profile.png'),
            ),
            SizedBox(height: 16),
            Text(
              'Muhammad Muslim',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text('Admin Warehouse'),
          ],
        ),
      ),
    );
  }
}

//
// =================== BON REGULER SCREEN ===================
//
class BonRegulerScreen extends StatelessWidget {
  const BonRegulerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = ['Karton', 'Plastik', 'Dus Besar', 'Label'];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bon Reguler'),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        itemBuilder: (context, index) => Card(
          child: ListTile(
            leading: const Icon(Icons.assignment, color: Colors.blue),
            title: Text(items[index]),
            trailing: const Text('10 pcs'),
          ),
        ),
      ),
    );
  }
}

//
// =================== BON SAMPLE SCREEN ===================
//
class BonSampleScreen extends StatelessWidget {
  const BonSampleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final samples = ['Sampel Botol', 'Sampel Kain', 'Sampel Kardus'];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bon Sample'),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: samples.length,
        itemBuilder: (context, index) => Card(
          child: ListTile(
            leading: const Icon(
              Icons.assignment_turned_in,
              color: Colors.green,
            ),
            title: Text(samples[index]),
            trailing: const Text('3 pcs'),
          ),
        ),
      ),
    );
  }
}

//
// =================== SCREEN PLACEHOLDERS ===================
//
class WaitingListScreen extends StatelessWidget {
  const WaitingListScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      _buildPlaceholder(context, 'Waiting List');
}

class ReturnProdukScreen extends StatelessWidget {
  const ReturnProdukScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      _buildPlaceholder(context, 'Return Produk');
}

class HistoryTransaksiScreen extends StatelessWidget {
  const HistoryTransaksiScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      _buildPlaceholder(context, 'History Transaksi');
}

class SearchAreaScreen extends StatelessWidget {
  const SearchAreaScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      _buildPlaceholder(context, 'Search Area');
}

class FlowProcessScreen extends StatelessWidget {
  const FlowProcessScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      _buildPlaceholder(context, 'Flow Process');
}

class LayoutScreen extends StatelessWidget {
  const LayoutScreen({super.key});
  @override
  Widget build(BuildContext context) => _buildPlaceholder(context, 'Layout');
}

class LabelStandardScreen extends StatelessWidget {
  const LabelStandardScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      _buildPlaceholder(context, 'Label and Standard');
}

Widget _buildPlaceholder(BuildContext context, String title) {
  return Scaffold(
    appBar: AppBar(title: Text(title), backgroundColor: Colors.blueAccent),
    body: Center(
      child: Text(
        '$title Screen',
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
    ),
  );
}
