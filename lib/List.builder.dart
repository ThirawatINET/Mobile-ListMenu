import 'package:flutter/material.dart';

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
  int number = 0;

  void _incrementCounter() {
    setState(() {
      number++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: ListView.builder(
          itemCount: 10,
          itemBuilder: (BuildContext context, int index) {
            return ListTile(title: Text("เมนูที่ $index"));
          },
        ),
      ),
      // floatingActionButton: FloatingActionButton(
      // onPressed: _incrementCounter,
      // tooltip: 'Increment',
      // child: const Icon(Icons.add),
      // ),
    );
  }

  List<Widget> getData(int countList) {
    List<Widget> data = [];
    ///////////////////////////////
    data.add(
      const Text(
        'List กดปุ่มจำนวนกี่ครั้งแล้ว',
        style: TextStyle(fontSize: 30, color: Colors.red),
      ),
    );
    data.add(
      Text('$number', style: const TextStyle(fontSize: 40, color: Colors.red)),
    );
    ///////////////////////////////////
    for (int i = 1; i <= countList; i++) {
      var menu = ListTile(
        title: Text(
          'เมนูที่ $i',
          style: TextStyle(fontSize: 30, color: Colors.red),
        ),
        subtitle: Text("หัวข้อย่อย"),
      );

      data.add(menu);
    }

    return data;
  }
}
