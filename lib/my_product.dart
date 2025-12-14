import 'package:flutter/material.dart';
import 'package:flutter_nhom6/api.dart';
import 'package:flutter_nhom6/detailpage.dart';
import 'package:flutter_nhom6/model/product.dart';

class MyProduct extends StatefulWidget {
  const MyProduct({super.key});

  @override
  State<MyProduct> createState() => _MyProductState();
}

class _MyProductState extends State<MyProduct> {
  @override
  void initState() {
    super.initState();
    test_api.getAllProduct();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Danh sách sản phẩm',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.deepOrangeAccent,
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: test_api.getAllProduct(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.done)
            return myListView(snap.data!);
          else
            return CircularProgressIndicator();
        },
      ),
    );
  }

  Widget myListView(List<Product> lsProduct) {
    return Padding(
      padding: EdgeInsets.all(8.0),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.65,
        ),
        itemCount: lsProduct.length,
        itemBuilder: (context, index) {
          return myItem(lsProduct[index]);
        },
      ),
    );
  }

  Widget myItem(Product p) {
    var img = p.image;

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailPage(product: p)),
        );
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: left(img), flex: 4),
            Expanded(child: right(p), flex: 6),
          ],
        ),
      ),
    );
  }

  Widget right(Product p) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            p.title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            maxLines: 3,
            overflow: TextOverflow.ellipsis, //Hiển thị ... khi bị tràn
          ),
          SizedBox(height: 4),
          Text(
            "${p.price.toString()} \$",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: Colors.redAccent,
            ),
          ),
          SizedBox(height: 4),

          Row(
            // mainAxisAlignment: MainAxisAlignment.start,
            children: [
              buildStars(p.rating.rate),
              Padding(
                padding: const EdgeInsets.only(right: 3.0, left: 3.0),
                child: Text(
                  p.rating.rate.toString(),
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              // SizedBox(height: 4),
              Text(
                '(${p.rating.count.toString()})',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget left(img) {
    //ảnh
    return Container(
      width: double.infinity,

      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Image.network(img, fit: BoxFit.contain),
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
