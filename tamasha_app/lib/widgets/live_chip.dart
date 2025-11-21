import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class LiveChip extends StatelessWidget {
  final String image;
  LiveChip({required this.image});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: EdgeInsets.only(right: 12),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: AssetImage(image),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.redLive,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text('LIVE', style: TextStyle(fontSize: 10)),
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text('Event Title', style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
