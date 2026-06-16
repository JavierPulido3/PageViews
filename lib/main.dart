import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

// ─────────────────────────────────────────────
// MyApp: Punto de entrada de la aplicación
// ─────────────────────────────────────────────
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false, // Quita la cinta roja de "debug"
      title: 'PageView Demo',
      home: PageViewDemo(),
    );
  }
}

// ─────────────────────────────────────────────
// PageViewDemo: Pantalla principal con estado
// ─────────────────────────────────────────────
class PageViewDemo extends StatefulWidget {
  const PageViewDemo({super.key});

  @override
  State<PageViewDemo> createState() => _PageViewDemoState();
}

class _PageViewDemoState extends State<PageViewDemo> {
  // PageController: el "control remoto" del PageView.
  // Nos permite saber en qué página estamos y movernos entre ellas.
  final PageController _pageController = PageController();

  // Guarda el índice de la página actual (empieza en 0)
  int _currentPage = 0;

  // Lista de datos para cada página del onboarding.
  // En lugar de crear 3 pantallas distintas, usamos una sola plantilla
  // y le pasamos datos diferentes según el índice.
  final List<Map<String, dynamic>> _pages = [
    {
      "title": "¡Pide lo que quieras!",
      "desc": "Miles de productos a la puerta de tu casa en minutos.",
      "color": Colors.deepOrange,
      "icon": Icons.fastfood_rounded,
    },
    {
      "title": "Seguimiento en tiempo real",
      "desc": "Sigue a tu repartidor en el mapa desde el minuto uno.",
      "color": Colors.green,
      "icon": Icons.map_rounded,
    },
    {
      "title": "Pagos seguros",
      "desc": "Paga con tarjeta, efectivo o transferencia fácilmente.",
      "color": Colors.indigo,
      "icon": Icons.credit_card_rounded,
    },
  ];

  // ── dispose ──────────────────────────────────
  // Libera el PageController de la memoria cuando
  // la pantalla se destruye. Evita "memory leaks".
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // ── build ─────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        // Stack permite superponer widgets como capas
        children: [
          // ── CAPA 1: El PageView ─────────────────
          // PageView.builder es la versión eficiente:
          // solo construye la página visible, no todas a la vez.
          PageView.builder(
            controller: _pageController,

            // onPageChanged se dispara cada vez que el usuario
            // desliza y cambia de página. Actualizamos _currentPage
            // con setState para que los puntitos reaccionen.
            onPageChanged: (int page) {
              setState(() {
                _currentPage = page;
              });
            },

            itemCount: _pages.length, // Total de páginas: 3

            // itemBuilder construye cada página según su índice
            itemBuilder: (context, index) {
              final item = _pages[index];
              return Container(
                color: item["color"],
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Ícono grande centrado
                    Icon(item["icon"], size: 120, color: Colors.white),
                    const SizedBox(height: 30),

                    // Título de la página
                    Text(
                      item["title"],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 15),

                    // Descripción de la página
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Text(
                        item["desc"],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),

          // ── CAPA 2: Indicadores (puntitos) ──────
          // Positioned ubica este widget en la parte inferior de la pantalla
          Positioned(
            bottom: 60,
            left: 0,
            right: 0,
            child: Column(
              children: [
                // Fila de puntitos animados
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _pages.length,
                    (index) => AnimatedContainer(
                      // AnimatedContainer hace la transición suave (300ms)
                      // entre el puntito activo y los inactivos
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      height: 10,
                      // El puntito activo es más ancho (25px) que los demás (10px)
                      width: _currentPage == index ? 25 : 10,
                      decoration: BoxDecoration(
                        // El puntito activo es blanco brillante, los demás opacos
                        color: _currentPage == index
                            ? Colors.white
                            : Colors.white38,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Botón "Siguiente" / "¡Comenzar!"
                // Cambia de texto en la última página
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: _pages[_currentPage]["color"],
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    if (_currentPage < _pages.length - 1) {
                      // Anima el paso a la siguiente página
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                    } else {
                      // En la última página muestra un mensaje de bienvenida
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('¡Bienvenido a la app! 🎉'),
                          backgroundColor: Colors.black87,
                        ),
                      );
                    }
                  },
                  child: Text(
                    _currentPage < _pages.length - 1
                        ? 'Siguiente →'
                        : '¡Comenzar!',
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}