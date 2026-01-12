import 'package:flutter/material.dart';
import 'package:saloon_booking/salon.dart/wallet.dart';

class BookingConfirmationPage extends StatelessWidget {
  final Map<String, dynamic> bookingData;

  const BookingConfirmationPage({
    super.key,
    required this.bookingData,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Booking Confirmation"),
        centerTitle: true,
        backgroundColor: Colors.pinkAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 80,
            ),

            const SizedBox(height: 10),

            const Text(
              "Your Appointment is Confirmed!",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 5),

            const Text(
              "Get ready to relax and glow ✨",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 25),

            Expanded(
              child: bookingData.isEmpty
                  ? const Center(
                      child: Text(
                        "No booking details available",
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ListView(
                        padding: const EdgeInsets.all(16),
                        children: bookingData.entries
                            .map(
                              (entry) => _buildDetailRow(
                                title: _formatKey(entry.key),
                                value: _formatValue(entry.value),
                              ),
                            )
                            .toList(),
                      ),
                    ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pinkAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SaloonWallet(),
                    ),
                    (route) => false,
                  );
                },
                child: const Text(
                  "Done",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required String title,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            flex: 4,
            child: Text(
              value,
              style: const TextStyle(color: Colors.black54),
            ),
          ),
        ],
      ),
    );
  }

  String _formatKey(String key) {
    return key
        .replaceAllMapped(
          RegExp(r'([a-z])([A-Z])'),
          (match) => '${match.group(1)} ${match.group(2)}',
        )
        .replaceAll('_', ' ')
        .toUpperCase();
  }

  String _formatValue(dynamic value) {
    if (value is DateTime) {
      return "${value.day}/${value.month}/${value.year}";
    }
    return value.toString();
  }
}
