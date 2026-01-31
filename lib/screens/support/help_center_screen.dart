import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../utils/colors.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({Key? key}) : super(key: key);

  final List<Map<String, String>> faqs = const [
    {
      'question': 'How do I book a bike?',
      'answer': 'Open the map, select a bike nearby and start your rental quickly.'
    },
    {
      'question': 'What payment methods are supported?',
      'answer': 'You can pay with credit/debit cards, UPI, or wallets.'
    },
    {
      'question': 'How do I cancel a rental?',
      'answer': 'Go to your rentals history and tap cancel on active bookings.'
    },
    {
      'question': 'Is my data secure?',
      'answer': 'Yes, we follow strict data protection protocols for your privacy.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help Center'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: faqs.length,
        itemBuilder: (context, index) {
          final faq = faqs[index];
          return ExpansionTile(
            title: Text(faq['question']!, style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Text(faq['answer']!, style: GoogleFonts.poppins(color: Colors.grey[800])),
              ),
            ],
          );
        },
      ),
    );
  }
}
