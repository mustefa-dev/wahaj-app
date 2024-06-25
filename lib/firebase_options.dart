import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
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

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyC701nIePXCUoSbMUEbEbx7jUeloJJABNA',
    appId: '1:576164316677:web:427f3a5ccc173e687c7e6c',
    messagingSenderId: '576164316677',
    projectId: 'wahaj-55b8e',
    authDomain: 'wahaj-55b8e.firebaseapp.com',
    storageBucket: 'wahaj-55b8e.appspot.com',
    measurementId: 'G-F8E1876P91',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDVpJ-P6BHWDHZGZbZ27tMvymIzDMnoIqs',
    appId: '1:576164316677:android:860dc8fdbe788b3e7c7e6c',
    messagingSenderId: '576164316677',
    projectId: 'wahaj-55b8e',
    storageBucket: 'wahaj-55b8e.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAGrrsqzwKHrXQo1LeggxaZxeMU1X2SJKU',
    appId: '1:576164316677:ios:140c932f17a6b1d67c7e6c',
    messagingSenderId: '576164316677',
    projectId: 'wahaj-55b8e',
    storageBucket: 'wahaj-55b8e.appspot.com',
    iosBundleId: 'com.wahaj',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyAGrrsqzwKHrXQo1LeggxaZxeMU1X2SJKU',
    appId: '1:576164316677:ios:140c932f17a6b1d67c7e6c',
    messagingSenderId: '576164316677',
    projectId: 'wahaj-55b8e',
    storageBucket: 'wahaj-55b8e.appspot.com',
    iosBundleId: 'com.wahaj',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyC701nIePXCUoSbMUEbEbx7jUeloJJABNA',
    appId: '1:576164316677:web:dc31246e45b954f77c7e6c',
    messagingSenderId: '576164316677',
    projectId: 'wahaj-55b8e',
    authDomain: 'wahaj-55b8e.firebaseapp.com',
    storageBucket: 'wahaj-55b8e.appspot.com',
    measurementId: 'G-C2YXHF8NN5',
  );
}
