import 'package:flutter/material.dart';

class EmployeeJobTypesScreen extends StatefulWidget {
  const EmployeeJobTypesScreen({super.key});

  @override
  State<EmployeeJobTypesScreen> createState() => EmployeeJobTypesScreenState();
}

class EmployeeJobTypesScreenState extends State<EmployeeJobTypesScreen> {

  final jobCodeController = TextEditingController();
  final jobNameController = TextEditingController();

  List<Map<String, String>> jobTypeList = [];

  void clearFields() {
    jobCodeController.clear();
    jobNameController.clear();
  }

  void addRecord() {

    if (jobCodeController.text.isNotEmpty && jobNameController.text.isNotEmpty) {
      setState(() {
        jobTypeList.add({
          "code": jobCodeController.text,
          "name": jobNameController.text,
        });
      });
      clearFields();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Job Type Added Successfully")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
    }
  }

  void editRecord(int index) {

    jobCodeController.text = jobTypeList[index]["code"]!;
    jobNameController.text = jobTypeList[index]["name"]!;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Edit Job Type"),
        actions: [
          // Cancel button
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
                jobTypeList[index]["code"] = jobCodeController.text;
                jobTypeList[index]["name"] = jobNameController.text;
              });
              clearFields();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Job Type Updated")),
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
      jobTypeList.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Job Type Deleted")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Employee Job Types"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            // Input Fields
            TextField(
              controller: jobCodeController,
              decoration: const InputDecoration(
                labelText: "Job Type Code",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: jobNameController,
              decoration: const InputDecoration(
                labelText: "Job Type Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: addRecord,
                  child: const Text("Add"),
                ),
                ElevatedButton(
                  onPressed: clearFields,
                  child: const Text("Clear"),
                ),
              ],
            ),
            const SizedBox(height: 25),
            const Divider(thickness: 2),
            const Text(
              "Job Type List",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Expanded(
              child: jobTypeList.isEmpty
                  ? const Text("No records found")
                  : ListView.builder(
                itemCount: jobTypeList.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(jobTypeList[index]["name"]!),
                      subtitle: Text("Code: ${jobTypeList[index]["code"]}"),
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