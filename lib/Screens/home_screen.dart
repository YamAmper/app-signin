import 'package:amper_mis/Screens/employee_job_types_screen.dart';
import 'package:amper_mis/Screens/employee_position_screen.dart';
import 'package:flutter/material.dart';
import 'department_screen.dart';
import 'employee_screen.dart';
import 'manpower_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Home"),
        actions: [

          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pop(context);
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: GridView(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.1,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
          ),
          children: [
            _buildMenuCard(
              context,
              title: "Department Profiles",
              icon: Icons.business,
              screen: const DepartmentScreen(),
            ),
            _buildMenuCard(
              context,
              title: "Employee Profiles",
              icon: Icons.person,
              screen: const EmployeeScreen(),
            ),
            _buildMenuCard(
              context,
              title: "Employee Job Types",
              icon: Icons.work,
              screen: const EmployeeJobTypesScreen(),
            ),
            _buildMenuCard(
              context,
              title: "Employee Positions",
              icon: Icons.assignment_ind,
                screen: const EmployeePositionScreen(),
            ),
            _buildMenuCard(
              context,
              title: "Manpower Assignment",
              icon: Icons.people,
              screen: const ManpowerScreen(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context,
      {required String title, required IconData icon, required Widget screen}) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => screen),
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: Colors.blue),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}