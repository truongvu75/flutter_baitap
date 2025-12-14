import 'dart:math';

import 'package:flutter/material.dart';

class ChangeColorApp_v2 extends StatefulWidget {
  const ChangeColorApp_v2({super.key});

  @override
  State<ChangeColorApp_v2> createState() => _ChangeColorApp_v2State();
}

// ignore: camel_case_types
class _ChangeColorApp_v2State extends State<ChangeColorApp_v2> {
  Color bgColor = Colors.pink;
  String bgColorString = "";
  List<Color> lstColor = [
    Colors.red,
    Colors.yellow,
    Colors.green,
    Colors.blue,
    Colors.purple,
    Colors.orange,
  ];

  List<String> lstColorString = [
    "Đỏ",
    "Vàng",
    "Xanh lá cây",
    "Xanh dương",
    "Tím",
    "Cam",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Change Color App',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 26,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.grey,
      ),
      body: MyBody(),
    );
  }

  void _GetColor() {
    var rd = Random();
    var i = rd.nextInt(lstColor.length);
    setState(() {
      bgColor = lstColor[i];
      bgColorString = lstColorString[i];
    });
  }

  Widget MyBody() {
    return Container(
      decoration: BoxDecoration(color: bgColor),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Màu hiện tại',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
          ),
          Text(
            bgColorString,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton.icon(
                onPressed: _GetColor,
                label: Text('Đổi màu'),
                icon: Icon(Icons.color_lens_outlined, color: Colors.amber),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    bgColor = Colors.pink;
                    bgColorString = "Hồng";
                  });
                },
                label: Text('Đặt lại'),
                icon: Icon(Icons.refresh_outlined, color: Colors.black),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
