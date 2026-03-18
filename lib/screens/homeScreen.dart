import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/job.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  //create a list to hold the jobs using the job model
  List<Job> _jobs = [
    Job(company: 'Google', role: 'Flutter Dev', status: 'Applied'),
  ];

  //Save the list to storage
  Future<void> _saveJobs() async{
    final prefs = await SharedPreferences.getInstance();

    //Convert list of Jobs to a JSON string
    final String encodedData = json.encode(_jobs.map((job) => job.toJson()).toList());
    await prefs.setString('user_jobs', encodedData);
  }

  //Load the list from storage
  Future<void> _loadJobs() async{
    final prefs = await SharedPreferences.getInstance();
    final String? savedData = prefs.getString('user_jobs');

    if(savedData != null){
      final List<dynamic> decodedData = json.decode(savedData);
      setState(() {
        _jobs = decodedData.map((item) => Job.fromJson(item)).toList();
      });
    }
  }


@override
void initState() {
  super.initState();
  _loadJobs();
}
  //Function to show the input dialog
  void _addJobDialog() {
    final companyController = TextEditingController();
    final roleController = TextEditingController();
    String selectedStatus = 'Applied';
    
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState){
          return AlertDialog(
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
                const SizedBox(height: 20),
                DropdownButton<String>(
                  value: selectedStatus,
                  isExpanded: true,
                  items: ['Applied', 'Interviewing', 'Accepted', 'Rejected']
                    .map((status) => DropdownMenuItem(
                      value: status,
                      child: Text(status),
                    ))
                    .toList(),
                  onChanged: (value) {
                    setDialogState(() {
                      selectedStatus = value!;
                    });
                  }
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
                  if (companyController.text.isNotEmpty){
                    setState(() {
                      _jobs.add(Job(
                        company: companyController.text,
                        role: roleController.text,
                        status: selectedStatus,
                      ));
                    });
                    _saveJobs();
                    Navigator.pop(context);
                  }
                },
                child: const Text('Add'),
              ),
            ],
          );
        }, 
      ),
    ); 
  }

  void _editJobDialog(int index){
    //Pre-fill controllers with existing data
    final companyController = TextEditingController(text: _jobs[index].company);
    final roleController = TextEditingController(text: _jobs [index].role);
    String selectedStatus = _jobs[index].status;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder( 
        builder: (context, setDialogState){
          return AlertDialog(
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
                const SizedBox(height: 20),
                DropdownButton<String>(
                  value: selectedStatus,
                  isExpanded: true,
                  items: ['Applied', 'Interviewing', 'Accepted', 'Rejected']
                    .map((status) => DropdownMenuItem(
                      value: status,
                      child: Text(status),
                    ))
                  .toList(),
                onChanged: (val) => setDialogState (() => selectedStatus = val!),
              ),
            ],
          ),

          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  //We replace teh item at the specific index with a new job object
                  _jobs[index] = Job(
                    company: companyController.text,
                    role: roleController.text,
                    status: selectedStatus,
                  );
                });
                Navigator.pop(context);
              },
              child: const Text('Save Changes')
            ),
          ],
        );
      }),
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
        /*this is pretty much the beginning of the data Table
          It will adjust to the view of the webpage */
        scrollDirection: Axis.vertical,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,

          child: DataTable(
            columns: const[
              DataColumn(label: Text('Company')),
              DataColumn(label: Text('Role')),
              DataColumn(label: Text('Status')),
              DataColumn(label: Text('Actions'))
            ],

            //this is the rows block

            rows: _jobs.asMap().entries.map((entry){
              int index = entry.key;
              Job job = entry.value;

              return DataRow(
                cells: [
                  DataCell(Text(job.company)),
                  DataCell(Text(job.role)),
                  DataCell(Text(job.status)),
                  DataCell(
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _editJobDialog(index)
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              _jobs.removeAt(index);    //removes by position
                            });
                          } 
                        )
                      ]
                    )
                  )
                ],
              );
            }).toList(),
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed:
            _addJobDialog, //added addJobDialog to give the button an actual action now
        child: const Icon(Icons.add),
      ),
    );
  }
}
