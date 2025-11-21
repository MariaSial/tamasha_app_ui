import 'package:flutter/material.dart';
import 'poster_card.dart';

class HorizontalCardList extends StatelessWidget {
  final List<String> images;
  HorizontalCardList({required this.images});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      padding: EdgeInsets.only(left: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: images.length,
        itemBuilder: (_, i) => PosterCard(image: images[i]),
      ),
    );
  }
}
