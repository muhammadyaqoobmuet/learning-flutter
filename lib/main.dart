import 'package:firstproject/screens/home-screen-veiw.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(NavigatonApp());
}

class NavigatonApp extends StatelessWidget {
  @override
  NavigatonApp({super.key});
  Widget build(BuildContext context) {
    return MaterialApp(title: "pushPOpNavigation", home: HomeScreen());
  }
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Flutter Basics', home: HomePage());
  }
}

// SCAFFOLD EXAMPLE - Basic page structure
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter Basics Demo'),
        backgroundColor: Colors.blue,
      ),
      body: AllWidgetsExample(),

      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              child: Text('Menu'),
              decoration: BoxDecoration(color: Colors.blue),
            ),
            ListTile(title: Text('Home')),
            ListTile(title: Text('Settings')),
          ],
        ),
      ),
    );
  }
}

// STATEFUL WIDGET EXAMPLE - Can change state
class AllWidgetsExample extends StatefulWidget {
  @override
  _AllWidgetsExampleState createState() => _AllWidgetsExampleState();
}

class _AllWidgetsExampleState extends State<AllWidgetsExample> {
  // State variables
  String textFieldValue = '';
  bool isCheckboxChecked = false;
  String selectedRadio = 'option1';
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // CONTAINER EXAMPLE
          Container(
            color: Colors.red,
            child: Center(
              child: Text(
                'OK',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
          ),

          // MATERIAL WIDGET EXAMPLE
          SizedBox(height: 40),
          Material(
            color: Colors.red[200],
            elevation: 4,
            borderRadius: BorderRadius.circular(8),
            child: Container(
              padding: EdgeInsets.all(16),
              child: Text('Material widget adds elevation & styling'),
            ),
          ),

          SizedBox(height: 40),

          // BUTTONS SECTION
          Text(
            'BUTTONS:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    counter++;
                  });
                },
                child: Text('Elevated'),
              ),
              TextButton(
                onPressed: () => print('Text button pressed'),
                child: Text('Text Button'),
              ),
              OutlinedButton(
                onPressed: () => print('Outlined pressed'),
                child: Text('Outlined'),
              ),
            ],
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,

            children: [
              IconButton(
                onPressed: () => print('Icon pressed'),
                icon: Icon(Icons.car_rental, color: Colors.black),
              ),
              Text('How many time we clicked: $counter'),
            ],
          ),

          SizedBox(height: 20),

          // TEXT FIELD EXAMPLE
          Text(
            'Necha LIkho ',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          TextField(
            onChanged: (value) => setState(() => textFieldValue = value),
          ),
          SizedBox(height: 10),

          Text('You typed: $textFieldValue'),

          SizedBox(height: 20),

          // CHECKBOX EXAMPLE
          Text(
            'CHECKBOX:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          CheckboxListTile(
            title: Text('I agree to the terms'),
            value: isCheckboxChecked, //false
            onChanged: (value) {
              setState(() {
                isCheckboxChecked = value ?? false;
              });
            },
          ),

          SizedBox(height: 20),

          // RADIO BUTTONS EXAMPLE
          Text(
            'RADIO BUTTONS:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          RadioListTile(
            title: Text('Option 1'),
            value: 'option1',

            onChanged: (value) {
              setState(() {
                selectedRadio = value!;
              });
            },
          ),
          RadioListTile<String>(
            title: Text('Option 2'),
            value: 'option2',
            groupValue: selectedRadio,
            onChanged: (String? value) {
              setState(() {
                selectedRadio = value!;
              });
            },
          ),
          Text('Selected: $selectedRadio'),

          SizedBox(height: 20),

          // IMAGE EXAMPLE
          Text(
            'IMAGE:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          Container(
            child: Image.network(
              'https://picsum.photos/300/150',
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(child: CircularProgressIndicator());
              },
            ),
          ),

          SizedBox(height: 20),

          // COLUMN & ROW EXAMPLES
          Text(
            'COLUMN & ROW:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Text('This is a Column (vertical)'),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Icon(Icons.star, color: Colors.yellow),
                    Text('Row (horizontal)'),
                    Icon(Icons.star, color: Colors.yellow),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 20),

          // LISTVIEW EXAMPLE
          Text(
            'LISTVIEW:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          Container(
            height: 200,
            child: ListView.builder(
              itemCount: 10,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Icon(Icons.person),
                  title: Text('Person ${index + 1}'),
                  subtitle: Text('Subtitle for person ${index + 1}'),
                  trailing: Icon(Icons.arrow_forward),
                  onTap: () => print('Tapped person ${index + 1}'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// STATELESS WIDGET EXAMPLE - Never changes
class StaticHeader extends StatelessWidget {
  final String title;

  StaticHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.blue,
        ),
      ),
    );
  }
}
