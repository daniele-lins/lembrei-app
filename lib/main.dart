import 'package:flutter/material.dart';

import 'package:lembrei_app/src/models/activity_model.dart';
import 'package:lembrei_app/src/pages/minhas_atividades/widgets/activity_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _tituloController = TextEditingController();
  final TextEditingController _tempoController = TextEditingController();

  final List<Activity> atividades = [];

  void adicionarAtividade() {
    if (_tituloController.text.isEmpty || _tempoController.text.isEmpty) return;

    setState(() {
      atividades.add(
        Activity(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: _tituloController.text,
          time: _tempoController.text,
        ),
      );
    });

    _tituloController.clear();
    _tempoController.clear();
  }

  void removerAtividade(int index) {
    setState(() {
      atividades.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // --------------------------
              // 🟦 FORMULÁRIO FIXO NO TOPO
              // --------------------------
              const Text(
                "Adicionar nova atividade",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              TextField(
                controller: _tituloController,
                decoration: const InputDecoration(
                  labelText: "Título",
                  filled: true,
                  fillColor: Color(0xFF1E1E1E),
                ),
              ),
              const SizedBox(height: 12),

              TextField(
                controller: _tempoController,
                decoration: const InputDecoration(
                  labelText: "Tempo",
                  filled: true,
                  fillColor: Color(0xFF1E1E1E),
                ),
              ),
              const SizedBox(height: 12),

              ElevatedButton(
                onPressed: adicionarAtividade,
                child: const Text("Adicionar"),
              ),

              const SizedBox(height: 20),

              const Text(
                "Minhas Atividades",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              // --------------------------
              // 🟩 LISTA DE ATIVIDADES
              // --------------------------
              Expanded(
                child: ListView.builder(
                  itemCount: atividades.length,
                  itemBuilder: (context, index) {
                    return AtividadeCard(
                      atividade: atividades[index],
                      onEditar: () {
                        // você coloca depois se quiser
                      },
                      onRemover: () => removerAtividade(index),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
