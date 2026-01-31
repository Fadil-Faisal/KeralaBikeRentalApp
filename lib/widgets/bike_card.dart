/*import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/bike_models.dart';
import '../utils/colors.dart';

class BikeCard extends StatelessWidget {
  final BikeModel bike;
  final VoidCallback onTap;

  const BikeCard({Key? key, required this.bike, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.white,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      shadowColor: AppColors.gold.withOpacity(0.13),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bike Image
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
              child: CachedNetworkImage(
                imageUrl: bike.imageUrl,
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(height: 120, color: AppColors.gold.withOpacity(0.17)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(13),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(bike.name,
                    style: GoogleFonts.inter(
                      fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.gold
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(bike.brand,
                    style: GoogleFonts.inter(fontSize: 13, color: AppColors.bronze),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: AppColors.bronze, size: 16),
                      const SizedBox(width: 3),
                      Text(bike.area, style: GoogleFonts.inter(fontSize: 12, color: AppColors.dark)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('₹${bike.hourlyRate.toStringAsFixed(0)}/hr',
                          style: GoogleFonts.inter(fontSize: 15, color: AppColors.gold, fontWeight: FontWeight.bold)),
                        Text('${bike.batteryRange.toStringAsFixed(0)}km range',
                          style: GoogleFonts.inter(fontSize: 12, color: AppColors.bronze)),
                      ]),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                        decoration: BoxDecoration(
                          color: bike.isAvailable ? AppColors.gold : AppColors.error,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          bike.isAvailable ? 'Available' : 'Booked',
                          style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}*/
