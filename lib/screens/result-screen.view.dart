import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Result Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Choose an option:', style: TextStyle(fontSize: 24)),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, 'Option A Selected');
              },
              child: Text('Select Option A'),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, 'Option B Selected');
              },
              child: Text('Select Option B'),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // Return null
              },
              child: Text('Cancel'),
            ),
          ],
        ),
      ),
    );
  }
}
