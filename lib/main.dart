import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Application name
      title: 'Rocket Launch Controller',
      theme: ThemeData(primarySwatch: Colors.blue),
      // A widget that will be started on the application startup
      home: CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  //set counter value
  int _counter = 0;

  Color _updateCountColor() {
    if (_counter > 50) {
      return Colors.lightGreen;
    } else if (_counter >= 1 && _counter <= 50) {
      return Colors.yellow;
    } else {
      return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rocket Launch Controller')),
      //set up the widget alignement
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (_counter == 100)
            Text(
              'LIFTOFF!',
              style: TextStyle(fontSize: 75.0, fontWeight: FontWeight.bold),
            ),
          SizedBox(height: 50),
          Center(
            child: Container(
              color: Colors.blue,
              child: Text(
                //to displays current number
                '$_counter',
                style: TextStyle(fontSize: 50.0, color: _updateCountColor()),
              ),
            ),
          ),
          Slider(
            min: 0,
            max: 100,
            value: _counter.toDouble(),
            onChanged: (double value) {
              setState(() {
                _counter = value.toInt();
              });
            },
            activeColor: Colors.blue,
            inactiveColor: Colors.red,
          ),
          SizedBox(height: 50.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                style: ButtonStyle(
                  shape: WidgetStateProperty.all<CircleBorder>(
                    const CircleBorder(
                      side: BorderSide(color: Colors.grey, width: 4.0),
                    ),
                  ),
                  backgroundColor: WidgetStateProperty.all<Color>(
                    Colors.lightGreen,
                  ),
                  foregroundColor: WidgetStateProperty.all<Color>(Colors.black),
                  padding: WidgetStateProperty.all<EdgeInsetsGeometry>(
                    const EdgeInsets.all(40),
                  ),
                ),
                onPressed: () {
                  if (_counter < 100) {
                    setState(() {
                      _counter += 1;
                    });
                    if (_counter == 100) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.rocket_launch, color: Colors.white),
                              SizedBox(width: 20.0),
                              Text('Rocket Successfully Lauched!'),
                            ],
                          ),
                        ),
                      );
                    }
                  }
                },
                child: Text('Ignite', style: TextStyle(fontSize: 30)),
              ),
              ElevatedButton(
                style: ButtonStyle(
                  shape: WidgetStateProperty.all<CircleBorder>(
                    const CircleBorder(
                      side: BorderSide(color: Colors.grey, width: 4.0),
                    ),
                  ),
                  backgroundColor: WidgetStateProperty.all<Color>(
                    Colors.orange,
                  ),
                  foregroundColor: WidgetStateProperty.all<Color>(Colors.black),
                  padding: WidgetStateProperty.all<EdgeInsetsGeometry>(
                    const EdgeInsets.all(40),
                  ),
                ),
                onPressed: () {
                  if (_counter > 0) {
                    setState(() {
                      _counter -= 1;
                    });
                  }
                },
                child: Text('Abort', style: TextStyle(fontSize: 30)),
              ),
            ],
          ),
          SizedBox(height: 50.0),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(0.0),
              ),
              backgroundColor: Colors.red,
              foregroundColor: Colors.black,
              minimumSize: Size(100, 100),
            ),
            onPressed: () {
              setState(() {
                _counter = 0;
              });
            },
            child: Text('Reset', style: TextStyle(fontSize: 20)),
          ),
        ],
      ),
    );
  }
}
