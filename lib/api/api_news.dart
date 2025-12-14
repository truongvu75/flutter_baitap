import 'package:dio/dio.dart';
import 'package:flutter_nhom6/model/news.dart';

// ignore: camel_case_types
class API_NEWS {
  Future<News> getAllNews() async {
    var dio = Dio();
    var response = await dio.get(
      'https://newsapi.org/v2/everything?domains=wsj.com&apiKey=cf12699246d14ed2a6ee6f2d7fff344e',
    );

    if (response.statusCode == 200) {
      return News.fromJson(response.data);
    } else {
      throw Exception("API Error");
    }
  }
}

var test_newsapi = API_NEWS();
