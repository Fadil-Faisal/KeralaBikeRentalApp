/*import 'package:flutter/material.dart';
import '../models/bike_models.dart';
import '../widgets/horizontal_scooter_card.dart';
import '../utils/colors.dart';

class CompanySection extends StatelessWidget {
  final String companyName;
  final List<BikeModel> scooters;
  final Function(BikeModel) onScooterTap;

  const CompanySection({
    Key? key,
    required this.companyName,
    required this.scooters,
    required this.onScooterTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 21),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            child: Text(
              companyName,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.gold),
            ),
          ),
          SizedBox(
            height: 200,
            child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: scooters.length,
                itemBuilder: (c, idx) => HorizontalScooterCard(
                    scooter: scooters[idx], onTap: () => onScooterTap(scooters[idx]))),
          ),
        ],
      ),
    );
  }
}
*/