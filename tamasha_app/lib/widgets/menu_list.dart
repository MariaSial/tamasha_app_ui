import 'package:flutter/material.dart';

class MenuList extends StatelessWidget {
  const MenuList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final items = <_MenuItem>[
      _MenuItem(
        'Subscription Packages',
        Icons.shopping_bag,
        () => Navigator.pushNamed(context, '/packages'),
      ),
      _MenuItem(
        'Watch History',
        Icons.history,
        () => Navigator.pushNamed(context, '/history'),
      ),
      _MenuItem(
        'My Rewards',
        Icons.card_giftcard,
        () => Navigator.pushNamed(context, '/rewards'),
      ),
      _MenuItem(
        'Promo',
        Icons.local_offer,
        () => Navigator.pushNamed(context, '/promo'),
      ),
      _MenuItem(
        'Invite Friends',
        Icons.person_add_alt,
        () => Navigator.pushNamed(context, '/invite'),
      ),
      _MenuItem(
        'Terms & Conditions',
        Icons.description,
        () => Navigator.pushNamed(context, '/terms'),
      ),
    ];

    return Column(
      children: items.map((mi) {
        return Column(
          children: [
            ListTile(
              leading: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(mi.icon, color: Colors.white70),
              ),
              title: Text(
                mi.title,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.white54,
              ),
              onTap: mi.onTap,
            ),
            const Divider(color: Colors.white10, height: 0),
          ],
        );
      }).toList(),
    );
  }
}

class _MenuItem {
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  _MenuItem(this.title, this.icon, this.onTap);
}
