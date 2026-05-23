

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:project_01_with_own_backend/pages/index..dart';
void main(){
  runApp(_main()) ;
}

class _main extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Backend",
      theme: ThemeData(
        primarySwatch: Colors.blue
      ),
      home: index(),
    );
  }
}
