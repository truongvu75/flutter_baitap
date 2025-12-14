import 'dart:math';

import 'package:flutter/material.dart';

class ChangeColorApp extends StatefulWidget {
  ChangeColorApp({super.key});

  @override
  State<ChangeColorApp> createState() => _ChangeColorAppState();
}

class _ChangeColorAppState extends State<ChangeColorApp> {
  Color bgColor = Colors.purple;
  String bgColorString = "";

  List<Color> listColor = [
    Colors.red,
    Colors.yellow,
    Colors.green,
    Colors.blue,
    Colors.purple,
    Colors.orange,
  ];

  List<String> listColorString = [
    "Đỏ",
    "Vàng",
    "Xanh lá",
    "Xanh dương",
    "Tím",
    "Cam",
  ];
  void _changeColor() {
    var rand = Random();
    var i = rand.nextInt(listColor.length);
    setState(() {
      bgColor = listColor[i];
      bgColorString = listColorString[i];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'ChangeColorApp',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.yellow,
      ),
      body: myBody(),
    );
  }

  Widget myBody() {
    return Container(
      decoration: BoxDecoration(color: bgColor),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Màu hiện tại",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          Text(
            bgColorString,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton.icon(
                onPressed: _changeColor,
                icon: Icon(Icons.color_lens),
                label: Text("Đổi màu"),
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.refresh),
                label: Text('Đặt lại'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget block1() {
    return Row(children: [Icon(Icons.abc), Text('Ứng dụng đổi màu nền')]);
  }

  Widget block2() {
    return Column(
      children: [
        Text('Màu hiền tại'),
        Text('Tím'),
        Row(children: [left(), right()]),
      ],
    );
  }

  Widget left() {
    return Row(
      children: [
        ElevatedButton.icon(
          onPressed: () {},
          icon: Icon(Icons.color_lens),
          label: Text('Đổi màu'),
        ),
      ],
    );
  }

  Widget right() {
    return Row(
      children: [ElevatedButton.icon(onPressed: () {}, label: Text(''))],
    );
  }
}
