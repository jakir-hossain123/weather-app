import 'package:flutter/material.dart';

class StyleExtention extends StatelessWidget {
  const StyleExtention({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor:Colors.black54,
        title: Text('Push Ups',style: Theme.of(context).textTheme.headlineLarge,),
        centerTitle: true,
        elevation: 9,
        scrolledUnderElevation: 0,

      ),
      body: 
      Column(children: [
        const SizedBox(height: 20,),
         Padding(
           padding: const EdgeInsets.all(12.0),
           child: Image.asset('assets/images/Video.png'),
         )
      ],),
    );
  }
}
