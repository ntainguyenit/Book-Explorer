import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import './providers/app_provider.dart';
import './screens/home_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => AppProvider(),
      child: MaterialApp(
        title: 'Book Explorer',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          primaryColor: Colors.blue,
          appBarTheme: AppBarTheme(backgroundColor: Colors.blue),
        ),
        home: HomeScreen(),
      ),
    );
  }
}
