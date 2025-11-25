import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lembrei_app/src/providers/activity_provider.dart';

class InputTarefa extends StatefulWidget {
  const InputTarefa({super.key});

  @override
  State<InputTarefa> createState() => _InputTarefaState();
}

class _InputTarefaState extends State<InputTarefa> {
  final TextEditingController nomeController = TextEditingController();
  final TextEditingController horarioController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Campo Nome
              TextFormField(
                controller: nomeController,
                decoration: const InputDecoration(labelText: "Nome da atividade", labelStyle: TextStyle(color: Colors.white70)),
                validator: (v) => v == null || v.isEmpty ? "Digite o nome" : null,
              ),

              const SizedBox(height: 16),

              // Campo Horario
              TextFormField(
                controller: horarioController,
                decoration: const InputDecoration(labelText: "Horário (ex: 14:00)"),
                validator: (v) => v == null || v.isEmpty ? "Digite o horário" : null,
              ),

              const SizedBox(height: 20),

              // Botão de adicionar
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // AQUI chamamos seu provider
                      Provider.of<ActivityProvider>(context, listen: false)
                          .addActivity(
                        nomeController.text.trim(),
                        horarioController.text.trim(),
                      );

                      Navigator.pop(context); // fecha o modal
                    }
                  },
                  child: const Text("Adicionar"),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
