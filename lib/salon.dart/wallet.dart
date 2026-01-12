import 'package:flutter/material.dart';

class SaloonWallet extends StatefulWidget {
  const SaloonWallet({super.key});

  @override
  State<SaloonWallet> createState() => _SaloonWalletState();
}

class _SaloonWalletState extends State<SaloonWallet> {
  final List<Map<String, dynamic>> transactions = [
    {
      'name': 'B & B Saloon',
      'service': 'Styling',
      'amount': '- ₹500',
      'date': '15 March 2025',
      'image': 'assets/saloonprofile.jpg',
    },
    {
      'name': 'David Stuart',
      'service': 'Hair Cut',
      'amount': '- ₹250',
      'date': '18 March 2025',
      'image': 'assets/saloon2.jpg',
    },
    {
      'name': 'Theresa Web',
      'service': 'Massage',
      'amount': '- ₹500',
      'date': '15 April 2025',
      'image': 'assets/cutting1.jpg',
    },
    {
      'name': 'James Wilson',
      'service': 'Hair Cut',
      'amount': '- ₹250',
      'date': '22 June 2025',
      'image': 'assets/saloon2.jpg',
    },
    {
      'name': 'Easther',
      'service': 'Spa',
      'amount': '- ₹250',
      'date': '18 July 2025',
      'image': 'assets/facialeg.webp',
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              children: [
                // 🔙 Back + Title
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_ios_new_rounded),
                      color: Colors.pinkAccent,
                    ),
                    const Spacer(),
                    const Text(
                      "My Wallet",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 28,
                        color: Colors.pinkAccent,
                      ),
                    ),
                    const Spacer(flex: 2),
                  ],
                ),

                const SizedBox(height: 25),

                // 💳 Wallet Balance Card with gradient
                Container(
                  width: double.infinity,
                  height: 180,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.pinkAccent.shade100, Colors.pink.shade300],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.pinkAccent.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      )
                    ],
                  ),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Available Balance",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                              ),
                            ),
                            Icon(Icons.account_balance_wallet_rounded,
                                color: Colors.white, size: 28),
                          ],
                        ),
                        const Spacer(),
                        const Text(
                          "₹ 2,500.00",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Updated: ${DateTime.now().day} ${_monthName(DateTime.now().month)} ${DateTime.now().year}",
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // ➕ Add Balance Button
                ElevatedButton.icon(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent[200],
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 4,
                  ),
                  icon: const Icon(Icons.add_circle_outline, color: Colors.white),
                  label: const Text(
                    "Add Balance",
                    style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 30),

                // 📋 Transactions Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Recent Transactions",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.pinkAccent[200],
                      ),
                    ),
                    const Icon(Icons.history, color: Colors.pinkAccent),
                  ],
                ),
                const SizedBox(height: 16),

                // 🧾 Transaction List
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: transactions.length,
                  itemBuilder: (context, index) {
                    final tx = transactions[index];
                    return Card(
                      elevation: 3,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          radius: 26,
                          backgroundImage: AssetImage(tx['image']),
                        ),
                        title: Text(
                          tx['name'],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        subtitle: Text(
                          "${tx['service']} • ${tx['date']}",
                          style: const TextStyle(fontSize: 13),
                        ),
                        trailing: Text(
                          tx['amount'],
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.redAccent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _monthName(int month) {
    const months = [
      '',
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    return months[month];
  }
}

