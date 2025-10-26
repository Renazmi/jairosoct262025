import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'welcomepageui.dart';
import 'loginui.dart';
import 'forgotpasswordui.dart';
import 'visionboardui.dart';
import 'diarylistui.dart';
import 'weatherui.dart';
import 'visionboardfullui.dart';
import 'createaccountui.dart';
import 'analyticsui.dart';
import 'xoxgameui.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jairos Ibe App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/login',
      routes: {
        '/welcome': (context) => const WelcomePageUI(),
        '/login': (context) => const LoginUI(),
        '/forgotpassword': (context) => const ForgotPasswordUI(),
        '/visionboard': (context) => const VisionBoardUI(),
        '/diarylist': (context) => const DiaryListUI(),
        '/weather': (context) => const WeatherUI(),
        '/visionboardfull': (context) => const VisionBoardFullUI(),
        '/createaccount': (context) => const CreateAccountUI(),
        '/analytics': (context) => const AnalyticsUI(),
        '/xoxgame': (context) => const XOXGameUI(),
      },
    );
  }
}
