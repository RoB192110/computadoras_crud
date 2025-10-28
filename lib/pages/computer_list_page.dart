import 'package:flutter/material.dart';
import '../data/db_helper.dart';
import '../models/computer.dart';
import 'computer_form_page.dart';

class ComputerListPage extends StatefulWidget {
  const ComputerListPage({super.key});

  @override
  State<ComputerListPage> createState() => _ComputerListPageState();
}

class _ComputerListPageState extends State<ComputerListPage> {
  final _db = DBHelper();
  List<Computer> _items = [];
  String _query = '';

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final data = await _db.getAll(filtro: _query);
    setState(() => _items = data);
  }

  Future<void> _irAFormulario({Computer? model}) async {
    final ok = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ComputerFormPage(model: model)),
    );
    if (ok == true) _cargar();
  }

  Future<void> _eliminar(Computer c) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Confirmar'),
        content: Text('¿Eliminar el registro #${c.id}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await _db.delete(c.id!);
      _cargar();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Computadoras (SQLite)'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Buscar por tipo, marca, CPU, RAM o HDD',
                border: OutlineInputBorder(),
              ),
              onChanged: (v) {
                _query = v;
                _cargar();
              },
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: _cargar,
              child: ListView.separated(
                itemCount: _items.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (_, i) {
                  final c = _items[i];
                  return ListTile(
                    title: Text('${c.marca} • ${c.tipo}'),
                    subtitle: Text(
                      'CPU: ${c.cpu}  •  RAM: ${c.ram}  •  HDD: ${c.hdd}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () => _irAFormulario(model: c),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => _eliminar(c),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _irAFormulario(),
        icon: const Icon(Icons.add),
        label: const Text('Agregar'),
      ),
    );
  }
}
