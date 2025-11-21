import 'package:flutter/material.dart';

class HeroCarousel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      child: PageView(
        children: [
          HeroTile('assets/images/hero.jpg'),
          HeroTile('assets/images/hero.jpg'),
          HeroTile('assets/images/hero.jpg'),
        ],
      ),
    );
  }
}

class HeroTile extends StatelessWidget {
  final String asset;
  HeroTile(this.asset);
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        image: DecorationImage(image: AssetImage(asset)),
      ),
    );
  }
}
