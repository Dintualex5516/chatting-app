
// import 'package:chattingapp/pages/chatterScreen.dart';
// import 'package:chattingapp/pages/login.dart';
// import 'package:chattingapp/pages/signup.dart';
// import 'package:flutter/material.dart';

// import 'pages/splash.dart';

// void main() => runApp(ChatterApp());

// class ChatterApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Chatter',

//       theme: ThemeData(
//         textTheme: TextTheme(
//           bodyLarge: TextStyle(
//             fontFamily: 'Poppins',
//           ),
//         ),
//       ),
//       // home: ChatterHome(),
//       initialRoute: '/',
//       routes: {
//         '/': (context) => ChatterHome(),
//         '/login': (context) => ChatterLogin(),
//         '/signup': (context) => ChatterSignUp(),
//         '/chat': (context) => ChatterScreen(),
//         // '/chats':(context)=>ChatterScreen()
//       },
//     );
//   }
// }

import 'package:chattingapp/pages/chatterScreen.dart';
import 'package:chattingapp/pages/login.dart';
import 'package:chattingapp/pages/signup.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // add this import for Firebase core
import 'pages/splash.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // initialize Firebase here
  runApp(ChatterApp());
}

class ChatterApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Chatter',
      theme: ThemeData(
        textTheme: TextTheme(
          bodyLarge: TextStyle(
            fontFamily: 'Poppins',
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => ChatterHome(),
        '/login': (context) => ChatterLogin(),
        '/signup': (context) => ChatterSignUp(),
        '/chat': (context) => ChatterScreen(),
      },
    );
  }
}
