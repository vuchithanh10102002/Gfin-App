import 'package:flutter/material.dart';
import './app/app.dart';
import 'package:firebase_core/firebase_core.dart';
// import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Khởi tạo Firebase
  await Firebase.initializeApp(
    // Nếu dùng FlutterFire CLI, uncomment dòng này:
    // options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const App());
}