import 'package:flutter/material.dart';

class EmployeePositionScreen extends StatefulWidget {
  const EmployeePositionScreen({super.key});

  @override
  State<EmployeePositionScreen> createState() => EmployeePositionScreenState();
}

class EmployeePositionScreenState extends State<EmployeePositionScreen> {
  final idController = TextEditingController();
  final nameController = TextEditingController();
  final contactController = TextEditingController();

  List<Map<String, String>> employeeList = [];

  void clearFields() {
    idController.clear();
    nameController.clear();
    contactController.clear();
  }

  void addRecord() {
    if (idController.text.isNotEmpty &&
        nameController.text.isNotEmpty &&
        contactController.text.isNotEmpty) {
      setState(() {
        employeeList.add({
          "id": idController.text,
          "name": nameController.text,
          "contact": contactController.text,
        });
      });
      clearFields();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Employee Added")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Fill all fields")),
      );
    }
  }

  void editRecord(int index) {
    idController.text = employeeList[index]["id"]!;
    nameController.text = employeeList[index]["name"]!;
    contactController.text = employeeList[index]["contact"]!;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Edit Employee"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          TextButton(
            onPressed: () {
              setState(() {
                employeeList[index]["id"] = idController.text;
                employeeList[index]["name"] = nameController.text;
                employeeList[index]["contact"] = contactController.text;
              });
              clearFields();
              Navigator.pop(context);
            },
            child: const Text("Update"),
          ),
        ],
      ),
    );
  }

  void deleteRecord(int index) {
    setState(() {
      employeeList.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Employee Profiles")),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            TextField(
              controller: idController,
              decoration: const InputDecoration(labelText: "Employee ID", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Full Name", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: contactController,
              decoration: const InputDecoration(labelText: "Contact Number", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: addRecord, child: const Text("Add")),
                ElevatedButton(onPressed: clearFields, child: const Text("Clear")),
              ],
            ),
            const SizedBox(height: 20),
            const Divider(thickness: 2),
            const Text("Employee List", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            Expanded(
              child: employeeList.isEmpty
                  ? const Text("No employees added")
                  : ListView.builder(
                itemCount: employeeList.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(employeeList[index]["name"]!),
                      subtitle: Text("ID: ${employeeList[index]["id"]} | Contact: ${employeeList[index]["contact"]}"),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(icon: const Icon(Icons.edit, color: Colors.blue), onPressed: () => editRecord(index)),
                          IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => deleteRecord(index)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}