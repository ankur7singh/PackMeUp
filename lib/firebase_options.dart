import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBOO0z_G94Y_qAw6b6bh64MCMP1o6IlTsE',
    appId: '1:17899776416:android:2f5ebd1642f056d89b5cc5',
    messagingSenderId: '17899776416',
    projectId: 'packmeup-16d53',
    storageBucket: 'packmeup-16d53.firebasestorage.app',
  );
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDfnhsVD1BWwOCb--wLjfjcZOuc9_2-ONw',
    appId: '1:17899776416:ios:72060ee868a8a5529b5cc5',
    messagingSenderId: '17899776416',
    projectId: 'packmeup-16d53',
    storageBucket: 'packmeup-16d53.firebasestorage.app',
    iosBundleId: 'com.example.packmeup',
  );
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBmXINchnM26sXGPE_bzfk0ySux44BONw0',
    appId: '1:17899776416:web:4a3be4896eb88f799b5cc5',
    messagingSenderId: '17899776416',
    projectId: 'packmeup-16d53',
    authDomain: 'packmeup-16d53.firebaseapp.com',
    storageBucket: 'packmeup-16d53.firebasestorage.app',
    measurementId: 'G-8050GVFBNV',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDfnhsVD1BWwOCb--wLjfjcZOuc9_2-ONw',
    appId: '1:17899776416:ios:72060ee868a8a5529b5cc5',
    messagingSenderId: '17899776416',
    projectId: 'packmeup-16d53',
    storageBucket: 'packmeup-16d53.firebasestorage.app',
    iosBundleId: 'com.example.packmeup',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyBmXINchnM26sXGPE_bzfk0ySux44BONw0',
    appId: '1:17899776416:web:f3da14b0c89922b89b5cc5',
    messagingSenderId: '17899776416',
    projectId: 'packmeup-16d53',
    authDomain: 'packmeup-16d53.firebaseapp.com',
    storageBucket: 'packmeup-16d53.firebasestorage.app',
    measurementId: 'G-SZ8WKM2Q8P',
  );
}
