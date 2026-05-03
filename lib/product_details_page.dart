import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:math';
import 'dummy_products.dart';

class ProductDetailPage extends StatelessWidget {
  final Map<String, dynamic> product;

  const ProductDetailPage({super.key, required this.product});

  // -----------------------
  // PLATFORM SEARCH URLs
  // -----------------------
  static const Map<String, String> platformSearchUrl = {
    'Amazon': 'https://www.amazon.in/s?k=',
    'Flipkart': 'https://www.flipkart.com/search?q=',
    'Snapdeal': 'https://www.snapdeal.com/search?keyword=',
    'Tata CLiQ': 'https://www.tatacliq.com/search/?searchCategory=all&text=',
    'Reliance Digital': 'https://www.reliancedigital.in/search?q=',
    'Nykaa': 'https://www.nykaa.com/search/result/?q=',
    'Vijay Sales': 'https://www.vijaysales.com/search?Search=',
    'BigBasket': 'https://www.bigbasket.com/ps/?q=',
  };


  // -----------------------
  // CATEGORY PLATFORM MAP
  // -----------------------
  static const Map<String, List<String>> categoryPlatforms = {
    'Laptops': ['Amazon', 'Flipkart', 'Tata CLiQ', 'Snapdeal'],
    'Mobiles': ['Amazon', 'Flipkart', 'Tata CLiQ', 'Snapdeal'],
    'Headphones': ['Amazon', 'Flipkart', 'Tata CLiQ','Snapdeal'],
    'Smartwatches': ['Amazon', 'Flipkart', 'Tata CLiQ'],
    'Home Appliances': ['Amazon', 'Flipkart', 'Tata CLiQ', 'Snapdeal'],
    'TVs': ['Amazon', 'Flipkart', 'Tata CLiQ'],
    'Cosmetics': ['Amazon', 'Flipkart', 'Nykaa', 'Snapdeal'],
    'Toys': ['Amazon', 'Flipkart'],
    'Fashion': ['Amazon', 'Flipkart','Snapdeal'],
    'Groceries': ['Amazon', 'Flipkart', 'BigBasket'],
    'default': ['Amazon', 'Flipkart', 'Tata CLiQ','Snapdeal'],
  };

  // -----------------------
  // DEFAULT CATEGORY PRICES
  // -----------------------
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

  // -----------------------
  // OPEN URL
  // -----------------------
  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      debugPrint("❌ Could not launch $url");
    }
  }

  // -----------------------
  // AUTO-GENERATED COMPARISON LIST
  // -----------------------
  List<Map<String, dynamic>> generateAutoComparison(String category, String name) {
    final rand = Random();
    final basePrice = categoryBasePrice[category] ?? categoryBasePrice['default']!;
    final platforms = categoryPlatforms[category] ?? categoryPlatforms['default']!;

    List<Map<String, dynamic>> list = [];

    for (final p in platforms) {
      // random price variation
      final variation = (rand.nextInt(25) - 12) / 100; // -12% to +12%
      int price = (basePrice * (1 + variation)).round();

      // slight randomness so all prices aren’t same
      price += rand.nextInt(500) - 250;

      list.add({
        'platform': p,
        'price': price,
        'rating': 3 + rand.nextInt(3), // 3–5
        'url': platformSearchUrl[p]! + Uri.encodeComponent(name),
      });
    }

    // ascending sort
    list.sort((a, b) => a['price'].compareTo(b['price']));

    return list;
  }

  @override
  Widget build(BuildContext context) {
    final String name = product['name'] ?? "";
    final String category = product['category'] ?? "default";

    // 1️⃣ If dummy product → use dummy comparison
    List comparisonList;

    if (product['comparison'] != null && product['comparison'] is List) {
      comparisonList = List<Map<String, dynamic>>.from(product['comparison']);

      // sort ascending by price
      comparisonList.sort((a, b) => (a['price']).compareTo(b['price']));
    }
    // 2️⃣ Random search → generate new comparison list
    else {
      comparisonList = generateAutoComparison(category, name);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: Colors.blueAccent,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // -------------------------
            // PRODUCT IMAGE
            // -------------------------
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  product['imageUrl'] ?? product['image'] ?? "",
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Image.asset('assets/images/placeholder.jpg',
                          height: 220, fit: BoxFit.cover),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // NAME
            Text(name,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)
            ),

            const SizedBox(height: 8),

            // RATING
            Row(
              children: [
                const Icon(Icons.star, color: Colors.orange),
                const SizedBox(width: 4),
                Text("⭐ ${product['rating'] ?? 4} / 5"),
              ],
            ),

            const SizedBox(height: 12),

            // DESCRIPTION
            Text(
              product['description'] ?? "No description available.",
              style: const TextStyle(fontSize: 15),
            ),

            const SizedBox(height: 18),
            const Divider(),
            const SizedBox(height: 14),

            // -------------------------
            // COMPARISON TITLE
            // -------------------------
            const Text(
              "Compare Prices Across Platforms",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // -------------------------
            // COMPARISON LIST
            // -------------------------
            ...comparisonList.map((item) {
              return Column(
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(item['platform'],
                        style: const TextStyle(fontWeight: FontWeight.w600)),

                    subtitle: Row(
                      children: [
                        Text("₹${item['price']}   "),
                        Text("⭐ ${item['rating']}"),
                      ],
                    ),

                    trailing: ElevatedButton(
                      onPressed: () => _launchUrl(item['url']),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                      ),
                      child: const Text("OPEN"),
                    ),
                  ),
                  const Divider(),
                ],
              );
            }),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
