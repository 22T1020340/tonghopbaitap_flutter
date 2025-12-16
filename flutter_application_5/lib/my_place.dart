import 'package:flutter/material.dart';

class MyPlace extends StatelessWidget {
  const MyPlace({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Place")),
      body: ListView(
        children: [
          block1(), 
          block2(), 
          block3(),
          block4(), 
        ],
      ),
    );
  }

  Widget block1() {
    var src = "https://images.unsplash.com/photo-1759109220887-6768eda42293?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHwyOHx8fGVufDB8fHx8fA%3D%3D";
    return Image.network(src, fit: BoxFit.cover);
  }

  Widget block2() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Bánh trung thu",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              SizedBox(height: 5),
              Text(
                "Nhân thập cẩm",
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
          Row(
            children: const [
              Icon(Icons.star, color: Colors.red),
              SizedBox(width: 4),
              Text("5"),
            ],
          )
        ],
      ),
    );
  }
  Widget block3() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildButton(Icons.call, "CALL"),
        _buildButton(Icons.near_me, "ROUTE"),
        _buildButton(Icons.share, "SHARE"),
      ],
    );
  }

  Widget _buildButton(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.blue),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.blue)),
      ],
    );
  }

  Widget block4() {
    var data = "Con cò bé bé, nó đậu cành tre, đi không hỏi mẹ biết đi đường nào , khi đi em hỏi, khi về em chào, miệng em chúm chím mẹ có yêu không nào.";
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Text(data, softWrap: true),
    );
  }
}
