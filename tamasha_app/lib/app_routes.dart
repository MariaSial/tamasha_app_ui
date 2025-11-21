import 'package:flutter/material.dart';
import 'package:tamasha_app/screens/library_screen.dart';
import 'package:tamasha_app/screens/live_tv_screen.dart';
import 'package:tamasha_app/screens/more_screens.dart';
import 'screens/home_screen.dart';
import 'screens/player_screen.dart';

class AppRoutes {
  static const home = '/';
  static const live = '/live';
  static const library = '/library';
  static const more = '/more';
  static const player = '/player';

  static Route<dynamic> generate(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      case live:
        return MaterialPageRoute(builder: (_) => LiveTvScreen());
      case library:
        return MaterialPageRoute(builder: (_) => LibraryScreen());
      case more:
        return MaterialPageRoute(builder: (_) => MoreScreen());
      case player:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(builder: (_) => PlayerScreen(data: args));
      default:
        return MaterialPageRoute(builder: (_) => HomeScreen());
    }
  }
}
