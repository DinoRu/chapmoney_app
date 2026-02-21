import 'package:flutter/material.dart';

class LoadingScreen extends StatelessWidget {
  final String? message;

  const LoadingScreen({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xff121212) : Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            const Center(child: Text('Chapmoney')),
            const Positioned(
              bottom: 32,
              left: 0,
              right: 0,
              child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
            ),
          ],
        ),
      ),
    );
  }
}
