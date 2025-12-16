import 'package:dio/dio.dart';
import 'package:flutter_application_11/model/product.dart';
class API{
  Future<List<Product>> getAllProduct() async {
    var dio = Dio();
    var url = 'https://fakestoreapi.com/products';
    var response = await dio.request(url);
    List<Product> ls = [];
    if (response.statusCode == 200){
      List data = response.data;
      ls = data.map((json) => Product.fromJson(json)).toList();
    }
    else{
      print('Loi');
    }
    return ls;
  }
}
var testAPI = API();
//bai tap: giao dien thuong mai
//rating du lieu o cuoi thanh so sao