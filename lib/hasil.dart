import 'package:flutter/material.dart';
import 'quiz.dart';



class Hasil extends StatefulWidget {
  final int skor;
  const Hasil({super.key, required this.skor});

  @override
  State<Hasil> createState() => _HasilState();
}

class _HasilState extends State<Hasil> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Hasil Akhir'),centerTitle: true,),
        body: Column(
          children: [
            SizedBox(
              child: Text('Skor Anda : ${widget.skor}'),
            ),
            SizedBox(
              height: 10,
            ),SizedBox(
              child: Text('Skor Musuh : '),
            ),
            Container(
              width: double.infinity,
              height : 380,
              child: Card(
                elevation: 5,
                margin: EdgeInsets.all(20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'This is the content inside the card. You can add any widgets here like Text, Image, etc'
                            'help urua daufahj adhaf adjfaidhf ajdhafkdhfa hjaegohoi ajhdjahf hjahdka.'
                            'This is the content inside the card. You can add any widgets here like Text, Image, etc'
                            'help urua daufahj adhaf adjfaidhf ajdhafkdhfa hjaegohoi ajhdjahf hjahdka.',
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            //SizedBox(height: 10),
            SizedBox(
              child: ElevatedButton(onPressed: (){}, child: Text('Main Lagi')),
            ),
            SizedBox(height: 10),
            SizedBox(
              child: ElevatedButton(onPressed: (){}, child: Text('Kembali')),
            ),
          ],
        ),
      ),
    );
  }
}
