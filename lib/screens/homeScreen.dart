import 'package:flutter/material.dart';

import '../models/job.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  //create a list to hold the jobs using the job model
  final List<Job> _jobs = [
    Job(company: 'Google', role: 'Flutter Dev', status: 'Applied'),
  ];

  //Function to show the input dialog
  void _addJobDialog() {
    final companyController = TextEditingController();
    final roleController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Job Application'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: companyController,
              decoration: const InputDecoration(labelText: 'Company'),
            ),
            TextField(
              controller: roleController,
              decoration: const InputDecoration(labelText: 'Role'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _jobs.add(
                  Job(
                    company: companyController.text,
                    role: roleController.text,
                    status: 'Applied',
                  ),
                );
              });
              Navigator.pop(context);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Applications'),
        centerTitle: true, //this centers ther title
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),

      body: SingleChildScrollView(
        child: DataTable(
          columns: const [
            DataColumn(label: Text('Company')),
            DataColumn(label: Text('Role')),
            DataColumn(label: Text('Status')),
          ],

          rows: _jobs
              .map(
                (job) => DataRow(
                  cells: [
                    DataCell(Text(job.company)),
                    DataCell(Text(job.role)),
                    DataCell(Text(job.status)),
                  ],
                ),
              )
              .toList(),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _addJobDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
