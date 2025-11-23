import 'package:flutter/material.dart';
import '../../../models/activity_model.dart';

class AtividadeCard extends StatelessWidget {
  final Activity atividade;
  final VoidCallback onEditar;
  final VoidCallback onRemover;

  const AtividadeCard({
    super.key,
    required this.atividade,
    required this.onEditar,
    required this.onRemover,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(atividade.title, style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 4),
              Text(
                atividade.time,
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
          Row(
            children: [
              TextButton.icon(
                onPressed: onEditar,
                icon: const Icon(Icons.edit, size: 18),
                label: const Text("Editar"),
              ),
              const SizedBox(width: 4),
              TextButton.icon(
                onPressed: onRemover,
                icon: const Icon(Icons.delete, size: 18),
                label: const Text("Remover"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
