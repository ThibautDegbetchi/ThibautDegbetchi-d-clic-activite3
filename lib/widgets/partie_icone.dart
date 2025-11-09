import 'package:flutter/material.dart';

class PartieIcone extends StatelessWidget {
  const PartieIcone({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _iconeElement(Icons.phone, "TEL"),
          _iconeElement(Icons.email, "MAIL"),
          _iconeElement(Icons.share, "PARTAGE"),
        ],
      ),
    );
  }

  Widget _iconeElement(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.pink),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(color: Colors.pink)),
      ],
    );
  }
}
