import 'package:flutter/material.dart';
import 'package:workersandlist/Worker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Workers & List'),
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
  List<Worker> workers = [];
  final _nameController = TextEditingController();
  final _lastnameController = TextEditingController();
  final _ageController = TextEditingController();

  void _addWorker() {
    final name = _nameController.text;
    final lastname = _lastnameController.text;
    final age = int.tryParse(_ageController.text);

    if (name.isEmpty || lastname.isEmpty || age == null || age < 18) {
      _showErrorDialog('Por favor, llena todos los campos correctamente y asegúrate de que la edad sea mayor de 18 años.');
      return;
    }

    final id = workers.isEmpty ? 1 : workers.last.id + 1;

    setState(() {
      workers.add(Worker(id: id, name: name, lastname: lastname, age: age));
    });

    _nameController.clear();
    _lastnameController.clear();
    _ageController.clear();
  }

  void _removeLastWorker() {
    setState(() {
      if (workers.isNotEmpty) {
        workers.removeLast();
      }
    });
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Error'),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: "Nombre",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _lastnameController,
              decoration: InputDecoration(
                labelText: "Apellido",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _ageController,
              decoration: InputDecoration(
                labelText: "Edad",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _addWorker,
              child: Text("Agregar trabajador"),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _removeLastWorker,
              child: Text("Eliminar último trabajador"),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: workers.length,
                itemBuilder: (context, index) {
                  final worker = workers[index];
                  return ListTile(
                    title: Text('${worker.name} ${worker.lastname}'),
                    subtitle: Text('Edad: ${worker.age}, ID: ${worker.id}'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
