import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Greeting App',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        ///centerTitle: true,
        backgroundColor: Colors.grey,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          ///crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Hello, World!',
              style: TextStyle(
                  fontSize: 25, fontWeight: FontWeight.bold, color: Colors.red),
            ),
            Text(
              'Welcome to Flutter App',
              style: TextStyle(fontSize: 20, color: Colors.black),
            ),
            SizedBox(
              height: 10,
            ),
            SizedBox(
                height: 70,
                width: 70,
                child: Image.asset('assets/flutter_icon.png')),
            SizedBox(
              height: 15,
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: Colors.green,
                    content: Text('Button Pressed!'),
                  ),
                );
              },
              child: Text('Press Me'),
            )
          ],
        ),
      ),
    );
  }
}
