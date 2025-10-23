import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fullstackapp/models/restaurants.dart';
import 'package:fullstackapp/pages/welcome_screen.dart';
import 'package:fullstackapp/themes/theme_provider.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AppInitializer());
}

class AppInitializer extends StatefulWidget {
  const AppInitializer({super.key});

  @override
  State<AppInitializer> createState() => _AppInitializerState();
}

class _AppInitializerState extends State<AppInitializer> {
  late final Future<FirebaseApp> _initialization;

  @override
  void initState() {
    super.initState();
    _initialization = Firebase.initializeApp();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<FirebaseApp>(
      future: _initialization,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return MaterialApp(home: Scaffold(body: Center(child: Text('Firebase init error: ${snapshot.error}'))));
        }
        if (snapshot.connectionState == ConnectionState.done) {
          return MultiProvider(
            providers: [
              //theme provider
              ChangeNotifierProvider(create: (context) => ThemeProvider()),
              //restaurant provider
              ChangeNotifierProvider(create: (context) => Restaurant()),
            ],
            child: const MyApp(),
          );
        }
        return const MaterialApp(home: Scaffold(body: Center(child: CircularProgressIndicator())));
      },
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.active) {
            final user = snapshot.data;
            if (user == null) {
              return WelcomeScreen();
            }
            // User is signed in
            return WelcomeScreen(); // Replace with HomePage() if desired
          }
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        },
      ),
      theme: Provider.of<ThemeProvider>(context).themeData,
    );
  }
}
