import 'package:flutter/material.dart';
import 'api.dart'; 
import 'model/product.dart';

class MyProduct extends StatefulWidget {
  const MyProduct({super.key});

  @override
  State<MyProduct> createState() => _MyProductState();
}

class _MyProductState extends State<MyProduct> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cửa hàng"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: myBody(),
    );
  }

  Widget myBody() {
    return FutureBuilder(
      future: testAPI.getAllProduct(), 
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        
        if (snap.hasError) {
          return Center(child: Text("Lỗi: ${snap.error}"));
        }

        if (snap.hasData) {
          List<Product> listSP = snap.data as List<Product>;
          
          return GridView.builder(
            padding: const EdgeInsets.all(10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: listSP.length,
            itemBuilder: (context, index) {
              return itemSP(listSP[index]);
            },
          );
        }

        return const Center(child: Text("Không có sản phẩm nào"));
      },
    );
  }

  Widget itemSP(Product sp) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProductDetail(product: sp)),
        );
      },
      child: Card(
        elevation: 3,
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.network(sp.image, fit: BoxFit.contain),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sp.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "\$${sp.price}",
                    style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductDetail extends StatelessWidget {
  final Product product;
  
  const ProductDetail({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chi tiết sản phẩm')),
      body: myBody(context),
    );
  }

  Widget myBody(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          anhSanPham(),
          const SizedBox(height: 20),
          tenVaGia(),
          const SizedBox(height: 15),
          xepHangSao(),
          const SizedBox(height: 20),
          moTa(),
          const SizedBox(height: 30),
          nutThemGioHang(context),
        ],
      ),
    );
  }

  Widget anhSanPham() {
    return Center(
      child: Image.network(
        product.image,
        height: 300,
        fit: BoxFit.contain,
      ),
    );
  }

  Widget tenVaGia() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          product.title,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Text(
          "\$${product.price}",
          style: const TextStyle(fontSize: 28, color: Colors.green, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget xepHangSao() {
    return Row(
      children: List.generate(5, (index) {
        // Nếu index nhỏ hơn số sao (đã làm tròn) thì vẽ sao vàng, ngược lại vẽ sao rỗng
        if (index < product.rating.rate.round()) {
          return const Icon(Icons.star, color: Colors.amber, size: 24);
        } else {
          return const Icon(Icons.star_border, color: Colors.amber, size: 24);
        }
      }),
    );
  }

  Widget moTa() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Mô tả:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(
          product.description,
          style: const TextStyle(fontSize: 16, height: 1.5),
        ),
      ],
    );
  }

  Widget nutThemGioHang(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Đã thêm vào giỏ hàng!')),
          );
        },
        child: const Text('THÊM VÀO GIỎ', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}