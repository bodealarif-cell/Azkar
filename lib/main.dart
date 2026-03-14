import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(AzkarApp());

class AzkarApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Azkar',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: isDayTime() ? Brightness.light : Brightness.dark,
        scaffoldBackgroundColor: isDayTime() ? Colors.yellow[50] : Colors.blue[900],
      ),
      home: HomeScreen(),
    );
  }

  bool isDayTime() {
    final now = DateTime.now().toUtc();
    return now.hour >= 5 && now.hour < 17; // 5 AM to 5 PM
  }
}

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int morningAzkarCounter = 0;
  int eveningAzkarCounter = 0;

  final List<String> morningAzkar = [
    "أذكار الصباح 1",
    "أذكار الصباح 2",
    "أذكار الصباح 3",
    // Add more Azkar content here...
  ];

  final List<String> eveningAzkar = [
    "أذكار المساء 1",
    "أذكار المساء 2",
    "أذكار المساء 3",
    // Add more Azkar content here...
  ];

  void _incrementCounter() {
    setState(() {
      if (isDayTime()) {
        morningAzkarCounter++;
        if (morningAzkarCounter % 3 == 0) {
          Vibrate.vibrate();
        }
      } else {
        eveningAzkarCounter++;
        if (eveningAzkarCounter % 33 == 0) {
          Vibrate.vibrate();
        }
      }
    });
  }

  bool isDayTime() {
    final now = DateTime.now().toUtc();
    return now.hour >= 5 && now.hour < 17;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('أذكار', style: GoogleFonts.amiri()),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              isDayTime() ? Colors.yellow : Colors.blue[900],
              isDayTime() ? Colors.white : Colors.black,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                isDayTime() ? morningAzkar[morningAzkarCounter % morningAzkar.length] : eveningAzkar[eveningAzkarCounter % eveningAzkar.length],
                style: GoogleFonts.amiri(fontSize: 24),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              FloatingActionButton(
                onPressed: _incrementCounter,
                tooltip: 'Increment',
                child: Icon(Icons.add),
              ),
            ],
          ),
        ),
      ),
    );
  }
}