import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Quita la banda de debug
      title: 'Práctica Flutter',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo, // Color de tu elección
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // Variable dinámica para el contador
  int _counter = 0;

  void _incrementCounter() => setState(() => _counter++);
  void _decrementCounter() => setState(() => _counter > 0 ? _counter-- : 0);
  void _resetCounter() => setState(() => _counter = 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // a. AppBar con color y Título personalizado
      appBar: AppBar(
        title: const Text('Aplicación Moncada'), // Reemplaza con tu ApellidoPaterno
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      
      // b. Cuerpo del Scaffold con los textos requeridos
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Moncada.ApellidoMaterno', // Reemplaza con tus apellidos
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w300),
            ),
            const Text(
              'Contador de clics en Flutter',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              '$_counter', // iii. Número dinámico
              style: const TextStyle(fontSize: 80, fontWeight: FontWeight.w100),
            ),
          ],
        ),
      ),

      // c. 3 FloatingActionButtons
      // Usamos un Row para agruparlos al final
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Botón Decrementar
          FloatingActionButton(
            onPressed: _decrementCounter,
            tooltip: 'Restar 1',
            child: const Icon(Icons.remove),
          ),
          // Botón Reset
          FloatingActionButton(
            onPressed: _resetCounter,
            tooltip: 'Reiniciar',
            child: const Icon(Icons.refresh),
          ),
          // Botón Incrementar
          FloatingActionButton(
            onPressed: _incrementCounter,
            tooltip: 'Sumar 1',
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}