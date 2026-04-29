import 'package:flutter/material.dart';

class ManpowerScreen extends StatefulWidget {
  const ManpowerScreen({super.key});

  @override
  State<ManpowerScreen> createState() => _ManpowerScreenState();
}

class _ManpowerScreenState extends State<ManpowerScreen> {
  final empIdController = TextEditingController();
  final deptCodeController = TextEditingController();
  final posCodeController = TextEditingController();

  List<Map<String, String>> manpowerList = [];

  void clearFields() {
    empIdController.clear();
    deptCodeController.clear();
    posCodeController.clear();
  }

  void addRecord() {
    if (empIdController.text.isNotEmpty &&
        deptCodeController.text.isNotEmpty &&
        posCodeController.text.isNotEmpty) {
      setState(() {
        manpowerList.add({
          "empId": empIdController.text,
          "deptCode": deptCodeController.text,
          "posCode": posCodeController.text,
        });
      });
      clearFields();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Manpower Assigned Successfully")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
    }
  }

  void editRecord(int index) {
    empIdController.text = manpowerList[index]["empId"]!;
    deptCodeController.text = manpowerList[index]["deptCode"]!;
    posCodeController.text = manpowerList[index]["posCode"]!;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Edit Manpower Assignment"),
        actions: [
          TextButton(
            onPressed: () {
              clearFields();
              Navigator.pop(context);
            },
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                manpowerList[index]["empId"] = empIdController.text;
                manpowerList[index]["deptCode"] = deptCodeController.text;
                manpowerList[index]["posCode"] = posCodeController.text;
              });
              clearFields();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Assignment Updated")),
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
      manpowerList.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Assignment Deleted")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
      AppBar(title: const Text("Manpower Assignment")),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            TextField(
              controller: empIdController,
              decoration: const InputDecoration(
                labelText: "Employee ID",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: deptCodeController,
              decoration: const InputDecoration(
                labelText: "Department Code",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: posCodeController,
              decoration: const InputDecoration(
                labelText: "Position Code",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: addRecord, child: const Text("Add")),
                ElevatedButton(onPressed: clearFields, child: const Text("Clear")),
              ],
            ),
            const SizedBox(height: 25),
            const Divider(thickness: 2),
            const Text(
              "Manpower List",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Expanded(
              child: manpowerList.isEmpty
                  ? const Text("No assignments found")
                  : ListView.builder(
                itemCount: manpowerList.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text("Employee ID: ${manpowerList[index]["empId"]}"),
                      subtitle: Text(
                          "Department: ${manpowerList[index]["deptCode"]} | Position: ${manpowerList[index]["posCode"]}"),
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