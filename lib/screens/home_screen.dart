import 'package:flutter/material.dart';
import '../widgets/atm_card.dart';
import '../widgets/transaction_item.dart';
import '../models/transaction.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final transactions = [
    TransactionModel('Coffee Shop', '-Rp35.000', 'Food'),
    TransactionModel('Grab Ride', '-Rp25.000', 'Travel'),
    TransactionModel('Gym Membership', '-Rp150.000', 'Health'),
    TransactionModel('Movie Ticket', '-Rp60.000', 'Event'),
    TransactionModel('Salary', '+Rp5.000.000', 'Income'),
  ];

  final List<String> categories = ["Health", "Event", "Food", "Travel"];
  int selectedCategory = 0;

  // 🎨 Palet warna baru (orange-pink-purple soft)
  final List<Color> pastelColors = [
    const Color(0xFFFFCBA4), // pastel peach
    const Color(0xFFF8BBD0), // pastel pink
    const Color(0xFFD1C4E9), // pastel purple
    const Color(0xFFFFE082), // pastel yellow-orange
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFBFE),
      appBar: AppBar(
        title: const Text(
          'Finance Mate',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepOrange.shade300,
        foregroundColor: Colors.white,
        elevation: 1,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== My Cards =====
            const Text(
              'My Cards',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // ===== ATM Cards (4 kartu) =====
            SizedBox(
              height: 200,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  AtmCard(
                    bankName: 'Bank A',
                    cardNumber: '**** 2345',
                    balance: 'Rp12.500.000',
                    color1: Color(0xFFFFAB91), // peach coral
                    color2: Color(0xFFFFCCBC),
                  ),
                  AtmCard(
                    bankName: 'Bank B',
                    cardNumber: '**** 8765',
                    balance: 'Rp5.350.000',
                    color1: Color(0xFF80CBC4), // teal soft
                    color2: Color(0xFFB2DFDB),
                  ),
                  AtmCard(
                    bankName: 'Bank C',
                    cardNumber: '**** 4455',
                    balance: 'Rp8.240.000',
                    color1: Color(0xFFCE93D8), // lavender
                    color2: Color(0xFFE1BEE7),
                  ),
                  AtmCard(
                    bankName: 'Bank D',
                    cardNumber: '**** 6677',
                    balance: 'Rp2.940.000',
                    color1: Color(0xFFFFE082), // soft yellow
                    color2: Color(0xFFFFF8E1),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ===== Categories =====
            const Text(
              'Categories',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  bool isSelected = selectedCategory == index;
                  final color = pastelColors[index % pastelColors.length];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedCategory = index;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? color.withOpacity(0.9)
                              : color.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected
                                ? Colors.deepOrange.withOpacity(0.6)
                                : Colors.transparent,
                          ),
                          boxShadow: [
                            if (isSelected)
                              const BoxShadow(
                                color: Colors.black12,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            categories[index],
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.w500,
                              color: isSelected
                                  ? Colors.deepPurple
                                  : Colors.black87,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            // ===== Recent Transactions =====
            const Text(
              'Recent Transactions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                final tx = transactions[index];
                if (categories[selectedCategory] == 'Health' &&
                        tx.category == 'Health' ||
                    categories[selectedCategory] == 'Event' &&
                        tx.category == 'Event' ||
                    categories[selectedCategory] == 'Food' &&
                        tx.category == 'Food' ||
                    categories[selectedCategory] == 'Travel' &&
                        tx.category == 'Travel' ||
                    tx.category == 'Income') {
                  return TransactionItem(transaction: tx);
                } else {
                  return const SizedBox.shrink();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
