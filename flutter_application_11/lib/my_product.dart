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
          // Ép kiểu dữ liệu trả về từ API
          List<Product> listSP = snap.data as List<Product>;
          
          return GridView.builder(
            padding: const EdgeInsets.all(10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, // Giữ nguyên 3 cột như bài cũ
              childAspectRatio: 0.7,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: listSP.length,
            itemBuilder: (context, index) {
              return itemSP(listSP[index]);
            },
          );
        }

        return const Center(child: Text("Không có dữ liệu"));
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
        child: Column(
          children: [
            Expanded(
              child: Image.network(sp.image, fit: BoxFit.contain),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sp.title,
                    style: const TextStyle(fontSize: 12),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '\$${sp.price}',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  // Logic vẽ sao giữ nguyên từ bài cũ
                  Row(
                    children: [
                      ...List.generate(5, (i) {
                        if (i < sp.rating.rate.floor()) {
                          return const Icon(Icons.star, color: Colors.amber, size: 12);
                        } else {
                          return const Icon(Icons.star_border, color: Colors.amber, size: 12);
                        }
                      }),
                    ],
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
          const SizedBox(height: 10),
          danhMuc(),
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
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        Text(
          '\$${product.price}',
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
      ],
    );
  }

  Widget danhMuc() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.blue[100],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        product.category.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          color: Colors.blue[900],
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget xepHangSao() {
    return Row(
      children: [
        ...List.generate(5, (i) {
          if (i < product.rating.rate.floor()) {
            return const Icon(Icons.star, color: Colors.amber, size: 20);
          } else if (i < product.rating.rate) {
            return const Icon(Icons.star_half, color: Colors.amber, size: 20);
          } else {
            return const Icon(Icons.star_border, color: Colors.amber, size: 20);
          }
        }),
        const SizedBox(width: 8),
        Text(
          '${product.rating.rate} (${product.rating.count} đánh giá)',
          style: const TextStyle(fontSize: 16, color: Colors.grey),
        ),
      ],
    );
  }

  Widget moTa() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Mô tả sản phẩm',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          product.description,
          style: const TextStyle(
            fontSize: 16,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget nutThemGioHang(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Đã thêm vào giỏ hàng!'),
              duration: Duration(seconds: 2),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 15),
          backgroundColor: Colors.blue,
        ),
        child: const Text(
          'Thêm vào giỏ hàng',
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
      ),
    );
  }
}