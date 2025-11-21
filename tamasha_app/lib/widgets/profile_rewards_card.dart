import 'package:flutter/material.dart';

class ProfileRewardsCard extends StatelessWidget {
  final String name;
  final String memberSince;
  final int coins;
  final String coinsValue;
  final String levelText;
  final VoidCallback? onRedeem;

  const ProfileRewardsCard({
    Key? key,
    required this.name,
    required this.memberSince,
    required this.coins,
    required this.coinsValue,
    required this.levelText,
    this.onRedeem,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Gradient gradient = const LinearGradient(
      colors: [Color(0xFF0E2940), Color(0xFF2B1938)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return Container(
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black45, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: Colors.white12,
            backgroundImage: const AssetImage('assets/images/hero.jpg'),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  memberSince,
                  style: const TextStyle(fontSize: 12, color: Colors.white70),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white12,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.monetization_on,
                        color: Colors.amber,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '$coins coins',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          coinsValue,
                          style: const TextStyle(
                            color: Colors.white60,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          children: const [
                            Icon(
                              Icons.emoji_events,
                              color: Colors.amberAccent,
                              size: 20,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'Level 1',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        InkWell(
                          onTap:
                              null, // wrapped below by GestureDetector if onRedeem provided
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: onRedeem,
                                child: Row(
                                  children: const [
                                    Text(
                                      'Redeem',
                                      style: TextStyle(color: Colors.white70),
                                    ),
                                    SizedBox(width: 6),
                                    Icon(
                                      Icons.arrow_forward_ios,
                                      size: 12,
                                      color: Colors.white70,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
