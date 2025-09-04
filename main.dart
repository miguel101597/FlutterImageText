import 'package:flutter/material.dart';

/*the purpose of this syntax is to import the flutter material design library
widgets and tools for building a material design IU(google design system)

import- is a dart keyword to include external libraries

package:flutter/material.dart - refers to the material design package include
w/ flutter, containing widgets.

This is essential for building Flutter Apps w/ a standard IU


*/

void main() {
  runApp(const MyApp());
}

/*
The entry point of the flutter app

void main() - main function, the starting point of any Dart program

runApp()- is a flutter function that initialize the app and attache the root widget (MyApp) to the screen

cons MyApp() - creates an instance of the MyApp class, marked as a constant


 */

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override //indicate this method override the "build" method from StatelessWidget\
Widget build(BuildContext context) {
    return MaterialApp(

    title: 'Hello Flutter',
    theme: ThemeData(
          primarySwatch: Colors.blue,
),
    home: const MyHomePage(),
    );
}
}



class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(
      title: const Text('AMAZON MGM STUDIOS')
    ),
      body: Center(
        child : Column(
          mainAxisAlignment :  MainAxisAlignment.center,
          children: [
            Image.network(
              'https://m.media-amazon.com/images/S/pv-target-images/29ce14370dc5b55da8147eca3aca6cced0543d426d7913bb3de7633de486c78b.jpg',
              width: 700,
              height: 700,
            ),
            const Text(
                ' The Siege At Thorn High',
              style: TextStyle(fontSize: 45),
            ),
            const Text(
              '',
              style: TextStyle(fontSize: 20),
            ),

            const Text(
              'Synopsis: In 2027, with Indonesian society on the verge of collapse, Edwin works at a special school for troubled children. Here, he faces a fight for survival when the school suddenly turns into a battleground due to discrimination and racial tensions. ',
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );

  }
}

/*
define as s root widget or main container

class MyApp - declares a custom class that extends StatelessWidget

StatelessWidget - flutter base class for widget that don't change state (static UI)

const MyApp({super.key}) - constructor. w/ super.key passing an optional "key"

parameter to thr parent StatelessWidget

Keys are used to identify the widgets uniquely.

const - ensure that the constructor creates a immutable instance.

____________________________


Widget build(BuildContext context) - provide contextual information about the widgets
position in the widget tree

MaterialApp - flutter widget that sets up apps core structure, include
navigation, theme, home screen.

title: 'Hello Flutter', - sets the app title, visible on the device task switcher

theme: ThemeData( primarySwatch: Colors.blue), - defines the app visual theme
w/ color blue as the primary color.

home: const MyHomePage(), - sets the home screen to an instance of the homepage widget.


*/