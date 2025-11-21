import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class PosterCard extends StatelessWidget {
  final String image;
  final double width;
  PosterCard({required this.image, this.width = 120});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      margin: EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: width * 1.5,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: AppColors.card,
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(height: 6),
          Text('Title', style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 4),
          Text(
            '1h 52m • Urdu',
            style: TextStyle(color: Colors.white60, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
