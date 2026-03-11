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
            columns: const [
              DataColumn(label: Text('Company')),
              DataColumn(label: Text('Role')),
              DataColumn(label: Text('Status')),
              DataColumn(
                label: Text('Actions')),    // this will be the new label for the trash can feature
            ], 
               rows: _jobs
                .map(
                  //this below should be the code that imports the jobs listed from the job list
                  (job) => DataRow(
                    cells: [
                      DataCell(Text(job.company)),
                      DataCell(Text(job.role)),
                      DataCell(Text(job.status)),
                      DataCell(
                        IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.redAccent,
                          ),
                          onPressed: () {
                            final removedJob = job;
                            setState(() {
                              _jobs.remove(job);
                            });

                            //Show a message at the bottom with an Undo button
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Deleted ${job.company}'),
                                action: SnackBarAction(
                                  label: 'Undo',
                                  onPressed: () {
                                    setState(() {
                                      _jobs.add(removedJob);
                                    });
                                    _saveJobs();            //Added this line to update the 'save file' after a deletion
                                  },
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  )).toList(),
            //I think this will label the rows jobs
           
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
