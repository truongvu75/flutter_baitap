import 'package:flutter/material.dart';

// import các bài
import 'classroom.dart';
import 'diadiemdulich.dart';
import 'diadiemdulich2.dart';
import 'btapth1.dart'; //Ung dung dem so
import 'change_color_app.dart'; //Ung dung doi mau nen
import 'btap2_v1.dart'; //Dem nguoc tgian
import 'form_dangnhap.dart';
import 'form_dangky.dart';
import 'my_product.dart'; //bai9
import 'detailpage.dart'; //bai9
import 'loginpage.dart'; //bai10
import 'profilepage.dart'; //bai10

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Widget currentPage = const Center(
    child: Text('Chọn bài tập bên trái', style: TextStyle(fontSize: 20)),
  );

  void openPage(Widget page) {
    setState(() {
      currentPage = page;
    });
    Navigator.pop(context); // đóng drawer
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bài tập Flutter')),

      /// MENU BÊN TRÁI
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Danh sách bài',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),

            ListTile(
              title: const Text('Classroom'),
              onTap: () => openPage(const Classroom()),
            ),

            ListTile(
              title: const Text('Địa điểm du lịch trên thế giới'),
              onTap: () => openPage(const DiaDiemDuLich()),
            ),

            ListTile(
              title: const Text('Địa điểm du lịch'),
              onTap: () => openPage(const DiaDiemDuLich2()),
            ),

            ListTile(
              title: const Text('Ứng dụng đếm số'),
              onTap: () => openPage(BaiTH1()),
            ),

            ListTile(
              title: const Text('Ứng dụng đổi màu nền'),
              onTap: () => openPage(const ChangeColorApp_v2()),
            ),

            ListTile(
              title: const Text('Đếm ngược thời gian'),
              onTap: () => openPage(const CountdownApp()),
            ),

            ListTile(
              title: const Text('Form đăng nhập'),
              onTap: () => openPage(FormDangNhap()),
            ),

            ListTile(
              title: const Text('Form đăng ký'),
              onTap: () => openPage(FormDangKy()),
            ),

            ListTile(
              title: const Text('Danh sách sản phẩm (API)'),
              onTap: () => openPage(const MyProduct()),
            ),

            ListTile(
              title: const Text('Thông tin cá nhân'),
              onTap: () => openPage(LoginForm()),
            ),
          ],
        ),
      ),

      /// NỘI DUNG CHÍNH
      body: currentPage,
    );
  }
}
