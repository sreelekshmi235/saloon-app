
import 'package:flutter/material.dart';
import 'package:saloon_booking/salon.dart/services/confrmdetails.dart';

class Hairbooking extends StatefulWidget {
  
  const Hairbooking({super.key,
});

  @override
  State<Hairbooking> createState() => _BookingCalendarState();
}

class _BookingCalendarState extends State<Hairbooking> {
  final List<String> months = const [
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December"
  ];

  final List<int> daysInMonth = const [
    31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31
  ];

  final List<String> names = const [
    'Jane Doe',
    'Stacy Lee',
    'David Stuart',
    'Razor',
    'Esther',
    'Johnny'
  ];

  final List<String> images = const [
    'images/assets/cutting1.jpg',
    'images/assets/cuttingeg.jpg',
    'images/assets/facialeg.webp',
    'images/assets/spaeg1.jpg',
    'images/haireg.jpg',
    'images/assets/facialeg.webp',
  ];
  

  int selectedMonth = 0;
  int selectedDay = 1;
  String? selectedSlot; // ✅ New variable for selected time slot
  final ScrollController _dateScrollController = ScrollController();

  void _nextMonth() {
    setState(() {
      if (selectedMonth < 11) {
        selectedMonth++;
        selectedDay = 1;
      }
    });
  }

  void _prevMonth() {
    setState(() {
      if (selectedMonth > 0) {
        selectedMonth--;
        selectedDay = 1;
      }
    });
  }

  void _nextDate() {
    if (selectedDay < daysInMonth[selectedMonth]) {
      setState(() {
        selectedDay++;
      });
      _scrollToSelectedDate();
    }
  }

  void _prevDate() {
    if (selectedDay > 1) {
      setState(() {
        selectedDay--;
      });
      _scrollToSelectedDate();
    }
  }

  void _scrollToSelectedDate() {
    final double offset = (selectedDay - 1) * 65;
    _dateScrollController.animateTo(
      offset,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<String> slots = [
      '9 AM',
      '10 AM',
      '11 AM',
      '12 PM',
      '1 PM',
      '2 PM',
      '3 PM',
      '4 PM',
      '5 PM'
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: 
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  const Text(
                    "Book Appointment",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          
                  const SizedBox(height: 20),
          
                  // 📦 Calendar container
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.pink[200],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // 🔁 Month selector
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.arrow_left,
                                  color: Colors.white, size: 28),
                              onPressed: _prevMonth,
                            ),
                            Text(
                              "${months[selectedMonth]} 2025",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.arrow_right,
                                  color: Colors.white, size: 28),
                              onPressed: _nextMonth,
                            ),
                          ],
                        ),
          
                        const SizedBox(height: 20),
          
                        // 🔁 Date selector row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.arrow_left,
                                  color: Colors.white),
                              onPressed: _prevDate,
                            ),
                            Expanded(
                              child: SizedBox(
                                height: 80,
                                child: ListView.separated(
                                  controller: _dateScrollController,
                                  scrollDirection: Axis.horizontal,
                                  itemCount: daysInMonth[selectedMonth],
                                  separatorBuilder: (context, index) =>
                                      const SizedBox(width: 10),
                                  itemBuilder: (context, index) {
                                    final day = index + 1;
                                    final isSelected = selectedDay == day;
                                    return GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          selectedDay = day;
                                        });
                                        _scrollToSelectedDate();
                                      },
                                      child: Container(
                                        width: 55,
                                        decoration: BoxDecoration(
                                          color: isSelected
                                              ? Colors.white
                                              : Colors.pink[200],
                                          borderRadius: BorderRadius.circular(10),
                                          boxShadow: [
                                            if (isSelected)
                                              BoxShadow(
                                                color: Colors.black26,
                                                blurRadius: 4,
                                                offset: const Offset(2, 2),
                                              ),
                                          ],
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 10.0),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "Day",
                                              style: TextStyle(
                                                color: isSelected
                                                    ? Colors.pink[200]
                                                    : Colors.white,
                                                fontSize: 13,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              "$day",
                                              style: TextStyle(
                                                color: isSelected
                                                    ? Colors.pink[200]
                                                    : Colors.white,
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.arrow_right,
                                  color: Colors.white),
                              onPressed: _nextDate,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
          
                  const SizedBox(height: 30),
                  Text(
                    "Selected: ${months[selectedMonth]} $selectedDay, 2025",
                    style:
                        const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
          
                  const SizedBox(height: 25),
                  const Text(
                    "AVAILABLE SLOTS",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
          
                  const SizedBox(height: 15),
          
                  // ⏰ Clickable slots
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: slots.map((slot) {
                        final bool isSelected = selectedSlot == slot;
                        return Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedSlot = slot;
                              });
                            },
                            child: Card(
                              color: isSelected
                                  ? Colors.white
                                  : Colors.pink[200], // ✅ Toggle color
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              elevation: isSelected ? 4 : 0,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 10),
                                child: Text(
                                  slot,
                                  style: TextStyle(
                                    color: isSelected
                                        ? Colors.pink[200]
                                        : Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  // 🩷 Display Selected Date & Slot Below Slot Row
          if (selectedSlot != null) ...[
            const SizedBox(height: 25),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
          color: Colors.pink[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.pink.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.pink.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
              ),
              child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              "Your Selection",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.pink,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.calendar_today, color: Colors.pink, size: 18),
                const SizedBox(width: 6),
                Text(
                  "${months[selectedMonth]} $selectedDay, 2025",
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.access_time, color: Colors.pink, size: 18),
                const SizedBox(width: 6),
                Text(
                  selectedSlot!,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
              ),
            ),
          ],
          
          
                  const SizedBox(height: 30),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Available Stylists",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
          
                  // 👤 Stylists grid
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: images.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 0.8,
                    ),
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.asset(
                                images[index],
                                fit: BoxFit.cover,
                                width: double.infinity,
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            names[index],
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      );
                    },
                  ),
          
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: selectedSlot == null
                          ? null // disable if no slot selected
                          : () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                    builder: (context) => HairDetails()),
                              );
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink[200],
                        disabledBackgroundColor: Colors.grey[300],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 4,
                      ),
                      child: const Text(
                        'Confirm',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
    );
  }
}