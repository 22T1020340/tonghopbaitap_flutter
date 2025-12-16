import 'package:dio/dio.dart';
import 'model/news.dart';

class API {
  Future<List<News>> getAllNews() async {
    var dio = Dio();
    var url = 'https://newsapi.org/v2/everything?q=tesla&apiKey=6d79251e404f49dcb7ccfa8abf701092';
    
    List<News> ls = [];
    
    try {
      var response = await dio.request(url);
      
      if (response.statusCode == 200) {
        Map<String, dynamic> data = response.data;
        List articles = data['articles'] ?? [];
        ls = articles.map((json) => News.fromJson(json)).toList();
      } else {
        print('Loi: ${response.statusCode}');
      }
    } catch (e) {
      print('Loi: $e');
    }
    
    return ls;
  }
}

var testAPI = API();