import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Lottie.asset(
            'assets/lottie/loading_chakra.json',
            width: 160,
            height: 160,
          ),
          const SizedBox(height: 12),
          const Text('Loading...'),
        ],
      ),
    );
  }
}
