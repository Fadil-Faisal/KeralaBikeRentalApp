import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../utils/colors.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({Key? key}) : super(key: key);

  final List<Map<String, String>> faqs = const [
    {
      'question': 'How to book a bike?',
      'answer': 'Select a bike from the map and start your rental instantly.'
    },
    {
      'question': 'What are the payment options?',
      'answer': 'We support credit/debit cards, UPI, and digital wallets.'
    },
    {
      'question': 'How to cancel a booking?',
      'answer': 'Navigate to your bookings and tap cancel on the active rental.'
    },
    {
      'question': 'Is my data secure?',
      'answer': 'Yes, we follow strict security protocols to protect your data.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Support'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: faqs.length + 1,
        itemBuilder: (context, index) {
          if (index == faqs.length) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 30),
              child: ElevatedButton.icon(
                onPressed: () {
                  // TODO: Open contact support chat or email
                },
                icon: const Icon(Icons.chat_bubble_outline),
                label: Text(
                  'Contact Support',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            );
          }
          final faq = faqs[index];
          return ExpansionTile(
            title: Text(
              faq['question'] ?? '',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: AppColors.primaryDark,
              ),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.only(
                    left: 16, right: 16, bottom: 16),
                child: Text(
                  faq['answer'] ?? '',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
