// import 'package:flutter/material.dart';
// import 'package:flutter_nhom6/btap2_v1.dart';
// import 'package:flutter_nhom6/btapth.dart';
// import 'package:flutter_nhom6/change_color_app.dart';
// import 'package:flutter_nhom6/form_dangky.dart';
// // import 'package:flutter_nhom6/form_dangky.dart';
// import 'package:flutter_nhom6/form_dangnhap.dart';
// import 'package:flutter_nhom6/loginpage.dart';
// import 'package:flutter_nhom6/my_news.dart';
// import 'package:flutter_nhom6/my_product.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: LoginForm());
//   }
// }
//cf12699246d14ed2a6ee6f2d7fff344e API key

import 'package:flutter/material.dart';
import 'package:flutter_nhom6/homepage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
