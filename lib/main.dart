import 'package:flutter/material.dart';
import 'package:widgeet/gesture_example.dart';

void main()=> runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: DrawerExample(),
    );
  }
}

class DrawerExample extends StatefulWidget{
  const DrawerExample({super.key});
  
  @override
  State<DrawerExample> createState() {
    return _DrawerExample();
  }
}

class _DrawerExample extends State<DrawerExample> {
  
  String app_bar ='home';
  void changePage(String page)=>{
    setState(() {
      app_bar=page;
    }),
    Navigator.pop(context)
  };


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(
        title: Text(app_bar),
      ),
      
      
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text(
                'Menu',
                style: TextStyle(fontSize: 32) 
                )
              ),
            ListTile(
              leading: const Icon(Icons.home),
              title: Text('Home'),
              onTap: () => changePage('Home'),

            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Settings'),
              onTap: () => changePage('Settings'),
            )
          ],
        ),
      ),
      body: DismissibleExample()
    );
  }
}