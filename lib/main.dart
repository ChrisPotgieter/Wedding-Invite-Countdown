import 'package:flutter/material.dart';
import 'package:weddingsite2/Main_Page/mainPage.dart';
import 'package:weddingsite2/Mobile/mobileMain_Page.dart';
import 'package:weddingsite2/myutility.dart';

import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyAEJnudTc565AoIYRgEmLCX--iUHrmzu30",
      authDomain: "chrisyolandietrou.firebaseapp.com",
      projectId: "chrisyolandietrou",
      storageBucket: "chrisyolandietrou.firebasestorage.app",
      messagingSenderId: "1091373151446",
      appId: "1:1091373151446:web:4485fcb68996373f8e0577",
    ),
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MyUtility(context).width < 600 ? MobileMainPage() : MainPage(),
    );
  }
}
