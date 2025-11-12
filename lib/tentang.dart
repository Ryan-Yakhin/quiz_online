import 'package:flutter/material.dart';
import 'package:game_quiz/logoscreen.dart';

class Tentang extends StatelessWidget {
  const Tentang({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Tentang Aplikasi'),
          centerTitle: true,
          leading: IconButton(onPressed: (){
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const LogoScreen())
            );
          },
              icon: Icon(Icons.arrow_back)
          )
          ,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 200,
                child: Image.asset(
                  'assets/logoo.png',
                  //height: 400,
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: Text('Masukan Text'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
