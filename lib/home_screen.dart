import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'search_results_page.dart';
import 'settings_page.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();

  // -----------------------------
  // CATEGORIES (same UI)
  // -----------------------------
  final List<Map<String, String>> categories = [
    {'name': 'Laptops', 'image': 'assets/categories/laptop.jpg'},
    {'name': 'Mobiles', 'image': 'assets/categories/mobile.jpg'},
    {'name': 'Headphones', 'image': 'assets/categories/headphones.jpg'},
    {'name': 'Smartwatches', 'image': 'assets/categories/smartwatch.jpg'},
    {'name': 'Home Appliances', 'image': 'assets/categories/home_appliances.jpg'},
    {'name': 'TVs', 'image': 'assets/categories/tv.jpg'},
    {'name': 'Cosmetics', 'image': 'assets/categories/cosmetics.jpg'},
    {'name': 'Toys', 'image': 'assets/categories/toys.jpg'},
    {'name': 'Fashion', 'image': 'assets/categories/fashion.jpg'},
    {'name': 'Groceries', 'image': 'assets/categories/groceries.jpg'},
  ];

  // --------------------------------
  // POPULAR PLATFORMS (same UI)
  // --------------------------------
  final List<Map<String, String>> platforms = [
    {'name': 'Amazon', 'image': 'assets/platforms/amazon.png', 'url': 'https://www.amazon.in'},
    {'name': 'Flipkart', 'image': 'assets/platforms/flipkart.png', 'url': 'https://www.flipkart.com'},
    {'name': 'Croma', 'image': 'assets/platforms/croma.png', 'url': 'https://www.croma.com'},
    {'name': 'Reliance Digital', 'image': 'assets/platforms/reliancedigital.png', 'url': 'https://www.reliancedigital.in'},
    {'name': 'Nykaa', 'image': 'assets/platforms/nykaa.png', 'url': 'https://www.nykaa.com'},
    {'name': 'Snapdeal', 'image': 'assets/platforms/snapdeal.png', 'url': 'https://www.snapdeal.com'},
    {'name': 'BigBasket', 'image': 'assets/platforms/bigbasket.png', 'url': 'https://www.bigbasket.com'},
  ];

  // ----------------------------------
  // SEARCH BUTTON
  // ----------------------------------
  void _searchProduct() {
    final query = _searchController.text.trim();

    if (query.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Please enter a product name")));
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SearchResultsPage(query: query)),
    );
  }

  // ----------------------------------
  // COMPARE ALL BUTTON
  // ----------------------------------
  void _compareAllPlatforms() {
    final query = _searchController.text.trim();

    if (query.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Type a product name to compare")));
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SearchResultsPage(query: query)),
    );
  }

  // ----------------------------------
  // OPEN PLATFORM URL
  // ----------------------------------
  Future<void> _launchPlatformUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Could not open platform")));
    }
  }

  // ----------------------------------
  // CAMERA/GALLERY → TEXT RECOGNITION
  // ----------------------------------
  Future<void> _pickAndRecognizeImage({required bool fromCamera}) async {
    final picker = ImagePicker();
    final pickedFile =
    await picker.pickImage(source: fromCamera ? ImageSource.camera : ImageSource.gallery);

    if (pickedFile == null) return;

    final imageFile = File(pickedFile.path);
    final inputImage = InputImage.fromFile(imageFile);
    final textRecognizer = TextRecognizer();
    final recognizedText = await textRecognizer.processImage(inputImage);
    String detectedText = recognizedText.text.toLowerCase();
    textRecognizer.close();

    // CATEGORY + BRAND detection
    String foundQuery = "";

    // CATEGORIES
    Map<String, String> categoryKeywords = {
      "laptop": "Laptops",
      "mobile": "Mobiles",
      "phone": "Mobiles",
      "headphone": "Headphones",
      "earbuds": "Headphones",
      "watch": "Smartwatches",
      "tv": "TVs",
      "fridge": "Home Appliances",
      "refrigerator": "Home Appliances",
      "makeup": "Cosmetics",
      "foundation": "Cosmetics",
      "toy": "Toys",
      "shirt": "Fashion",
      "jeans": "Fashion",
      "milk": "Groceries",
      "atta": "Groceries",
      "dal": "Groceries",
    };

    // BRANDS
    List<String> brands = [
      "samsung",
      "apple",
      "dell",
      "hp",
      "lenovo",
      "asus",
      "boat",
      "zebronics",
      "sony",
      "lg",
      "vivo",
      "oppo",
      "nike",
      "levi",
      "amul",
      "tata",
      "minimalist",
      "Lakme",
      "maybelline",
      "sugar cosmetics",
      "mac cosmetics",
      "mamaearth",
      "adidas",
    ];

    // CHECK BRANDS
    for (var b in brands) {
      if (detectedText.contains(b)) {
        foundQuery = b;
        break;
      }
    }

    // CHECK CATEGORIES if no brand found
    if (foundQuery.isEmpty) {
      categoryKeywords.forEach((key, value) {
        if (detectedText.contains(key)) {
          foundQuery = value;
        }
      });
    }

    if (foundQuery.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => SearchResultsPage(query: foundQuery)),
      );
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Could not detect product type.")));
    }
  }

  // ----------------------------------
  // UI (NO CHANGES DONE)
  // ----------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),

      appBar: AppBar(
        title: const Text("SmartCart 🛒"),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsPage()));
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: "Search for products...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                filled: true,
                fillColor: Colors.white,
              ),
              onSubmitted: (_) => _searchProduct(),
            ),

            const SizedBox(height: 10),

            Center(
              child: ElevatedButton(
                onPressed: _compareAllPlatforms,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
                child: const Text("COMPARE ALL PLATFORMS"),
              ),
            ),

            const SizedBox(height: 20),

            // BANNER
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                'assets/images/banner.jpg',
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            // CAMERA + GALLERY
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _pickAndRecognizeImage(fromCamera: true),
                  icon: const Icon(Icons.camera_alt),
                  label: const Text("Camera"),
                ),
                ElevatedButton.icon(
                  onPressed: () => _pickAndRecognizeImage(fromCamera: false),
                  icon: const Icon(Icons.upload),
                  label: const Text("Upload Photo"),
                ),
              ],
            ),

            const SizedBox(height: 20),

            const Text("Categories",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final c = categories[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => SearchResultsPage(query: c['name']!)),
                    );
                  },
                  child: Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    child: Column(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                            child: Image.asset(
                              c['image']!,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Image.asset(
                                'assets/images/placeholder.jpg',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(c['name']!,
                              style: const TextStyle(fontWeight: FontWeight.w600)),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 25),

            const Text("Popular Platforms",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            Column(
              children: platforms.map((p) {
                return Card(
                  child: ListTile(
                    leading: Image.asset(p['image']!, width: 40, height: 40),
                    title: Text(p['name']!),
                    onTap: () => _launchPlatformUrl(p['url']!),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
