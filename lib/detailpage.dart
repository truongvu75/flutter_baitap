import 'package:flutter/material.dart';
import 'package:flutter_nhom6/model/product.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('')),
      body: myBody(),
      bottomNavigationBar: Container(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: Colors.deepOrange),
            child: SizedBox(
              height: 45,
              width: double.infinity,
              child: Center(
                child: Text(
                  'Mua với voucher ${product.price.toString()}\$',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget myBody() {
    return SingleChildScrollView(
      // width: 150,
      // height: 150,
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          // mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: 250,
              width: double.infinity,
              alignment: Alignment.center,
              child: Image.network(product.image, fit: BoxFit.contain),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                product.title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "${product.price.toString()}\$",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.red,
                    ),
                  ),
                  Row(
                    children: [
                      buildStars(product.rating.rate),
                      Padding(
                        padding: const EdgeInsets.only(left: 3.0),
                        child: Text(
                          product.rating.rate.toString(),
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 3.0),
                        child: Text(
                          "(${product.rating.count.toString()})",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(product.description, style: TextStyle(fontSize: 14)),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildStars(double rate) {
    List<Widget> stars = []; //List chứa sao
    int fullStars = rate.floor(); //Lấy số sao nguyên
    bool haftStars = (rate - fullStars) >= 0.5; //Lấy sao nửa

    for (int i = 0; i < fullStars; i++) {
      stars.add(Icon(Icons.star, size: 14, color: Colors.amber));
    }

    if (haftStars) {
      //Thêm sao nửa
      stars.add(Icon(Icons.star_half, size: 14, color: Colors.amber));
    }

    while (stars.length < 5) {
      //Thêm sao rỗng cho đủ 5 sao
      stars.add(Icon(Icons.star_border, size: 14, color: Colors.amber));
    }

    return Row(children: stars);
  }
}
