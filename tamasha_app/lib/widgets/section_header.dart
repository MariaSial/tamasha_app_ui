import 'package:flutter/material.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  SectionHeader(this.title);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          TextButton(onPressed: () {}, child: Text('View More')),
        ],
      ),
    );
  }
}
