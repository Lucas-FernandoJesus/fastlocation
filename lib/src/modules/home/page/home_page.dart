import 'package:flutter/material.dart';
import '../repositories/address_repository.dart';
import '../model/address_model.dart';
import '../../../shared/storage/app_storage.dart';
import '../../history/page/history_page.dart';
import 'package:map_launcher/map_launcher.dart';
import 'package:geocoding/geocoding.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _cepController = TextEditingController();
  final AddressRepository _repository = AddressRepository();
  Address? _address;
  bool _loading = false;
  String? _error;

  void _searchCep() async {
    setState(() {
      _loading = true;
      _error = null;
      _address = null;
    });

    final cep = _cepController.text;
    final result = await _repository.getAddressByCep(cep);

    setState(() {
      _loading = false;
      if (result == null) {
        _error = "Endereço não encontrado.";
      } else {
        _address = result;
        AppStorage.addHistory(result); // Salva histórico
      }
    });
  }

  void _openHistory() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const HistoryPage()),
    );
  }

  Future<Coords> _getCoordsFromAddress(Address address) async {
    final fullAddress =
        "${address.logradouro}, ${address.bairro}, ${address.localidade} - ${address.uf}";
    final locations = await locationFromAddress(fullAddress);
    final first = locations.first;
    return Coords(first.latitude, first.longitude);
  }

  Future<void> _chooseMapAndOpen(Address address) async {
    try {
      final coords = await _getCoordsFromAddress(address);
      final availableMaps = await MapLauncher.installedMaps;

      if (availableMaps.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Nenhum app de mapa encontrado.")),
        );
        return;
      }

      showModalBottomSheet(
        context: context,
        builder: (context) {
          return SafeArea(
            child: Wrap(
              children: availableMaps.map((map) {
                return ListTile(
                  onTap: () {
                    map.showDirections(
                      destination: coords,
                      destinationTitle:
                      "${address.logradouro}, ${address.localidade}",
                    );
                    Navigator.pop(context);
                  },
                  leading: const Icon(Icons.map, size: 30),
                  title: Text(map.mapName),
                );
              }).toList(),
            ),
          );
        },
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Erro ao abrir mapa: $e")),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("FastLocation")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _cepController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Digite o CEP",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _searchCep,
                    child: const Text("Buscar"),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _openHistory,
                  child: const Text("Histórico"),
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (_loading) const CircularProgressIndicator(),
            if (_error != null)
              Text(_error!, style: const TextStyle(color: Colors.red)),
            if (_address != null) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("CEP: ${_address!.cep}"),
                      Text("Logradouro: ${_address!.logradouro}"),
                      Text("Bairro: ${_address!.bairro}"),
                      Text("Cidade: ${_address!.localidade} - ${_address!.uf}"),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () async {
                  await _chooseMapAndOpen(_address!);
                },
                child: const Text("Traçar rota"),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
