

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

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
      home: _main_backend(),
    );
  }
}

class _main_backend extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [Text("First backend ")],
        title: Text("Backend"),
        leading: Icon(Icons.eighteen_mp_outlined),
      ),

      body: Container(
        child: Text("Hello world" , style: TextStyle(fontSize: 40 , fontWeight: FontWeight.bold),),
      ),

    );
  }

}