import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AgroMentor',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        title: const Text(
          'AgroMentor',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF2E7D32),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  Text(
                    'AgroMentor',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'El saber de la tierra al alcance de todos',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.warning_amber, color: Colors.orange),
                  SizedBox(width: 8),
                  Text(
                    'Hasta 30% de pérdida evitable',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Nuestros Módulos',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const ModuloCard(
              icono: '🎓',
              titulo: 'Academia Técnica',
              descripcion: 'Cursos sobre café, papa, arveja y hortalizas.',
              color: Color(0xFFE8F5E9),
            ),
            const ModuloCard(
              icono: '🛒',
              titulo: 'Marketplace Regional',
              descripcion: 'Insumos agrícolas conectados a tiendas municipales.',
              color: Color(0xFFFFF3E0),
            ),
            const ModuloCard(
              icono: '👨‍🌾',
              titulo: 'Consultoría Experta',
              descripcion: 'Asesorías con ingenieros agrónomos.',
              color: Color(0xFFE3F2FD),
            ),
            const ModuloCard(
              icono: '🤖',
              titulo: 'Diagnóstico con IA',
              descripcion: 'Identifica enfermedades del cultivo con una foto.',
              color: Color(0xFFF3E5F5),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AcademiaScreen()),
                );
              },
              icon: const Icon(Icons.school),
              label: const Text('Ver Academia de Cursos'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E7D32),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ModuloCard extends StatelessWidget {
  final String icono;
  final String titulo;
  final String descripcion;
  final Color color;

  const ModuloCard({
    super.key,
    required this.icono,
    required this.titulo,
    required this.descripcion,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Text(icono, style: const TextStyle(fontSize: 36)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  descripcion,
                  style: const TextStyle(fontSize: 13, color: Colors.black54),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AcademiaScreen extends StatelessWidget {
  const AcademiaScreen({super.key});

  final List<Map<String, dynamic>> cursos = const [
    {
      'titulo': 'Manejo integral del cultivo de Papa',
      'experto': 'Ing. Ramírez',
      'duracion': '4 horas',
      'icono': '🥔',
    },
    {
      'titulo': 'Buenas prácticas en café de altura',
      'experto': 'Ing. Torres',
      'duracion': '3 horas',
      'icono': '☕',
    },
    {
      'titulo': 'Control de plagas en arveja',
      'experto': 'Ing. Melo',
      'duracion': '2.5 horas',
      'icono': '🌿',
    },
    {
      'titulo': 'Producción de hortalizas orgánicas',
      'experto': 'Ing. Díaz',
      'duracion': '5 horas',
      'icono': '🥦',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        title: const Text(
          'Academia AgroMentor',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: cursos.length,
        itemBuilder: (context, index) {
          final curso = cursos[index];
          return CursoCard(curso: curso);
        },
      ),
    );
  }
}

class CursoCard extends StatefulWidget {
  final Map<String, dynamic> curso;

  const CursoCard({super.key, required this.curso});

  @override
  State<CursoCard> createState() => _CursoCardState();
}

class _CursoCardState extends State<CursoCard> {
  int _calificacion = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(widget.curso['icono'],
                  style: const TextStyle(fontSize: 32)),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  widget.curso['titulo'],
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.person, size: 16, color: Colors.green),
              const SizedBox(width: 4),
              Text(widget.curso['experto'],
                  style: const TextStyle(fontSize: 13, color: Colors.black54)),
              const Spacer(),
              const Icon(Icons.access_time, size: 16, color: Colors.orange),
              const SizedBox(width: 4),
              Text(widget.curso['duracion'],
                  style: const TextStyle(fontSize: 13, color: Colors.black54)),
            ],
          ),
          const SizedBox(height: 10),
          const Text('Tu calificación:',
              style: TextStyle(fontSize: 13, color: Colors.black54)),
          const SizedBox(height: 4),
          Row(
            children: List.generate(5, (i) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _calificacion = i + 1;
                  });
                },
                child: Icon(
                  i < _calificacion ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                  size: 28,
                ),
              );
            }),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      _calificacion == 0
                          ? 'Califica el curso antes de inscribirte'
                          : 'Inscrito en: ${widget.curso['titulo']}',
                    ),
                    backgroundColor:
                        _calificacion == 0 ? Colors.orange : Colors.green,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E7D32),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text('Inscribirse al curso'),
            ),
          ),
        ],
      ),
    );
  }
}