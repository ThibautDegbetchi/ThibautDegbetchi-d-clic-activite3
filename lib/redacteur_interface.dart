import 'package:flutter/material.dart';
import 'redacteur.dart';
import 'database_manager.dart';

class RedacteurInterface extends StatefulWidget {
  const RedacteurInterface({super.key});

  @override
  State<RedacteurInterface> createState() => _RedacteurInterfaceState();
}

class _RedacteurInterfaceState extends State<RedacteurInterface> {
  final _nomController = TextEditingController();
  final _prenomController = TextEditingController();
  final _emailController = TextEditingController();
  List<Redacteur> _redacteurs = [];
  final dbManager = DatabaseManager.instance;

  @override
  void initState() {
    super.initState();
    _refreshRedacteurs();
  }

  Future<void> _refreshRedacteurs() async {
    final data = await dbManager.getAllRedacteurs();
    setState(() {
      _redacteurs = data;
    });
  }

  Future<void> _addRedacteur() async {
    if (_nomController.text.isEmpty ||
        _prenomController.text.isEmpty ||
        _emailController.text.isEmpty) {
      // Afficher un message d'erreur ou ignorer
      return;
    }

    final newRedacteur = Redacteur.sansId(
      nom: _nomController.text,
      prenom: _prenomController.text,
      email: _emailController.text,
    );

    await dbManager.insertRedacteur(newRedacteur);

    // Réinitialiser les champs de texte
    _nomController.clear();
    _prenomController.clear();
    _emailController.clear();

    // Rafraîchir la liste
    _refreshRedacteurs();
  }

  Future<void> _deleteRedacteur(int id) async {
    await dbManager.deleteRedacteur(id);
    _refreshRedacteurs();
  }

  // Fonction pour afficher un dialogue de modification (simplifié)
  void _showEditDialog(Redacteur redacteur) {
    final editNomController = TextEditingController(text: redacteur.nom);
    final editPrenomController = TextEditingController(text: redacteur.prenom);
    final editEmailController = TextEditingController(text: redacteur.email);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Modifier le Rédacteur'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: editNomController, decoration: const InputDecoration(labelText: 'Nom')),
              TextField(controller: editPrenomController, decoration: const InputDecoration(labelText: 'Prénom')),
              TextField(controller: editEmailController, decoration: const InputDecoration(labelText: 'Email')),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () async {
                final updatedRedacteur = Redacteur(
                  id: redacteur.id,
                  nom: editNomController.text,
                  prenom: editPrenomController.text,
                  email: editEmailController.text,
                );
                await dbManager.updateRedacteur(updatedRedacteur);
                _refreshRedacteurs();
                Navigator.pop(context);
              },
              child: const Text('Enregistrer'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: _nomController,
                decoration: const InputDecoration(labelText: 'Nom'),
              ),
              TextField(
                controller: _prenomController,
                decoration: const InputDecoration(labelText: 'Prénom'),
              ),
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                onPressed: _addRedacteur,
                icon: const Icon(Icons.add,color: Colors.white,),
                label: const Text('Ajouter un Rédacteur',style: TextStyle(color: Colors.white),),
                style: ButtonStyle(
                  backgroundColor: WidgetStateColor.resolveWith((states) => Colors.pink),),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: _redacteurs.length,
            itemBuilder: (context, index) {
              final redacteur = _redacteurs[index];
              return ListTile(
                title: Text('${redacteur.nom} ${redacteur.prenom}'),
                subtitle: Text(redacteur.email),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () => _showEditDialog(redacteur),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteRedacteur(redacteur.id!),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
