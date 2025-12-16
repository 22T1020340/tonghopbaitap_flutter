import 'package:flutter/material.dart';

class Classroom extends StatelessWidget { 
  const Classroom({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 3: Danh sách Lớp học'),
        backgroundColor: Colors.deepPurple, 
        foregroundColor: Colors.white,
      ),
      
      body: myBody(), 
    );
  }

  Widget myBody() {
    return ListView(
      scrollDirection: Axis.vertical,
      children: List.generate(20, (index) => item()),
    );
  }

  Widget item() {
    return Container(
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(8.0), 
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        color: Colors.amberAccent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Mobile programming",
                    style: TextStyle(
                      color: Color.fromARGB(255, 12, 91, 156),
                      fontSize: 20,
                      fontWeight: FontWeight.bold, 
                    ),
                  ),
                  Text("Instructor: Dung Nguyen"),
                ],
              ),
              const SizedBox(height: 5),
              const Text(
                "50 Students",
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
          IconButton(
            onPressed: () {
            },
            icon: const Icon(Icons.more_horiz),
          ),
        ],
      ),
    );
  }
}