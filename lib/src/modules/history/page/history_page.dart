import 'package:flutter/material.dart';
import '../controller/history_controller.dart';
import '../../home/model/address_model.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HistoryController();
    final List<Address> history = controller.getHistory();

    return Scaffold(
      appBar: AppBar(title: const Text("Histórico de Consultas")),
      body: history.isEmpty
          ? const Center(child: Text("Nenhum histórico encontrado."))
          : ListView.builder(
              itemCount: history.length,
              itemBuilder: (context, index) {
                final address = history[index];
                return ListTile(
                  title: Text(address.logradouro.isNotEmpty
                      ? address.logradouro
                      : "Sem logradouro"),
                  subtitle: Text("${address.localidade} - ${address.uf}"),
                  trailing: Text(address.cep),
                );
              },
            ),
    );
  }
}
