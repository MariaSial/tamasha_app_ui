import 'package:flutter/material.dart';
import 'package:tamasha_app/top_status_bar.dart';
import 'package:tamasha_app/widgets/bottom_navbar.dart';

class LibraryScreen extends StatefulWidget {
  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  int _currentIndex = 0;

  void _onNavTap(int idx) {
    setState(() => _currentIndex = idx);
    if (idx == 1) Navigator.pushNamed(context, '/live');
    if (idx == 2) Navigator.pushNamed(context, '/library');
    if (idx == 3) Navigator.pushNamed(context, '/more');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(64),
        child: TopStatusBar(),
      ),
      body: Center(child: Text('My Library')),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: _onNavTap,
      ),
    );
  }
}
