import 'package:flutter/material.dart';
import 'package:tamasha_app/top_status_bar.dart';
import 'package:tamasha_app/widgets/bottom_navbar.dart';
import 'package:tamasha_app/widgets/channel_grid.dart';
import 'package:tamasha_app/widgets/hero_carousel.dart';
import 'package:tamasha_app/widgets/horizontal_card_list.dart';
import 'package:tamasha_app/widgets/live_chip.dart';
import 'package:tamasha_app/widgets/section_header.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  void _onNavTap(int idx) {
    setState(() => _currentIndex = idx);
    if (idx == 1) Navigator.pushNamed(context, '/live');
    if (idx == 2) Navigator.pushNamed(context, '/library');
    if (idx == 3) Navigator.pushNamed(context, '/more');
  }

  @override
  Widget build(BuildContext context) {
    final posters = [
      'assets/images/m1.jpg',
      'assets/images/m2.jpg',
      'assets/images/m3.jpg',
    ];
    final lives = ['assets/images/l1.jpg', 'assets/images/l1.jpg'];
    final logos = [
      'assets/images/h1.png',
      'assets/images/h2.png',
      'assets/images/h3.png',
      'assets/images/h4.jpg',
      'assets/images/h5.jpg',
      'assets/images/h6.png',
      'assets/images/h7.png',
      'assets/images/h8.jpg',
      'assets/images/h9.jpg',
      'assets/images/h10.jpg',
    ];

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(64),
        child: TopStatusBar(),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeroCarousel(),
            SectionHeader('All Movies'),
            HorizontalCardList(images: posters),
            SectionHeader('Live Sports'),
            Container(
              height: 150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.only(left: 16),
                itemCount: lives.length,
                itemBuilder: (_, i) => LiveChip(image: lives[i]),
              ),
            ),
            SectionHeader('Pakistani Movies'),
            HorizontalCardList(images: posters),
            SizedBox(height: 12),
            SectionHeader('Live TV'),
            ChannelGrid(logos: logos),
            SizedBox(height: 80),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: _onNavTap,
      ),
    );
  }
}
