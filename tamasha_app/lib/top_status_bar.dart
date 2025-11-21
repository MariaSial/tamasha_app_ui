import 'package:flutter/material.dart';

class TopStatusBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      color: Colors.transparent,
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: Colors.white12,
            child: Text('T', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'WiFi Mode',
                  style: TextStyle(fontSize: 12, color: Colors.white70),
                ),
                Text(
                  'Not Subscribed',
                  style: TextStyle(fontSize: 11, color: Colors.white38),
                ),
              ],
            ),
          ),
          Icon(Icons.search),
          SizedBox(width: 10),
          Icon(Icons.notifications_none),
          SizedBox(width: 6),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(56);
}
