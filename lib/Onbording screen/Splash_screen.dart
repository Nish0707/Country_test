import 'package:flutter/material.dart';
import '../app routes/routes.dart';

class Splashscreen extends StatelessWidget {
  const Splashscreen({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(seconds: 2), () {
        Navigator.pushReplacementNamed(context, AppRoutes.home);
      });
    });

    return Scaffold(
      backgroundColor: Color(0xFF1A233A),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/world.png',
              width: MediaQuery.of(context).size.width * 1,

              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Icon(
                  Icons.public,
                  size: 120,
                  color: Colors.blue,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}