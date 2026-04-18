// Fichier de config Firebase pour Ivoira
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError('Web pas configuré pour Ivoira');
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        throw UnsupportedError('iOS pas configuré pour Ivoira');
      default:
        throw UnsupportedError('Plateforme non configurée');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'A_REMPLACER',
    appId: 'A_REMPLACER',
    messagingSenderId: 'A_REMPLACER',
    projectId: 'A_REMPLACER',
    storageBucket: 'A_REMPLACER',
  );
}
