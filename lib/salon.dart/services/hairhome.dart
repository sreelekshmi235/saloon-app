import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:saloon_booking/salon.dart/services/confrmdetails.dart';

class Hairhomepage extends StatefulWidget {
  const Hairhomepage({super.key});

  @override
  State<Hairhomepage> createState() => _HairhomeState();
}

class _HairhomeState extends State<Hairhomepage> {
  String? selectedService;

  final List<String> services = [
    'Hair Cut',
    'Hair Styling',
    'Hair Coloring',
    'Hair Wash',
    'Hair Spa',
    'Hair Smoothening',
  ];

  final List<String> specialistNames = [
    'Louis Martin',
    'George Thomas',
    'James Robin',
    'Natasha Jackson',
  ];

  final List<String> serviceNames = [
    'Haircut',
    'Hair Wash',
    'Nail Art',
    'Spa',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              /// 🔹 Carousel
              CarouselSlider(
                items: [
                  _buildAdCard('images/haireg.jpg', 'Get a Fresh Look Today'),
                  _buildAdCard('images/assets/haircolorpin.jpg', 'Vibrant Colors'),
                  _buildAdCard('images/assets/hairwash1.jpg', 'Luxury Hair Wash'),
                ],
                options: CarouselOptions(
                  height: 220,
                  autoPlay: true,
                  enlargeCenterPage: true,
                ),
              ),

              const SizedBox(height: 20),

              /// 🔹 Title + Dropdown
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Hair Card Menu',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.pink[200],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: selectedService,
                          hint: const Text(
                            'Select',
                            style: TextStyle(color: Colors.white),
                          ),
                          dropdownColor: Colors.pink[100],
                          iconEnabledColor: Colors.white,
                          items: services.map((service) {
                            return DropdownMenuItem(
                              value: service,
                              child: Text(service),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value == null) return;

                            setState(() {
                              selectedService = value;
                            });

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    HairDetails(selectedService: value),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// 🔹 Specialist & Service Cards
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: specialistNames.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.2,
                  ),
                  itemBuilder: (context, index) {
                    return _buildServiceCard(
                      specialistNames[index],
                      serviceNames[index],
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

/// 🔹 Ad Card
Widget _buildAdCard(String imagePath, String text) {
  return Stack(
    children: [
      Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.cover,
          ),
        ),
      ),
      Positioned(
        bottom: 20,
        left: 20,
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ],
  );
}

/// 🔹 Specialist + Service Card
Widget _buildServiceCard(String specialist, String service) {
  return Card(
    elevation: 4,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.person,
            size: 40,
            color: Colors.pink,
          ),
          const SizedBox(height: 8),
          Text(
            specialist,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            service,
            style: TextStyle(
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    ),
  );
}
