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
    return MultiProvider(providers: [ChangeNotifierProvider(create:(context)=> sliderprovider())],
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
    final slider=context.watch<sliderprovider>();
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
         Row(mainAxisAlignment: MainAxisAlignment.center,
         children: [Text(slider.count.toStringAsFixed(0))],),
         Row(mainAxisAlignment: MainAxisAlignment.center,children: [
          FloatingActionButton(onPressed:(){
          context.read<sliderprovider>().valueincrement();
          }),
          SizedBox(width: 10,),
          FloatingActionButton(onPressed: (){
            context.read<sliderprovider>().valuedricement();
          })
         ],
         )
        
        ],
      ),
      
    );
  }
}