import 'package:flutter/material.dart';

void main() => runApp(const AppPapeleriaCometa());

class AppPapeleriaCometa extends StatelessWidget {
  const AppPapeleriaCometa({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Papeleria Cometa Alvarado',
      home: ProductosFilaColumna(),
    );
  }
} // Fin AppPapeleriaCometa

class ProductosFilaColumna extends StatelessWidget {
  const ProductosFilaColumna({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Papelería Cometa Alvarado',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue[900],
        leading: const Icon(
          Icons.kitesurfing,
          color: Colors.white,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu_book, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.print, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.account_circle, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      backgroundColor: Colors.purple[50],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // Fila 1: Azul claro y Morado claro
              Expanded(
                child: Row(
                  children: [
                    _crearCategoria(Icons.edit, "Lápices", Colors.blue[400]!),
                    const SizedBox(width: 20),
                    _crearCategoria(Icons.auto_stories, "Libretas", Colors.purple[300]!),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Fila 2: Morado claro y Azul claro
              Expanded(
                child: Row(
                  children: [
                    _crearCategoria(Icons.architecture, "Geometría", Colors.purple[300]!),
                    const SizedBox(width: 20),
                    _crearCategoria(Icons.color_lens, "Pinturas", Colors.blue[400]!),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Fila 3: Azul claro y Morado claro
              Expanded(
                child: Row(
                  children: [
                    _crearCategoria(Icons.content_cut, "Tijeras", Colors.blue[400]!),
                    const SizedBox(width: 20),
                    _crearCategoria(Icons.backpack, "Mochilas", Colors.purple[300]!),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _crearCategoria(IconData icono, String nombre, Color colorFondo) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: colorFondo,
          borderRadius: BorderRadius.circular(30),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icono, size: 50, color: Colors.white),
            const SizedBox(height: 12),
            Text(
              nombre,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
} // Fin clase ProductosFilaColumna