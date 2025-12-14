import 'package:dio/dio.dart';
import 'package:flutter_nhom6/model/product.dart';

class API {
  Future<List<Product>> getAllProduct() async {
    var dio = Dio(); //Chuẩn bị để gọi API
    var response = await dio.request(
      'https://fakestoreapi.com/products',
    ); //Gửi request(Mặc định là GET)
    List<Product> lsProduct = [];
    if (response.statusCode == 200) {
      List ls = response.data; //Nhận về JSON dạng danh sách
      lsProduct = ls
          .map((json) => Product.fromJson(json))
          .toList(); //Chuyển JSON thành model Product
    } else {
      print('Loi roi !!!');
    }
    return lsProduct;
  }
}

var test_api = API();
