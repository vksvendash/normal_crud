import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:form_validations/all_address.dart';
import 'package:form_validations/edit_provider.dart';
import 'package:provider/provider.dart';

import 'add_new_detail.dart';
void main(){
  runApp(MultiProvider(providers: [ChangeNotifierProvider(create: (context) => EditDetailsProvider(),)
  ],child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AllAddress(),
    );
  }
}
