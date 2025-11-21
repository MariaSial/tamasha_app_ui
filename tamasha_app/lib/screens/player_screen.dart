import 'package:flutter/material.dart';

class PlayerScreen extends StatelessWidget {
  final Map<String, dynamic>? data;
  PlayerScreen({this.data});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(data?['title'] ?? 'Player')),
      body: Column(
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Container(
              color: Colors.black,
              child: Center(child: Icon(Icons.play_arrow, size: 72)),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              'Match / Episode details here',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
