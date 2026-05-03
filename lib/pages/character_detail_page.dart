import 'package:flutter/material.dart';
import 'package:flutter_application_2/routing/routes.dart';
import '../models/character.dart';

class CharacterDetailPage extends StatelessWidget {
  final int characterId;
  const CharacterDetailPage({super.key, required this.characterId});

  void _showDeleteDialog(BuildContext context, String name) {
    showDialog(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: const Text('Confirmar borrado'),
        content: Text('¿Estás seguro de que quieres borrar a $name?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CANCELAR'),
          ),
          TextButton(
            onPressed: () {
              characters.removeWhere((c) => c.id == characterId);
              Navigator.pop(context); 
              Navigator.pushNamedAndRemoveUntil(
                context, Routes.home, (route) => false, 
                arguments: "Usuario" 
              );
            },
            child: const Text('BORRAR', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final character = characters.firstWhere((c) => c.id == characterId);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detalle Personaje"),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => _showDeleteDialog(context, character.name),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header con el nombre en fondo amarillo
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Colors.amber,
              child: Text(
                character.name,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 16),
            // Imagen con efecto Hero
            Hero(
              tag: 'character_${character.id}',
              child: Container(
                width: double.infinity,
                height: 250,
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(12),
                  image: character.imagePath.isNotEmpty
                      ? DecorationImage(
                          image: AssetImage(character.imagePath),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: character.imagePath.isEmpty
                    ? const Icon(Icons.person, size: 80)
                    : null,
              ),
            ),
            const SizedBox(height: 24),
            // Información del personaje
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // País
                  Row(
                    children: [
                      const Text(
                        'Origen: ',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        character.country,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Años de vida
                  Row(
                    children: [
                      const Text(
                        'Años de vida: ',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${character.age} años',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Descripción
                  const Text(
                    'Descripción:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      character.description,
                      style: const TextStyle(fontSize: 14, height: 1.6),
                      textAlign: TextAlign.justify,
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
