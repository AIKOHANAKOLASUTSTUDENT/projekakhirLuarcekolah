import 'package:flutter/material.dart';

class HeaderWidget extends StatelessWidget {
  final String imagePath;

  const HeaderWidget({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFE082),
        border: Border.all(color: const Color(0xFFFFE082), width: 10),
        borderRadius: BorderRadius.circular(40), // Tambah border radius di sini
      ),
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Center(child: Image.asset(imagePath, height: 100)),
    );
  }
}
