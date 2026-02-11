import 'package:flutter/material.dart';

void main() {
  runApp(const AppFloreria());
}

class AppFloreria extends StatelessWidget {
  const AppFloreria({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Cliente(),
    );
  }
} // Fin aplicacion Floreria

class Cliente extends StatelessWidget {
  const Cliente({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Floreria Silva - 2,3 flores - 6º J',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFD1C4E9), // Lila pastel
        leading: IconButton(
          icon: const Icon(
            Icons.camera_alt,
            color: Color.fromARGB(255, 240, 250, 255),
          ),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.local_florist,
              color: Color.fromARGB(255, 97, 55, 124),
            ),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(
              Icons.auto_awesome_outlined,
              color: Color.fromARGB(255, 60, 13, 92),
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Tarjeta 1
            UserCard(
              title: 'Justin Bieber',
              subtitle: 'Pedido: bergeras',
              imageUrl:
                  'https://raw.githubusercontent.com/SilvaLizet/Imagenes-para-flutter-6J---11-02-2026/refs/heads/main/cliente2.jpg',
            ),
            SizedBox(height: 12), // Espacio entre tarjetas
            // Tarjeta 2
            UserCard(
              title: 'Jebus Virgen Terrazas',
              subtitle: 'Pedido: Rosa sencilla',
              imageUrl:
                  'https://raw.githubusercontent.com/SilvaLizet/Imagenes-para-flutter-6J---11-02-2026/refs/heads/main/cliente.jpg',
            ),
            SizedBox(height: 12),
            // Tarjeta 3
            UserCard(
              title: 'Pomponio Suarez',
              subtitle: 'Pedido: Ramo de Rosas Rojas',
              imageUrl:
                  'https://raw.githubusercontent.com/SilvaLizet/Imagenes-para-flutter-6J---11-02-2026/refs/heads/main/cliente4.jpg',
            ),
          ],
        ),
      ),
    );
  }
} // Fin clase Cliente

class UserCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imageUrl;

  const UserCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFD1C4E9), // Lila pastel
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 4,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 10,
        ),
        leading: CircleAvatar(
          backgroundImage: NetworkImage(imageUrl),
          radius: 25,
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.white70)),
        trailing: const Icon(
          Icons.favorite,
          color: Color.fromARGB(255, 140, 109, 150),
        ),
      ),
    );
  }
}
