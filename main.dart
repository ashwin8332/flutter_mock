import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ROOT APP
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: DisplayPage());
  }
}

// DISPLAY PAGE (FIRST SCREEN)
class DisplayPage extends StatelessWidget {
  const DisplayPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Classio Restaurant")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("lib/assets/rest.png", height: 250),
            const SizedBox(height: 20),
            const Text(
              "Welcome to Classio Restaurant",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const MenuPage()),
          );
        },
      ),
    );
  }
}

// SECOND PAGE (MENU PAGE)
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  final List<Map<String, String>> data = const [
    {
      "name": "Rice cake Pudding",
      "price": "100",
      "image": "lib/assets/food1.png",
    },
    {"name": "Full meal", "price": "200", "image": "lib/assets/food2.png"},
    {"name": "Salad", "price": "300", "image": "lib/assets/food3.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Menu")),
      body: ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Image.asset(
              data[index]['image']!,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            title: Text(data[index]['name']!),
            subtitle: Text("₹${data[index]['price']}"),
          );
        },
      ),
    );
  }
}
