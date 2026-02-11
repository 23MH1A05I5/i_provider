import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:i_provider/providers/count_provider.dart';
import 'package:provider/provider.dart';

void main(){
  runApp(Mycore());
}
class Mycore extends StatelessWidget {
  const Mycore({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [ChangeNotifierProvider(create:(context)=> countprovider())],
    child: Myapp(),
    );
  }
}
class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: counterscreen(),
    );
  }
}
class counterscreen extends StatelessWidget {
  const counterscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Consumer<countprovider>(builder:(context, value, child) => 
        Text("${value.count}",style: TextStyle(fontSize: 30),)),

      ),
      floatingActionButton: FloatingActionButton(onPressed: 
      (){
        context.read<countprovider>().increment();
      }),
    );
  }
}