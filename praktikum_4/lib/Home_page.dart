import 'package:flutter/material.dart';

class Home_Page extends StatelessWidget {
   Home_Page({super.key});

   final List<({int nilai ,DateTime tanggal})> listNilai = [
    (nilai : 80, tanggal : DateTime(2023, 1, 1)),
    (nilai : 80, tanggal : DateTime(2023, 1, 1)),
    (nilai : 80, tanggal : DateTime(2023, 1, 1)),
    (nilai : 80, tanggal : DateTime(2023, 1, 1)),
    (nilai : 80, tanggal : DateTime(2023, 1, 1)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 151, 184, 201),
      appBar: AppBar(
        title: CircleAvatar(backgroundImage: AssetImage('assets/images/1.jpg')),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Wellcome',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 204, 0, 255),
                  ),
                ),
                Text(
                  'Nama : John Doe - 1234567',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      body: Center(
        child: Column(
          // crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            heroCard(context),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                children: [
                  Container(child: Text("Riwayat Test TOUFEL", style: TextStyle(fontSize: 20, color: Colors.white) )),
                ],
              ),
            ),
            //list disini
            Expanded( 
              child : ListView.builder(
                itemCount: listNilai.length,
                itemBuilder: (contex, index){
                  final item = listNilai[index];
                  return Container(
                    margin : EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child : Column(
                      children :[
                        Text("Tanggal: ${item.tanggal}"),
                        Text("Nilai: ${item.nilai}")
                      ]
                    )
                  );
                }
                )
            )
          ],
         
        ),
      )
    );
  }

  Widget heroCard(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16),
      width: MediaQuery.of(context).size.width * 0.9,
      height: 150,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.blue,
            Colors.lightBlue,
            Colors.deepPurple,
            Colors.purple
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        
      ),
      child: Center(
        child : Column(
          children : [
            Text("Nilai TOUFEL anda", style: TextStyle(fontSize: 18, color: Colors.white)),
            Text("Lulus", style: TextStyle(fontSize: 30, color: Colors.white)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children:[
                    Text("Listening", style: TextStyle(fontSize: 16, color: Colors.white)),
                    Text("80", style: TextStyle(fontSize: 16, color: Colors.white))
                  ]
                ),
                Column(
                  children:[
                    Text("Struktural", style: TextStyle(fontSize: 16, color: Colors.white)),
                    Text("80", style: TextStyle(fontSize: 16, color: Colors.white))
                  ]
                ), 
                Column(
                  children:[
                    Text("Speaking", style: TextStyle(fontSize: 16, color: Colors.white)),
                    Text("80", style: TextStyle(fontSize: 16, color: Colors.white))
                  ]
                )
                
              ]
              
            )
          ]
        )
      ),
    );
  }
}
