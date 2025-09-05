import 'package:flutter/material.dart';

class ThirdScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Third Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('This is Third Screen', style: TextStyle(fontSize: 24)),
            SizedBox(height: 20),

            // Pop back one screen
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Go Back One Screen'),
            ),

            SizedBox(height: 10),

            // Pop until first route (go to home)
            ElevatedButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: Text('Go Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}
