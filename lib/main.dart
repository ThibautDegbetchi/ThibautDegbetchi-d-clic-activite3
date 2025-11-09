import 'package:flutter/material.dart';
import 'redacteur_interface.dart';
import 'database_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseManager.instance.initialisation();
  runApp(const MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestion des rédacteurs',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const GestionRedacteursPage(),
    );
  }
}

class GestionRedacteursPage extends StatelessWidget {
  const GestionRedacteursPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: const Text('Gestion des rédacteurs',style: TextStyle(color: Colors.white),),
        leading: IconButton(
          icon: const Icon(Icons.menu,color: Colors.white,),
          onPressed: () {
            // Action pour le menu
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search,color: Colors.white,),
            onPressed: () {
              // Action pour la recherche
            },
          ),
        ],
      ),
      body: const RedacteurInterface(),
    );
  }
}
