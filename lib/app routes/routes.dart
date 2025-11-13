

import 'package:flutter/material.dart';
import 'package:country_task/Onbording screen/Splash_screen.dart';
import '../Controller/bot.dart';
import '../Model/country_model.dart';
import '../screen/home.dart';
import '../screen/details.dart';


class AppRoutes {
  static const String splashscreen = '/';
  static const String home = '/home';
  static const String chatBot ='/chatbot';
  static const String details = '/details';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splashscreen:
        return MaterialPageRoute(builder: (_) => const Splashscreen());
      case home:
        return MaterialPageRoute(builder: (_) => const Home());
      case chatBot:
        return MaterialPageRoute(builder: (_) => const ChatBotScreen());
      case details:
        final args = settings.arguments as Country;
        return MaterialPageRoute(
          builder: (_) => Details(country: args),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('404: Page Not Found')),
          ),
        );
    }
  }
}