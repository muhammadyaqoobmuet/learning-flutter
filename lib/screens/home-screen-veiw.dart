import 'package:firstproject/screens/data-screen.view.dart';
import 'package:firstproject/screens/result-screen.view.dart';
import 'package:firstproject/screens/second-screen-view.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('This is Home Screen', style: TextStyle(fontSize: 24)),
            SizedBox(height: 20),

            // Basic Push Navigation
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SecondScreen()),
                );
              },
              child: Text('Go to Second Screen'),
            ),

            SizedBox(height: 10),

            // Push with data
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DataScreen(message: 'Hello from Home!'),
                  ),
                );
              },
              child: Text('Go to Screen with Data'),
            ),

            SizedBox(height: 10),

            // Push and wait for result
            ElevatedButton(
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ResultScreen()),
                );

                if (result != null) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('Result: $result')));
                }
              },
              child: Text('Go to Screen & Get Result'),
            ),
          ],
        ),
      ),
    );
  }
}
