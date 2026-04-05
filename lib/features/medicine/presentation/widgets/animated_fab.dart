import 'package:flutter/material.dart';

class AnimatedFAB extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isLoading;
  const AnimatedFAB({super.key, required this.onPressed, this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: isLoading ? 56 : 72,
      height: isLoading ? 56 : 72,
      child: FloatingActionButton(
        onPressed: onPressed,
        child: isLoading
            ? const CircularProgressIndicator(color: Colors.white)
            : const Icon(Icons.add),
      ),
    );
  }
}
