import 'package:flutter/material.dart';
import 'package:flutter_nhom6/api.dart';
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
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: test_api.getAllProduct(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.done)
            return myListView(snap.data!);
          else
            return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  // =====================================================================
  // HIỂN THỊ 3 SẢN PHẨM / DÒNG BẰNG LISTVIEW
  // =====================================================================
  Widget myListView(List<Product> lsProduct) {
    List<Widget> rows = [];

    for (int i = 0; i < lsProduct.length; i += 3) {
      final sub = lsProduct.skip(i).take(3).toList();

      rows.add(
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: sub.map((p) {
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: myItem(p),
                ),
              );
            }).toList(),
          ),
        ),
      );
    }

    return ListView(children: rows);
  }

  // =====================================================================
  // HIỂN THỊ 1 SẢN PHẨM
  // =====================================================================
  Widget myItem(Product p) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          // ảnh
          Container(
            height: 80,
            padding: EdgeInsets.all(8),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                p.image,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: Icon(Icons.image_not_supported),
                  );
                },
              ),
            ),
          ),

          // text + rating
          right(p),
        ],
      ),
    );
  }

  // =====================================================================
  // HIỂN THỊ SAO THEO RATING
  // =====================================================================
  Widget buildStars(double rate) {
    List<Widget> stars = [];
    int fullStars = rate.floor();
    bool hasHalfStar = (rate - fullStars) >= 0.5;

    // sao đầy
    for (int i = 0; i < fullStars; i++) {
      stars.add(Icon(Icons.star, size: 14, color: Colors.amber));
    }

    // sao nửa
    if (hasHalfStar) {
      stars.add(Icon(Icons.star_half, size: 14, color: Colors.amber));
    }

    // sao rỗng
    while (stars.length < 5) {
      stars.add(Icon(Icons.star_border, size: 14, color: Colors.amber));
    }

    return Row(children: stars);
  }

  // =====================================================================
  // THÔNG TIN TEXT + RATING
  // =====================================================================
  Widget right(Product p) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${p.title}',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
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
          Text(
            '${p.category}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
          SizedBox(height: 4),

          // ⭐⭐⭐⭐⭐ + số rate + số lượng đánh giá
          Row(
            children: [
              buildStars(p.rating.rate),
              SizedBox(width: 6),
              Text(
                p.rating.rate.toString(),
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              SizedBox(width: 4),
              Text(
                "(${p.rating.count})",
                style: TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
