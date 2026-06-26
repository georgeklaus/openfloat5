import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;

import 'dart:convert';



void main() => runApp(MyApp());



class MyApp extends StatelessWidget {

  @override

  Widget build(BuildContext context) {

    return MaterialApp(

      title: 'OpenFloat Joker',

      theme: ThemeData.dark(),

      home: JokeScreen(),

    );

  }

}



class JokeScreen extends StatefulWidget {

  @override

  _JokeScreenState createState() => _JokeScreenState();

}



class _JokeScreenState extends State<JokeScreen> {

  String _joke = "Press the button to get a joke!";

  bool _loading = false;



  Future<void> fetchJoke() async {

    setState(() {

      _loading = true;

    });



    try {

      // THIS LINE KNOCKS ON THE INTERNET DOOR!

      final response = await http.get(
        Uri.parse('https://icanhazdadjoke.com/'),

        headers: {'Accept': 'application/json'},

      );



      if (response.statusCode == 200) {

        final data = jsonDecode(response.body);

        setState(() {

          _joke = data['joke'];

        });

      } else {

        setState(() {

          _joke = "Server error! Try again.";

        });

      }

    } catch (e) {

      setState(() {

        _joke = "No internet! Connect your phone/wifi.";

      });

    }



    setState(() {

      _loading = false;

    });

  }



  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: Text("OpenFloat Joker"),

        backgroundColor: Colors.deepPurple,

      ),

      body: Center(

        child: Padding(

          padding: const EdgeInsets.all(20.0),

          child: Column(

            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              Text(

                _joke,

                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),

                textAlign: TextAlign.center,

              ),

              SizedBox(height: 50),

              _loading

                  ? CircularProgressIndicator()

                  : ElevatedButton.icon(

                onPressed: fetchJoke,

                icon: Icon(Icons.abc),

                label: Text("Get New Joke"),

                style: ElevatedButton.styleFrom(

                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),

                ),

              ),

            ],

          ),

        ),

      ),

    );

  }

}