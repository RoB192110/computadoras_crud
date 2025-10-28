class Computer {
  int? id;
  String tipo;
  String marca;
  String cpu;
  String ram;
  String hdd;

  Computer({
    this.id,
    required this.tipo,
    required this.marca,
    required this.cpu,
    required this.ram,
    required this.hdd,
  });

  factory Computer.fromMap(Map<String, dynamic> map) => Computer(
    id: map['id'] as int?,
    tipo: map['tipo'] as String,
    marca: map['marca'] as String,
    cpu: map['cpu'] as String,
    ram: map['ram'] as String,
    hdd: map['hdd'] as String,
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'tipo': tipo,
    'marca': marca,
    'cpu': cpu,
    'ram': ram,
    'hdd': hdd,
  };
}
