import 'package:flutter/material.dart';
import 'package:employee_davin/service/employee_service.dart';

class AddemployeeScreen extends
StatefulWidget{
  const AddemployeeScreen({super.key});

  @override
  State<AddemployeeScreen> createState() => _AddemployeeScreenState();
}

class _AddemployeeScreenState extends State<AddemployeeScreen> {
  final TextEditingController
  _nameController = TextEditingController();
  final TextEditingController
  _positionController = TextEditingController();

  final EmployeeService _service = EmployeeService();

  void _saveEmployee() {
    final name = 
    _nameController.text.trim();
    final postion = 
    _positionController.text.trim();

    if (name.isEmpty || postion.isEmpty) {
      ScaffoldMessenger.of(context,).showSnackBar(content: Text("Semua Field Harus Diisi"));
      return;
    }

    _service.addEmployee(name, postion);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:const Text('Tambah Karyawan')),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nama Karyawan',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _positionController,
              decoration: const InputDecoration(
                labelText: 'Posisi',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _saveEmployee, child: const Text('SIMPAN'),
            ),
          ],
        ),
        ),
    );
  }
}