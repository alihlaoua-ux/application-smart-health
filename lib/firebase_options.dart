// lib/firebase_options.dart
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBSnm6-XwZrB3ZHsV1qlwFpQrlB2EBBF44',
    appId: '1:562223607596:android:2e511093939fb709b5c689',
    messagingSenderId: '562223607596',
    projectId: 'smart-health-assitent-app',
    storageBucket: 'smart-health-assitent-app.firebasestorage.app',
    databaseURL:
        "https://smart-health-assitent-app-default-rtdb.firebaseio.com",
  );
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCNDGJvucIsf6eDxecO0sNJnw9YmNpXtqU',
    appId: '1:562223607596:web:c2e5c53aedda47f0b5c689',
    messagingSenderId: '562223607596',
    projectId: 'smart-health-assitent-app',
    authDomain: 'smart-health-assitent-app.firebaseapp.com',
    storageBucket: 'smart-health-assitent-app.firebasestorage.app',
    databaseURL:
        "https://smart-health-assitent-app-default-rtdb.firebaseio.com",
  );
}
