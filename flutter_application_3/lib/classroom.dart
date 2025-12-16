import 'package:flutter/material.dart';
import 'package:flutter_application_3/main.dart';
class classroom extends StatelessWidget{
  Widget build(BuildContext context){
    return Scaffold(
      body: SafeArea(child: child:myBody())
    );
  }
  Widget myBody(){
    return ListView(
      scrollDirection: Axis.vertical,
      children: List.generate(20, (index)=>item()){
        return item();
      }),
    );
  }
  Widget item(){
    return Container(
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        color: Colors.amberAccent,
        borderRadius: BorderRadius.circular(10)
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

                children: [
                  Text("Mobile programing" style: TextStyle(color: Color.fromARGB(255, 12, 91, 156),fontSize: 20, fontWeight: ,),
                  Text("Instutor: Dung Nguyen")
                ]
              )
              Text("50 Students" style: TextStyle(color: Colors.grey),)
            ],
          )
          IconButton(onPressed: (){print("Hello")}, icon: Icon.more_horiz);
        ]
      ),
    );
  }
}