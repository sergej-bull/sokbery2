import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyAhKfJ4NZQdLGx54BYoYTGGJsLtEoRjCCk",
            authDomain: "sokbery-1nse10.firebaseapp.com",
            projectId: "sokbery-1nse10",
            storageBucket: "sokbery-1nse10.firebasestorage.app",
            messagingSenderId: "630389941887",
            appId: "1:630389941887:web:23cb7ce287320b3df1414a"));
  } else {
    await Firebase.initializeApp();
  }
}
