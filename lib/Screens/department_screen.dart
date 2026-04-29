import 'package:flutter/material.dart';

class DepartmentScreen extends StatefulWidget {
  const DepartmentScreen({super.key});

  @override
  State<DepartmentScreen> createState() => _DepartmentScreenState();
}

class _DepartmentScreenState extends State<DepartmentScreen> {

  final codeController = TextEditingController();
  final nameController = TextEditingController();

  List<Map<String, String>> departmentList = [];

  void clearFields() {
    codeController.clear();
    nameController.clear();
  }

  void addRecord() {
    if (codeController.text.isNotEmpty && nameController.text.isNotEmpty) {
      setState(() {
        departmentList.add({
          "code": codeController.text,
          "name": nameController.text,
        });
      });
      clearFields();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Record Added Successfully")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
    }
  }

  void editRecord(int index) {
    codeController.text = departmentList[index]["code"]!;
    nameController.text = departmentList[index]["name"]!;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Edit Record"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                departmentList[index]["code"] = codeController.text;
                departmentList[index]["name"] = nameController.text;
              });
              clearFields();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Record Updated")),
              );
            },
            child: const Text("Update"),
          ),
        ],
      ),
    );
  }

  void deleteRecord(int index) {
    setState(() {
      departmentList.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Record Deleted")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Department Profiles")),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [

            TextField(
              controller: codeController,
              decoration: const InputDecoration(
                labelText: "Department Code",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Department Name",
                border: OutlineInputBorder(),
              ),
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
            const Text(
              "Department List",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Expanded(
              child: departmentList.isEmpty
                  ? const Text("No records found")
                  : ListView.builder(
                itemCount: departmentList.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(departmentList[index]["name"]!),
                      subtitle: Text("Code: ${departmentList[index]["code"]}"),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.blue),
                            onPressed: () => editRecord(index),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => deleteRecord(index),
                          ),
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