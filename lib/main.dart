import 'package:flutter/material.dart';

void main() {
  runApp(MyApplication());
}

class MyApplication extends StatefulWidget {
  const MyApplication({super.key});

  @override
  State<MyApplication> createState() => _MyApplicationState();
}

class _MyApplicationState extends State<MyApplication>
    with SingleTickerProviderStateMixin {
  late TabController tControl;
  String mText = ' ';

  @override
  void initState() {
    tControl = TabController(length: 3, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Remove the Debug Tag
      title: "Stateful Widget",
      home: Scaffold(
        // App Bar
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text('Appbar Widget', style: TextStyle(color: Colors.white)),
          // centerTitle: true,
          elevation: 50.0,
          titleSpacing: 50.0,
          toolbarOpacity: 1.0,
          leading: Icon(Icons.menu),
          actions: [
            IconButton(
              onPressed: () {
                setState(() {
                  mText = 'This is Forward Arrow Key';
                });
              },
              icon: Icon(Icons.arrow_forward),
            ),

            IconButton(
              onPressed: () {
                setState(() {
                  mText = 'This is Close Button';
                });
              },
              icon: Icon(Icons.close),
            ),
          ],

          bottom: TabBar(
            // Used to create the TABS
            indicatorColor: Colors.purpleAccent,
            unselectedLabelColor: Colors.white,
            labelColor: Colors.red,
            controller: tControl,
            tabs: [
              Tab(icon: Icon(Icons.home)),

              Tab(icon: Icon(Icons.supervisor_account)),

              Tab(icon: Icon(Icons.close)),
            ],
          ),
        ),
        // body: Center(child: Text(mText)),
        body: TabBarView(
          // Used to define the content of each tab
          controller: tControl,
          children: [
            Center(child: Text('Welcome to Home Page')),

            Center(child: Text('Welcome to User Account Page')),

            Center(child: Text('Welcome to Close Page')),
          ],
        ),

        bottomNavigationBar: Material(
          // Bottom Navigation Bar
          color: Colors.blue,
          child: TabBar(
            controller: tControl,
            indicatorColor: Colors.white,
            tabs: [
              Tab(icon: Icon(Icons.home)),

              Tab(icon: Icon(Icons.supervisor_account)),

              Tab(icon: Icon(Icons.close)),
            ],
          ),
        ),
      ),
    );
  }
}
