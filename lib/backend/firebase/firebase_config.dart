import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyDrlnOnVL_a8iBPvtxD9Z7E95drI8QTfXI",
            authDomain: "insurance-ja4q0z.firebaseapp.com",
            projectId: "insurance-ja4q0z",
            storageBucket: "insurance-ja4q0z.firebasestorage.app",
            messagingSenderId: "420214290420",
            appId: "1:420214290420:web:b98eb0727dd36280dc6ba1",
            measurementId: "G-G5Z6YRSYVF"));
  } else {
    await Firebase.initializeApp();
  }
}
