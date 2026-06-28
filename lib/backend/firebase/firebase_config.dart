import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyC4go2vlNvqUifyk6UtDcoEj8mBLt27dHQ",
            authDomain: "koreksiin-fb1d6.firebaseapp.com",
            projectId: "koreksiin-fb1d6",
            storageBucket: "koreksiin-fb1d6.firebasestorage.app",
            messagingSenderId: "1089675936416",
            appId: "1:1089675936416:web:001c7850384380f545bfc5",
            measurementId: "G-TP15N0337T"));
  } else {
    await Firebase.initializeApp();
  }
}
