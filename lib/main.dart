import 'package:flutter/material.dart';

import 'foodMenu.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Thirawat Phothiwawang',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: '6806022510351'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<foodMenu> menu = [
    foodMenu("กระเพราไก่", "50บาท"),
    foodMenu("กระเพราหมู", "50บาท"),
    foodMenu("กระเพราหมึก", "70บาท"),
    foodMenu("กระเพรากุ้ง", "70บาท"),
    foodMenu("กระเพราหมูกรอบ", "60บาท"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: ListView.builder(
          itemCount: menu.length,
          itemBuilder: (BuildContext context, int index) {
            foodMenu food = menu[index];
            return ListTile(
              leading: Icon(Icons.add_shopping_cart_outlined),
              title: Text(
                "เมนูที่ ${index + 1}",
                style: TextStyle(fontSize: 15),
              ),
              subtitle: Text(
                food.name + "ราคา" + food.price,
                style: TextStyle(fontSize: 15, color: Colors.blueAccent),
              ),
            );
          },
        ),
      ),
    );
  }
}
