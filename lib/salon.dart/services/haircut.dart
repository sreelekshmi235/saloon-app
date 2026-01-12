import 'package:flutter/material.dart';
import 'package:saloon_booking/salon.dart/services/hairbooking.dart';
// make sure this file exists

// 🔹 Main HairCutting Page
class HairCutting extends StatelessWidget {

  const HairCutting({super.key,
});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Haircut Styles",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildHairSection(
              context,
              imageUrl:
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRTqLf9g9-dtBu-BTDY3aAVF9ld-AcfLRWuIg&s',
              barberName: 'Jhonny Wilson',
              rating: '4.8',
              style: 'Layers',
              price: '₹900.00',
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => Hairbooking() )// Ensure HairDetails exists
                  );
               
              },
            ),
            const SizedBox(height: 30),
            _buildHairSection(
              context,
              imageUrl:
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTlvIcCsyAtf0i3bEH-gTxPyASvDJ6RUaTLTQ&s',
              barberName: 'Rick Aiden',
              rating: '4.7',
              style: 'Shag Cut',
              price: '₹850.00',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => Hairhome(style: 'Shag Cut'),
                  ),
                );
              },
            ),
            const SizedBox(height: 30),
            _buildHairSection(
              context,
              imageUrl:
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSV658haWHRpk3GbcWhSn4xsc4om6lCGCkIaw&s',
              barberName: 'Emma Lewis',
              rating: '4.9',
              style: 'Buzz Cut',
              price: '₹950.00',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => Hairhome(style: 'Buzz Cut'),
                  ),
                );
              },
            ),
            const SizedBox(height: 30),
            _buildHairSection(
              context,
              imageUrl: 'https://i.ytimg.com/vi/bK2w-mdo-no/sddefault.jpg',
              barberName: 'Emma Lewis',
              rating: '4.9',
              style: 'Crew Cut',
              price: '₹1050.00',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => Hairhome(style: 'Crew Cut'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHairSection(
    BuildContext context, {
    required String imageUrl,
    required String barberName,
    required String rating,
    required String style,
    required String price,
    required VoidCallback onPressed,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image Card
        Card(
          elevation: 6,
          shadowColor: Colors.black54,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(
              imageUrl,
              height: 230,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Barber Name + Rating
              Row(
                children: [
                  const Icon(Icons.person_outline, size: 22),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      barberName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Icon(Icons.star, color: Colors.amber, size: 20),
                  const SizedBox(width: 4),
                  Text(
                    rating,
                    style: const TextStyle(fontSize: 15),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              // Hairstyle Name Button + Price
              Row(
                children: [
                  TextButton(
                    onPressed: onPressed,
                    child: Text(
                      style,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.pink,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    price,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// 🔹 Hairhome Page (Target Page for Navigation)
class Hairhome extends StatelessWidget {
  final String style;
  const Hairhome({super.key, required this.style});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(style),
      ),
      body: Center(
        child: Text(
          'Details for $style hairstyle go here',
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}




