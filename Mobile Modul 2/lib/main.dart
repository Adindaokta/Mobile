import 'package:flutter/material.dart';

void main() {
  // Titik masuk utama aplikasi.
  runApp(const ProductCatalogApp()); 
}

class ProductCatalogApp extends StatelessWidget {
  const ProductCatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Katalog Produk Tiga Halaman',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // Halaman awal adalah widget NavigationHost yang menampung 3 tampilan
      home: const NavigationHost(), 
    );
  }
}

// =============================================================
// HOST UNTUK MENAMPILKAN TIGA WIDGET SEKALIGUS (MENGGUNAKAN TAB)
// =============================================================

class NavigationHost extends StatefulWidget {
  const NavigationHost({super.key});

  @override
  State<NavigationHost> createState() => _NavigationHostState();
}

class _NavigationHostState extends State<NavigationHost> {
  int _selectedIndex = 0;

  // Daftar widget yang ingin ditampilkan (3 halaman)
  static final List<Widget> _widgetOptions = <Widget>[
    const ProductCatalogPage(), // Halaman 1: Versi Awal
    const ResponsiveCatalogInteractive(), // Halaman 2: Versi Interaktif
    const PlaceholderPage(title: 'Halaman Lain'), // Halaman 3: Placeholder
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex), // Menampilkan widget yang dipilih
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view),
            label: 'Katalog A',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.tune),
            label: 'Katalog B (Interaktif)',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.layers),
            label: 'Halaman Lain',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.deepPurple,
        onTap: _onItemTapped,
      ),
    );
  }
}

// =============================================================
// WIDGET UTAMA (Katalog Produk Awal - Responsive)
// =============================================================

class ProductCatalogPage extends StatefulWidget {
  const ProductCatalogPage({super.key});

  @override
  State<ProductCatalogPage> createState() => _ProductCatalogPageState();
}

class _ProductCatalogPageState extends State<ProductCatalogPage> {
  double _itemSpacing = 16.0;
  final List<String> products = List.generate(20, (index) => 'Produk A ${index + 1}');


  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final int crossAxisCount;
    if (screenWidth >= 800) {
      crossAxisCount = 4;
    } else if (screenWidth >= 600) {
      crossAxisCount = 3;
    } else {
      crossAxisCount = 2;
    }

    final double titleFontSize = screenWidth < 600 ? 14.0 : 18.0;
    const double cardAspectRatio = 0.8;

    return Scaffold(
      appBar: AppBar(title: const Text('Katalog A: Grid Sederhana')),
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(_itemSpacing),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: _itemSpacing,
                mainAxisSpacing: _itemSpacing,
                childAspectRatio: cardAspectRatio,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: Container(
                          color: Colors.deepPurple[100],
                          child: const Icon(Icons.shopping_bag_outlined,
                              size: 48, color: Colors.deepPurple),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          products[index],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: titleFontSize,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text('Ubah Jarak Antar Item: ${_itemSpacing.toStringAsFixed(1)}'),
                Slider(
                  value: _itemSpacing,
                  min: 8.0,
                  max: 32.0,
                  divisions: 6,
                  label: _itemSpacing.toStringAsFixed(1),
                  onChanged: (value) => setState(() => _itemSpacing = value),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================
// WIDGET KEDUA (Katalog Interaktif - Dengan Scaling)
// =============================================================

class ResponsiveCatalogInteractive extends StatefulWidget {
  const ResponsiveCatalogInteractive({super.key});

  @override
  State<ResponsiveCatalogInteractive> createState() =>
      _ResponsiveCatalogInteractiveState();
}

class _ResponsiveCatalogInteractiveState
    extends State<ResponsiveCatalogInteractive> {
  double _itemSpacing = 16.0;
  double _scaleFactor = 1.0;
  final List<String> products = List.generate(15, (index) => 'Produk B ${index + 1}');

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final int crossAxisCount = screenWidth >= 800
        ? 4
        : screenWidth >= 600
            ? 3
            : 2;

    final double cardAspectRatio = 0.8 * _scaleFactor; // Efek Scaling

    return Scaffold(
      appBar: AppBar(title: const Text('Katalog B: Interaktif')),
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(_itemSpacing),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: _itemSpacing,
                mainAxisSpacing: _itemSpacing,
                childAspectRatio: cardAspectRatio,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.star,
                          size: 48, color: Colors.amber.shade700),
                      const SizedBox(height: 8),
                      Text(products[index],
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey[50],
            child: Column(
              children: [
                Text('Jarak antar item: ${_itemSpacing.toStringAsFixed(1)}'),
                Slider(
                  value: _itemSpacing,
                  min: 8,
                  max: 32,
                  divisions: 6,
                  label: '${_itemSpacing.toStringAsFixed(1)}',
                  onChanged: (value) =>
                      setState(() => _itemSpacing = value),
                ),
                const SizedBox(height: 8),
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      // Toggle skala kartu
                      _scaleFactor = _scaleFactor == 1.0 ? 1.2 : 1.0; 
                    });
                  },
                  icon: const Icon(Icons.aspect_ratio),
                  label: Text(_scaleFactor == 1.0 ? 'Perbesar Kartu (Scale Up)' : 'Perkecil Kartu (Scale Down)'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================
// WIDGET KETIGA (Placeholder sederhana)
// =============================================================

class PlaceholderPage extends StatelessWidget {
  final String title;
  const PlaceholderPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const Center(
        child: Text(
          'Ini adalah halaman ketiga. Anda bisa menaruh widget ModularProductGrid di sini.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18, color: Colors.blueGrey),
        ),
      ),
    );
  }
}