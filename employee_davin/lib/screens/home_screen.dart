import 'package:flutter/material.dart';
import 'package:employee_davin/service/employee_service.dart';
import 'package:employee_davin/screens/addemployee_screen.dart';

class HomeScreen extends
StatelessWidget {
  final EmployeeService _service = EmployeeService();
  HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Karyawan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const AddemployeeScreen()),
              );
            },
          )
        ],
      ),

      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (_) => const AddemployeeScreen()),
      );
      },
      child: const Icon(Icons.add),
    ),

    body: StreamBuilder<Map<String,Map<String,String>>>(
      stream: _service.getEmployeeList(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text('Error:${snapshot.error}'));
        }

        if(!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(
            child: Text('Belum ada data karyawan'));
        }

        final data = snapshot.data!;
        final keys = data.keys.toList();

        return ListView.builder(itemCount: keys.length,
        itemBuilder: (context, index) {
          final key = keys[index];
          final employee = data[key]!;

          return Card(
            margin: const EdgeInsets.all(12),
            child: ListTile(
              title: Text(employee['name']??"),
              subtitle: Text(employee['position']??"),
              trailing IconButton(
              icon: const icon(Icons.delete, color: Colors.red),
              onPressed:(){
              _service.removeEmployee(key);
              },
            ),
            ),
          );
        },
        );
        },
        ),
        );
      }
      }
