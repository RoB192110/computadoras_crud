import 'package:flutter/material.dart';
import '../data/db_helper.dart';
import '../models/computer.dart';

class ComputerFormPage extends StatefulWidget {
  final Computer? model; // null -> crear; not null -> editar
  const ComputerFormPage({super.key, this.model});

  @override
  State<ComputerFormPage> createState() => _ComputerFormPageState();
}

class _ComputerFormPageState extends State<ComputerFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _tipo = TextEditingController();
  final _marca = TextEditingController();
  final _cpu = TextEditingController();
  final _ram = TextEditingController();
  final _hdd = TextEditingController();

  @override
  void initState() {
    super.initState();
    final m = widget.model;
    if (m != null) {
      _tipo.text = m.tipo;
      _marca.text = m.marca;
      _cpu.text = m.cpu;
      _ram.text = m.ram;
      _hdd.text = m.hdd;
    }
  }

  @override
  void dispose() {
    _tipo.dispose();
    _marca.dispose();
    _cpu.dispose();
    _ram.dispose();
    _hdd.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final db = DBHelper();
    final c = Computer(
      id: widget.model?.id,
      tipo: _tipo.text.trim(),
      marca: _marca.text.trim(),
      cpu: _cpu.text.trim(),
      ram: _ram.text.trim(),
      hdd: _hdd.text.trim(),
    );
    if (widget.model == null) {
      await db.insert(c);
    } else {
      await db.update(c);
    }
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  String? _req(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Requerido' : null;

  @override
  Widget build(BuildContext context) {
    final editando = widget.model != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(editando ? 'Editar Computadora' : 'Nueva Computadora'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _tipo,
                decoration: const InputDecoration(
                  labelText: 'Tipo (Escritorio/Laptop)',
                ),
                validator: _req,
              ),
              TextFormField(
                controller: _marca,
                decoration: const InputDecoration(labelText: 'Marca'),
                validator: _req,
              ),
              TextFormField(
                controller: _cpu,
                decoration: const InputDecoration(
                  labelText: 'CPU (i5/i7/M4, etc)',
                ),
                validator: _req,
              ),
              TextFormField(
                controller: _ram,
                decoration: const InputDecoration(labelText: 'RAM (ej. 16 GB)'),
                validator: _req,
              ),
              TextFormField(
                controller: _hdd,
                decoration: const InputDecoration(
                  labelText: 'HDD/SSD (ej. 1 TB)',
                ),
                validator: _req,
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _guardar,
                  icon: const Icon(Icons.save),
                  label: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Text(
                      editando ? 'Guardar Cambios' : 'Guardar',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
