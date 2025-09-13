import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            //nome
            Row(
              children: [
                Icon(Icons.account_circle, size: 15),
                Text("Nome:", style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            Text("Tati Quebra Barraco "),
            SizedBox(height: 10), // Espaço entre blocos
            Container(
              decoration: BoxDecoration(
                color: Colors.pinkAccent,
                borderRadius: BorderRadius.circular(10),
              ),
              height: 250,
              padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),

              child: Scrollbar(
                thumbVisibility: true,

                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    textAlign: TextAlign.justify,
                    "Lorem ipsum dolor sit amet, consectetur adipisZcing elit. Donec tempor commodo lacus, a dignissim urna semper feugiat. Aenean eu accumsan lorem. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia curae; Praesent et risus lacus.\n\nDonec lacinia mi dui, in sollicitudin elit eleifend non. Nullam in viverra risus. Maecenas et nisl ac lectus semper tincidunt. Sed sodales a odio quis faucibus.",
                  ),
                ),
              ),
            ),
            SizedBox(height: 20), // Espaço entre blocos
            // idade
            Row(
              children: [
                Icon(Icons.mail, size: 15),
                Text("Email:", style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            Text("late@TatiQuebraBarraco.edu.br "),
            SizedBox(height: 20), // Espaço entre blocos
            //Endereço
            Row(
              children: [
                Icon(Icons.place, size: 15),
                Text(
                  "Endereço:",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Text("Rua Gaiola da quebrada , nº 666 "),
            SizedBox(height: 20), // Espaço entre blocos
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
