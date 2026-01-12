import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:saloon_booking/salon.dart/services/Saloonhomeprofile.dart';
import 'package:saloon_booking/salon.dart/services/hairhome.dart';

class SaloonHome extends StatefulWidget {
  final String username;
  final String password;
  
  
  const SaloonHome({super.key,
  required this.username,
  required this.password,
 });

  @override
  State<SaloonHome> createState() => _SaloonHomeState();
}

class _SaloonHomeState extends State<SaloonHome> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final ScrollController _recomScrollController = ScrollController();
  final ScrollController _specController = ScrollController();

  final List<Map<String, dynamic>> _allServices = [
    {'title': 'Hair', 'icon': Icons.cut},
    {'title': 'Hair Dye', 'icon': Icons.color_lens_outlined},
    {'title': 'Facial', 'icon': Icons.face_retouching_natural},
    {'title': 'Spa', 'icon': Icons.spa_outlined},
    {'title': 'Manicure', 'icon': Icons.handshake_outlined},
    {'title': 'Pedicure', 'icon': Icons.clean_hands_outlined},
    {'title': 'Nail Art', 'icon': Icons.brush_outlined},
  ];

  late List<Map<String, dynamic>> _filteredServices;

  final List<Map<String, String>> _offerItems = [
    {'image': 'images/haireg.jpg', 'text': '💇‍♀️ 20% OFF on Haircuts this weekend!'},
    {'image': 'images/assets/spaeg1.jpg', 'text': '🌸 Relax & Refresh — Flat 30% OFF on Spa Treatments!'},
    {'image': 'images/assets/facialeg.webp', 'text': '💆‍♀️ Get a Free Facial with Every Hair Spa!'},
    {'image': 'images/assets/cutting1.jpg', 'text': '💅 Nail Art Combo Offer — Buy 1 Get 1 Free!'},
  ];

  final List<Map<String, String>> recomitems = [
    {'image': 'images/assets/manicure1.webp', 'text': 'Be bold, be polished, be you!'},
    {'image': 'images/assets/pedicure1.jpeg', 'text': 'Happy feet, happy you!'},
    {'image': 'images/assets/nail1.jpeg', 'text': 'Strong nails, strong confidence!'},
    {'image': 'images/assets/haircolorpin.jpg', 'text': 'Be fearless, be colourful!'},
  ];

  final List<Map<String, String>> specialist = [
    {'image': 'images/assets/stlyy1.jpg', 'text': 'Andrew - Haircut'},
    {'image': 'images/assets/styli2.jpeg', 'text': 'Johnny - Nail Art'},
    {'image': 'images/assets/styli3.webp', 'text': 'Annie - Manicure'},
    {'image': 'images/assets/stylii4.jpeg', 'text': 'Rosemary - Pedicure'},
  ];

  @override
  void initState() {
    super.initState();
    _filteredServices = List.from(_allServices);
    _searchController.addListener(_filterServices);
  }

  void _filterServices() {
    String query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredServices = List.from(_allServices);
      } else {
        _filteredServices = _allServices
            .where((service) => service['title'].toLowerCase().contains(query))
            .toList();
      }
    });
  }

  void _scrollLeft() {
    _scrollController.animateTo(
      _scrollController.offset - 200,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _scrollRight() {
    _scrollController.animateTo(
      _scrollController.offset + 200,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _scrollRecomLeft() {
    _recomScrollController.animateTo(
      _recomScrollController.offset - 160,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _scrollRecomRight() {
    _recomScrollController.animateTo(
      _recomScrollController.offset + 160,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _scrollSpecLeft() {
    _specController.animateTo(
      _specController.offset - 160,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _scrollSpecRight() {
    _specController.animateTo(
      _specController.offset + 160,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    _recomScrollController.dispose();
    _specController.dispose();
    super.dispose();
  }

  Widget _buildServiceCard(String title, IconData icon) {
    return SizedBox(
      width: 100,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.symmetric(horizontal: 5),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.pink, size: 30),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () {
                  if (title == 'Hair') {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => const Hairhomepage()),
                    );
                  }
                },
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.pink,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildArrowButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 4,
              offset: Offset(2, 2),
            ),
          ],
        ),
        child: Icon(icon, color: Colors.pink, size: 20),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                const Icon(Icons.location_on_outlined, color: Colors.pink),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => HomeProfile(userName: widget.username, password: widget.password,)
                      ),
                    );
                  },
                  icon: Icon(Icons.person_2_outlined, color: Colors.pink[200]),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.pink),
                  onPressed: () => Navigator.pop(context),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(30)),
                      ),
                      prefixIcon: Icon(Icons.search),
                      hintText: 'Search services...',
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),
            CarouselSlider(
              items: _offerItems.map((offer) {
                return Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        image: DecorationImage(
                          image: AssetImage(offer['image']!),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        gradient: LinearGradient(
                          colors: [
                            Colors.black.withOpacity(0.6),
                            Colors.transparent,
                          ],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 20,
                      left: 16,
                      right: 16,
                      child: Text(
                        offer['text']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                );
              }).toList(),
              options: CarouselOptions(
                height: 200,
                viewportFraction: 0.9,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 3),
                enlargeCenterPage: true,
              ),
            ),

            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Service Categories',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text('View all', style: TextStyle(color: Colors.pink)),
              ],
            ),
            const SizedBox(height: 20),

            // Horizontal Scroll with Arrows
            Stack(
              children: [
                SingleChildScrollView(
                  controller: _scrollController,
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _filteredServices
                        .map((s) => _buildServiceCard(s['title'], s['icon']))
                        .toList(),
                  ),
                ),
                Positioned(left: 0, top: 35, child: _buildArrowButton(Icons.arrow_back_ios, _scrollLeft)),
                Positioned(right: 0, top: 35, child: _buildArrowButton(Icons.arrow_forward_ios, _scrollRight)),
              ],
            ),

            const SizedBox(height: 25),

            // Recommended Services
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Recommended Services',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 15),

            // Recommended Cards
            Stack(
              children: [
                SizedBox(
                  height: 180,
                  child: ListView.builder(
                    controller: _recomScrollController,
                    scrollDirection: Axis.horizontal,
                    itemCount: recomitems.length,
                    itemBuilder: (context, index) {
                      final item = recomitems[index];
                      return Container(
                        width: 140,
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        child: Card(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          elevation: 4,
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: Image.asset(
                                  item['image']!,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: double.infinity,
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.black.withOpacity(0.6),
                                      Colors.transparent,
                                    ],
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 10,
                                left: 8,
                                right: 8,
                                child: Text(
                                  item['text']!,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Positioned(left: 0, top: 60, child: _buildArrowButton(Icons.arrow_back_ios, _scrollRecomLeft)),
                Positioned(right: 0, top: 60, child: _buildArrowButton(Icons.arrow_forward_ios, _scrollRecomRight)),
              ],
            ),

            const SizedBox(height: 25),

            // 🧑‍🎨 Specialists Section
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Specialists',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 15),

            Stack(
              children: [
                SizedBox(
                  height: 180,
                  child: ListView.builder(
                    controller: _specController,
                    scrollDirection: Axis.horizontal,
                    itemCount: specialist.length,
                    itemBuilder: (context, index) {
                      final item = specialist[index];
                      return Container(
                        width: 140,
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        child: Card(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          elevation: 4,
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: Image.asset(
                                  item['image']!,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: double.infinity,
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.black.withOpacity(0.6),
                                      Colors.transparent,
                                    ],
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 10,
                                left: 8,
                                right: 8,
                                child: Text(
                                  item['text']!,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Positioned(left: 0, top: 60, child: _buildArrowButton(Icons.arrow_back_ios, _scrollSpecLeft)),
                Positioned(right: 0, top: 60, child: _buildArrowButton(Icons.arrow_forward_ios, _scrollSpecRight)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}




