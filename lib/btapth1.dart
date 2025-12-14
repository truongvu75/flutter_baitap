import 'package:flutter/material.dart';

class BaiTH1 extends StatefulWidget {
  BaiTH1({super.key});
  // int num = 7;

  @override
  State<BaiTH1> createState() => _BaiTH1State();
}

class _BaiTH1State extends State<BaiTH1> {
  int num = 7;

  void _Giam() {
    setState(() {
      if (num > 0) {
        num--;
      }
    });
  }

  void _Tang() {
    setState(() {
      num++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Ứng dụng Đếm số',
          style: TextStyle(fontSize: 26, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: myBody(),
    );
  }

  Widget myBody() {
    return Container(
      decoration: BoxDecoration(color: Colors.grey),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Giá trị hiện tại:',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
          ),
          Text(
            '$num',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 30,
              color: Colors.red,
            ),
          ),
          block(),
        ],
      ),
    );
  }

  Widget block() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ElevatedButton.icon(
            onPressed: _Giam,
            icon: Icon(Icons.exposure_minus_1),
            label: Text('Giảm'),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          ),
          ElevatedButton.icon(
            onPressed: () {
              setState(() {
                num = 7;
              });
            },
            icon: Icon(Icons.refresh),
            label: Text('Đặt lại'),
          ),
          ElevatedButton.icon(
            onPressed: _Tang,
            icon: Icon(Icons.plus_one),
            label: Text('Tăng'),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
          ),
        ],
      ),
    );
  }
}
