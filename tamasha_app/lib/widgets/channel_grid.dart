import 'package:flutter/material.dart';

class ChannelGrid extends StatelessWidget {
  final List<String> logos;
  ChannelGrid({required this.logos});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1,
        ),
        itemCount: logos.length,
        itemBuilder: (_, i) =>
            CircleAvatar(backgroundImage: AssetImage(logos[i]), radius: 28),
      ),
    );
  }
}
