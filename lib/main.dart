import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart'; // ini hasil generate dari flutterfire configure

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const AuthExample(),
    );
  }
}

class AuthExample extends StatefulWidget {
  const AuthExample({super.key});

  @override
  State<AuthExample> createState() => _AuthExampleState();
}

class _AuthExampleState extends State<AuthExample> {
  String? _uid;

  Future<void> _signInAnonymously() async {
    try {
      UserCredential userCredential =
      await FirebaseAuth.instance.signInAnonymously();
      setState(() {
        _uid = userCredential.user?.uid;
      });
    } catch (e) {
      debugPrint("Error: $e");
    }
  }

  Future<void> _signOut() async {
    await FirebaseAuth.instance.signOut();
    setState(() {
      _uid = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Anonymous Login Example")),
      body: Center(
        child: _uid == null
            ? ElevatedButton(
          onPressed: _signInAnonymously,
          child: const Text("Mulai"),
        )
            : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Berhasil login!\nUID: $_uid"),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _signOut,
              child: const Text("Logout"),
            ),
          ],
        ),
      ),
    );
  }
}
