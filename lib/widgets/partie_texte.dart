import 'package:flutter/material.dart';

class PartieTexte extends StatelessWidget {
  const PartieTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(20),
      child: Text(
        "Magazine Infos est votre source d’actualité numérique. "
            "Il propose des articles variés sur la technologie, la mode, la presse, "
            "la culture et bien plus encore.",
        style: TextStyle(fontSize: 14, height: 1.5),
      ),
    );
  }
}
