import 'package:flutter/material.dart';
import 'package:tamasha_app/widgets/menu_list.dart';
import 'package:tamasha_app/widgets/profile_rewards_card.dart';
import 'package:tamasha_app/widgets/subscription_tile.dart';
import '../../widgets/bottom_navbar.dart'; // adjust path if your project structure differs
import '../../top_status_bar.dart';

class MoreScreen extends StatefulWidget {
  const MoreScreen({Key? key}) : super(key: key);

  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> {
  int _currentIndex = 3; // More tab active

  void _onNavTap(int idx) {
    setState(() => _currentIndex = idx);
    if (idx == 0) Navigator.pushNamed(context, '/');
    if (idx == 1) Navigator.pushNamed(context, '/live');
    if (idx == 2) Navigator.pushNamed(context, '/library');
    // idx == 3 -> already here
  }

  void _onLogout() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              // TODO: replace with real logout logic
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Logged out (demo)')),
              );
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // dummy/static data (replace with real data later)
    const userName = 'Saad Salman Malik';
    const memberSince = 'Member Since Jul 2019';
    const coins = 80;
    const coinsValue = 'PKR 4 ≈';
    const levelText = 'Achieved Level 1';
    const remainingMins = 358;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64),
        child: TopStatusBar(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ProfileRewardsCard(
                  name: userName,
                  memberSince: memberSince,
                  coins: coins,
                  coinsValue: coinsValue,
                  levelText: levelText,
                  onRedeem: () => Navigator.pushNamed(context, '/rewards'),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SubscriptionTile(
                  subscriptionTitle: 'Tamasha Subscription',
                  planName: 'Daily Reward Package',
                  expiryText: 'Expiry: 12 Sep 2025',
                  remainingMins: remainingMins,
                ),
              ),
              const SizedBox(height: 18),
              const MenuList(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: _onNavTap,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _onLogout,
        mini: true,
        backgroundColor: Colors.redAccent,
        child: const Icon(Icons.logout),
        tooltip: 'Logout',
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endTop,
    );
  }
}
