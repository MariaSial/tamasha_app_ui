import 'package:flutter/material.dart';
import 'package:tamasha_app/top_status_bar.dart';
import 'package:tamasha_app/widgets/bottom_navbar.dart';

import '../widgets/channel_grid.dart';

class LiveTvScreen extends StatefulWidget {
  @override
  State<LiveTvScreen> createState() => _LiveTvScreenState();
}

class _LiveTvScreenState extends State<LiveTvScreen> {
  int _currentIndex = 0;

  void _onNavTap(int idx) {
    setState(() => _currentIndex = idx);
    if (idx == 1) Navigator.pushNamed(context, '/live');
    if (idx == 2) Navigator.pushNamed(context, '/library');
    if (idx == 3) Navigator.pushNamed(context, '/more');
  }

  @override
  Widget build(BuildContext context) {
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
      body: Column(
        children: [
          // player preview
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black,
                image: DecorationImage(
                  image: AssetImage("assets/images/h2.png"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Center(child: Icon(Icons.play_arrow, size: 64)),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'LIVE',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    SizedBox(width: 12),
                    Text(
                      'Ten Sports',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.favorite_border),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.thumb_up_alt_outlined),
                    ),
                    IconButton(onPressed: () {}, icon: Icon(Icons.share)),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 8),
                  ChannelGrid(logos: logos),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: _onNavTap,
      ),
    );
  }
}
