import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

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

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyA1dDtMfC-AQxnKWAiOjU8cyodtVosOc2Q',
    appId: '1:831438137649:web:53a7b57b774e64f723a810', // Estimated from android ID, user should verify
    messagingSenderId: '831438137649',
    projectId: 'queencarry-e7523',
    authDomain: 'queencarry-e7523.firebaseapp.com',
    storageBucket: 'queencarry-e7523.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyA1dDtMfC-AQxnKWAiOjU8cyodtVosOc2Q',
    appId: '1:831438137649:android:e7c47f22f2736ffc23a810',
    messagingSenderId: '831438137649',
    projectId: 'queencarry-e7523',
    storageBucket: 'queencarry-e7523.firebasestorage.app',
  );
}
