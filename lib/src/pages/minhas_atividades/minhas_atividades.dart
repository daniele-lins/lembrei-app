import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lembrei_app/src/providers/activity_provider.dart';
import 'package:lembrei_app/src/pages/minhas_atividades/widgets/activity_card.dart';
import 'package:lembrei_app/src/pages/minhas_atividades/widgets/input_tarefa.dart';

class MinhasAtividadesPage extends StatelessWidget {
  const MinhasAtividadesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ActivityProvider>();
    final atividades = provider.activities;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Minhas Atividades'),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: atividades.length,
        itemBuilder: (_, i) {
          final atividade = atividades[i];

          return AtividadeCard(
            atividade: atividade,

            onEditar: () {
              // depois posso te ajudar a implementar edição
            },

            onRemover: () {
              provider.removeActivity(atividade.id);
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => const InputTarefa(),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text("Adicionar"),
      ),
    );
  }
}
