import 'dart:math';
import 'package:flutter/material.dart';

class Classroom extends StatelessWidget {
  const Classroom({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: myBody());
  }

  Widget myBody() {
    return ListView(
      scrollDirection: Axis.vertical,
      // children: [block(), block()],
      children: List.generate(10, (index) => block()),
    );
  }

  Color getRandomColor() {
    final random = Random();

    return Color.fromARGB(
      255,
      80 + random.nextInt(100),
      80 + random.nextInt(100),
      80 + random.nextInt(100),
    );
  }

  Widget block() {
    return Container(
      margin: EdgeInsets.only(top: 0, left: 20, right: 20, bottom: 10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        // border: Border.all(color: Colors.black),
        color: getRandomColor(),
        borderRadius: BorderRadius.circular(10),
      ),
      height: 100,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [leftChild(), rightChild()],
      ),
    );
  }

  Widget leftChild() {
    var monHoc = "Lập trình Mobile";
    var maLop = "2025-2026.TIN1023";
    var soHocVien = "52 học viên";
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              monHoc,
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(maLop, style: TextStyle(color: Colors.white)),
          ],
        ),
        Text(soHocVien, style: TextStyle(color: Colors.white)),
      ],
    );
  }

  Widget rightChild() {
    return IconButton(
      icon: Icon(Icons.more_horiz),
      onPressed: () {},
      color: Colors.white,
    );
  }

  // Widget block2() {
  //   var monHoc = "XML và ứng dụng";
  //   var maLop = "2025-2026.TIN1025";
  //   var soHocVien = "52 học viên";
  //   return Padding(
  //     padding: const EdgeInsets.all(8.0),
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //       children: [
  //         Column(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             Column(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Text(monHoc, style: TextStyle(color: Colors.black)),
  //                 Text(maLop, style: TextStyle(color: Colors.black)),
  //               ],
  //             ),
  //             Text(soHocVien, style: TextStyle(color: Colors.black)),
  //           ],
  //         ),
  //         IconButton(icon: Icon(Icons.more_horiz), onPressed: () {}),
  //       ],
  //     ),
  //   );
  // }
}
