import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// Default Firebase options for this project.
class DefaultFirebaseOptions {
  static FirebaseOptions get android => const FirebaseOptions(
    apiKey:
        "AIzaSyBDLW2b-7K1cxgWQm3eqIBUafQu6BdQdTg", // จาก google-services.json
    appId:
        "1:687942210644:android:fc01939b322520d27749c1", // ตรงกับ com.galaxy18.galaxy18
    messagingSenderId: "687942210644",
    projectId: "sld-galaxy",
    databaseURL: "https://sld-galaxy-default-rtdb.firebaseio.com",
    storageBucket: "sld-galaxy.appspot.com",
  );

  static FirebaseOptions get ios => const FirebaseOptions(
    apiKey: "AIzaSyD-wIYC9Jpd45h8uHxXJDGlzhTiApSA1nI",
    appId: "1:687942210644:ios:adf5f857cf552d867749c1",
    messagingSenderId: "687942210644",
    projectId: "sld-galaxy",
    databaseURL: "https://sld-galaxy-default-rtdb.firebaseio.com",
    storageBucket: "sld-galaxy.appspot.com",
    iosBundleId: "com.galaxy18.galaxy18",
  );

  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions have not been configured for web.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }
}
