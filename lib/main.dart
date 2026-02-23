import 'package:flutter/material.dart';

void main() {
  runApp(const JobTrackerApp());
}

class JobTrackerApp extends StatelessWidget {
  const JobTrackerApp({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
       title: 'Job Tracker',
       theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
       ),
       home: const HomePage(),
       );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override 
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Job Tracker'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),  //adds space around the table
        child: Table(
          border: TableBorder.all(),
          columnWidths: const {
            0: FlexColumnWidth(2),
            1: FlexColumnWidth(1),
            2: FlexColumnWidth(1),
          },
          children: const [
            //This is the header row
            TableRow(
              children: [
                TableCell(child: Padding(padding:EdgeInsets.all(8), child: Text('Company', style: TextStyle(fontWeight: FontWeight.bold)))),
                TableCell(child: Padding(padding:EdgeInsets.all(8), child: Text('Role', style: TextStyle(fontWeight: FontWeight.bold)))),
                TableCell(child: Padding(padding:EdgeInsets.all(8), child: Text('Status', style: TextStyle(fontWeight: FontWeight.bold)))),
              ],
            ),
            //This is an example Data row
            TableRow(
              children: [
                TableCell(child: Padding(padding: EdgeInsets.all(8), child: Text('Google'))),
                TableCell(child: Padding(padding: EdgeInsets.all(8), child: Text('Dev'))),
                TableCell(child: Padding(padding: EdgeInsets.all(8), child: Text('Applied'))),
              ] )
          ])
        ),
      );
  }
}