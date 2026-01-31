import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../models/rental_model.dart';
import '../../utils/colors.dart';

class RentalDetailsScreen extends StatelessWidget {
  final RentalModel rental;

  const RentalDetailsScreen({Key? key, required this.rental}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Rental Details', style: GoogleFonts.poppins()),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              rental.bikeFullName, // Updated to use bikeFullName getter
              style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Image.network(
              rental.bikeImageUrl,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 16),
            Text(
              'Rental Started: ${rental.formattedStartDate}', // Use formatted getters
              style: GoogleFonts.poppins(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              'Rental Ended: ${rental.formattedEndDate}', // Added for clarity
              style: GoogleFonts.poppins(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              'Duration: ${rental.formattedDuration}',
              style: GoogleFonts.poppins(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              'Total Cost: ₹${rental.totalCost.toStringAsFixed(2)}',
              style: GoogleFonts.poppins(fontSize: 16),
            ),
            const SizedBox(height: 16),
            Text(
              'Pickup Location:',
              style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            Text(
              rental.pickupLocation,
              style: GoogleFonts.poppins(fontSize: 14),
            ),
            const SizedBox(height: 16),
            Text(
              'Dropoff Location:',
              style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            Text(
              rental.dropLocation,
              style: GoogleFonts.poppins(fontSize: 14),
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // TODO: Implement Extend Rental Logic
                    },
                    icon: const Icon(Icons.timer),
                    label: const Text('Extend Rental'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // TODO: Implement End Rental Logic
                    },
                    icon: const Icon(Icons.stop),
                    label: const Text('End Rental'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
