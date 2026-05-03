// search_results_page.dart
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dummy_products.dart'; // your dummyProducts list
import 'product_details_page.dart';

class SearchResultsPage extends StatefulWidget {
  final String query;

  const SearchResultsPage({super.key, required this.query});

  @override
  State<SearchResultsPage> createState() => _SearchResultsPageState();
}

class _SearchResultsPageState extends State<SearchResultsPage> {
  late final String _queryLower;
  late final Random _rand;

  @override
  void initState() {
    super.initState();
    _queryLower = widget.query.toLowerCase();
    _rand = Random();
  }

  // --- Brand lists (not exhaustive; extend as needed) ---
  static const Map<String, String> brandToCategory = {
    // electronics & mobiles & laptops
    'dell': 'Laptops',
    'hp': 'Laptops',
    'lenovo': 'Laptops',
    'asus': 'Laptops',
    'acer': 'Laptops',
    'msi': 'Laptops',
    'samsung': 'Mobiles',
    'apple': 'Mobiles',
    'iphone': 'Mobiles',
    'oneplus': 'Mobiles',
    'realme': 'Mobiles',
    'xiaomi': 'Mobiles',
    'redmi': 'Mobiles',
    'vivo': 'Mobiles',
    'oppo': 'Mobiles',
    'sony': 'Headphones',
    'boat': 'Headphones',
    'jbl': 'Headphones',
    // cosmetics
    'maybelline': 'Cosmetics',
    'lakme': 'Cosmetics',
    'nykaa': 'Cosmetics',
    'loreal': 'Cosmetics',
    'ysl': 'Cosmetics',
    'Sugar': 'Cosmetics',
    'Huda beauty': 'Cosmetics',
    // fashion
    'nike': 'Fashion',
    'adidas': 'Fashion',
    'puma': 'Fashion',
    'levis': 'Fashion',
    // groceries
    'fortune': 'Groceries',
    'tata': 'Groceries',
    'aashirvaad': 'Groceries',
    'amul': 'Groceries',
    // toys
    'lego': 'Toys',
    'hot wheels': 'Toys',
  };

  // --- Keyword fallback detection ---
  static const Map<String, String> keywordToCategory = {
    'laptop': 'Laptops',
    'notebook': 'Laptops',
    'macbook': 'Laptops',
    'phone': 'Mobiles',
    'mobile': 'Mobiles',
    'earbuds': 'Headphones',
    'headphone': 'Headphones',
    'headphones': 'Headphones',
    'watch': 'Smartwatches',
    'kajal': 'Cosmetics',
    'foundation': 'Cosmetics',
    'lipstick': 'Cosmetics',
    'toor dal': 'Groceries',
    'oil': 'Groceries',
    'milk': 'Groceries',
    'tea': 'Groceries',
    'tv': 'TVs',
    'sony':'TVs',
    'samsung': 'TVs',
    'LG': 'TVs',
    'television': 'TVs',
    'lego': 'Toys',
    'toy': 'Toys',
    'shoe': 'Fashion',
    'shoes': 'Fashion',
    'jacket': 'Fashion',
    'sneakers': 'Fashion',
    'hoodies': 'Fashion',
  };

  // platform buckets by category (choose which platforms are relevant)
  static const Map<String, List<String>> categoryPlatforms = {
    'Laptops': ['Amazon', 'Flipkart', 'Tata CLiQ', 'Snapdeal'],
    'Mobiles': ['Amazon', 'Flipkart', 'Tata CLiQ', 'Snapdeal'],
    'Headphones': ['Amazon', 'Flipkart', 'Tata CLiQ','Snapdeal'],
    'Smartwatches': ['Amazon', 'Flipkart', 'Tata CLiQ'],
    'Home Appliances': ['Amazon', 'Flipkart', 'Tata CLiQ', 'Snapdeal'],
    'TVs': ['Amazon', 'Flipkart', 'Tata CLiQ'],
    'Cosmetics': ['Amazon', 'Flipkart', 'Nykaa', 'Snapdeal'],
    'Toys': ['Amazon', 'Flipkart', 'Hamleys'],
    'Fashion': ['Amazon', 'Flipkart','Snapdeal'],
    'Groceries': ['Amazon', 'Flipkart', 'BigBasket'],
    // fallback
    'default': ['Amazon', 'Flipkart', 'Snapdeal','Tata CLiQ'],
  };

  // platform base search URLs
  static const Map<String, String> platformSearchUrl = {
    'Amazon': 'https://www.amazon.in/s?k=',
    'Flipkart': 'https://www.flipkart.com/search?q=',
    'Snapdeal': 'https://www.snapdeal.com/search?keyword=',
    'Tata CLiQ': 'https://www.tatacliq.com/search/?searchCategory=all&text=',
    'Reliance Digital': 'https://www.reliancedigital.in/search?q=',
    'Nykaa': 'https://www.nykaa.com/search/result/?q=',
    'Vijay Sales': 'https://www.vijaysales.com/search?Search=',
    'BigBasket': 'https://www.bigbasket.com/ps/?q=',
    'Hamleys': 'https://www.hamleys.in/search?q=',
  };


  // default average prices for categories (used to generate fake but realistic prices)
  static const Map<String, int> categoryBasePrice = {
    'Laptops': 60000,
    'Mobiles': 40000,
    'Headphones': 8000,
    'Smartwatches': 8000,
    'Home Appliances': 20000,
    'TVs': 45000,
    'Cosmetics': 700,
    'Toys': 1500,
    'Fashion': 3000,
    'Groceries': 200,
    'default': 2000,
  };

  // try to find an exact or close product in dummyProducts
  Map<String, dynamic>? _findDummyProduct(String q) {
    final qLower = q.toLowerCase();
    // exact name contains
    for (final p in dummyProducts) {
      final name = (p['name'] ?? '').toString().toLowerCase();
      if (name.contains(qLower) || qLower.contains(name)) {
        return p;
      }
    }
    // fallback: find by category keyword
    for (final p in dummyProducts) {
      final cat = (p['category'] ?? '').toString().toLowerCase();
      if (qLower.contains(cat)) return p;
    }
    return null;
  }

  // detect category using brand-first then keyword fallback
  String _detectCategory(String q) {
    final lower = q.toLowerCase();

    // brand detection
    for (final brand in brandToCategory.keys) {
      if (lower.contains(brand)) {
        return brandToCategory[brand]!;
      }
    }

    // keyword detection
    for (final kw in keywordToCategory.keys) {
      if (lower.contains(kw)) {
        return keywordToCategory[kw]!;
      }
    }

    return 'default';
  }

  // generate comparison list for a query (if dummy product exists use it,
  // otherwise synthesize a list using category + randomization)
  List<Map<String, dynamic>> _generateComparisons(String query) {
    // if dummy product exists -> use its comparison data (ensuring price/rating fields)
    final found = _findDummyProduct(query);
    if (found != null && (found['comparison'] is List) && (found['comparison'] as List).isNotEmpty) {
      final list = List<Map<String, dynamic>>.from(found['comparison'].map((c) {
        // normalize keys and ensure rating and price present
        return {
          'platform': c['platform'] ?? c['name'] ?? 'Platform',
          'price': c['price'] ?? (found['price'] ?? categoryBasePrice[found['category']] ?? 1000),
          'rating': c['rating'] ?? found['rating'] ?? (3 + _rand.nextInt(3)),
          'url': c['url'] ??
              (platformSearchUrl[c['platform']] != null
                  ? platformSearchUrl[c['platform']]! + Uri.encodeComponent(query)
                  : 'https://www.google.com/search?q=${Uri.encodeComponent(query)}'),
        };
      }).toList());
      list.sort((a, b) => (a['price'] as num).compareTo(b['price'] as num));
      return list;
    }

    // otherwise synthesize results based on detected category
    final detectedCategory = _detectCategory(query);
    final platforms = categoryPlatforms[detectedCategory] ?? categoryPlatforms['default']!;
    final base = categoryBasePrice[detectedCategory] ?? categoryBasePrice['default']!;

    // generate random but deterministic-ish prices around base
    List<Map<String, dynamic>> comps = [];
    for (final p in platforms) {
      final variationPercent = (_rand.nextInt(21) - 10) / 100; // -10% .. +10%
      final price = (base * (1 + variationPercent)).round();

      // add small per-platform offset so prices are not identical
      final offset = _rand.nextInt(1500) - 700; // -700 .. +800
      final finalPrice = max(1, price + offset);

      final rating = 3 + _rand.nextInt(3); // 3..5 whole number

      final urlPrefix = platformSearchUrl[p] ?? 'https://www.google.com/search?q=';
      final url = urlPrefix + Uri.encodeComponent(query);

      comps.add({
        'platform': p,
        'price': finalPrice,
        'rating': rating,
        'url': url,
      });
    }

    // Ensure at least 3 entries (if categoryPlatforms had fewer)
    if (comps.length < 3) {
      const fallback = ['Amazon', 'Flipkart', 'Croma'];
      for (final p in fallback) {
        if (!comps.any((c) => c['platform'] == p)) {
          final price = (base * (1 + (_rand.nextDouble() * 0.08 - 0.04))).round();
          comps.add({
            'platform': p,
            'price': max(1, price + _rand.nextInt(500) - 200),
            'rating': 3 + _rand.nextInt(3),
            'url': (platformSearchUrl[p] ?? 'https://www.google.com/search?q=') + Uri.encodeComponent(query),
          });
        }
      }
    }

    // sort ascending by price and return
    comps.sort((a, b) => (a['price'] as num).compareTo(b['price'] as num));
    return comps;
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Invalid URL')));
      return;
    }
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Could not open URL')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final query = widget.query.trim();
    final product = _findDummyProduct(query);
    final comparisons = _generateComparisons(query);

    return Scaffold(
      appBar: AppBar(
        title: Text('Results for "$query"'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          children: [
            // If we found a dummy product show its header card, else show a simple header
            if (product != null) ...[
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: SizedBox(
                    width: 64,
                    height: 64,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        (product['imageUrl'] ?? product['image'] ?? ''),
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Image.asset('assets/images/placeholder.jpg', fit: BoxFit.cover);
                        },
                      ),
                    ),
                  ),
                  title: Text(product['name'] ?? ''),
                  subtitle: Text('₹${product['price']} • ⭐ ${product['rating']}'),
                ),
              ),
              const SizedBox(height: 12),
            ] else ...[
              Text(
                'Search: "$query"',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Showing platform-based comparisons (generated).',
                style: TextStyle(color: Colors.grey[700]),
              ),
              const SizedBox(height: 12),
            ],

            const Text('Compare across platforms', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            // Comparison list (ascending price)
            ...comparisons.map((c) {
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 6),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.transparent,
                    child: Text(
                      c['platform'][0],
                      style: const TextStyle(color: Colors.black),
                    ),
                  ),
                  title: Text(c['platform']),
                  subtitle: Text('₹${c['price']}  •  ⭐ ${c['rating']}'),
                  trailing: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
                    onPressed: () => _openUrl(c['url']),
                    child: const Text('OPEN'),
                  ),
                ),
              );
            }).toList(),

            const SizedBox(height: 20),

            // If we found product in dummy, show description and details button to open product detail
            if (product != null) ...[
              const Divider(),
              const SizedBox(height: 8),
              Text('Description', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Text(product['description'] ?? ''),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }
}
