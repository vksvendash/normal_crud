import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:form_validations/providers/home_page_provider.dart';
import 'package:provider/provider.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
    );
  }
}
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var provider=ChangeNotifierProvider<HomePageProvider>(create: (context) => HomePageProvider(),);
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
