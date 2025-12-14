import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final Map<String, dynamic> user;

  ProfilePage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Thông tin tài khoản"),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(
                user["image"] ?? "https://via.placeholder.com/150",
              ),
            ),
            SizedBox(height: 15),

            Text(
              "${user["firstName"] ?? ""} ${user["lastName"] ?? ""}",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 5),
            Text(
              "@${user["username"] ?? "unknown"}",
              style: TextStyle(color: Colors.grey[700], fontSize: 16),
            ),

            SizedBox(height: 20),
            Divider(),

            _infoRow("Email", user["email"] ?? "Không có"),
            _infoRow("Giới tính", user["gender"] ?? "Không có"),

            // Các trường không tồn tại → thay bằng default
            _infoRow("Tuổi", user["age"]?.toString() ?? "Không có"),
            _infoRow("Số điện thoại", user["phone"] ?? "Không có"),

            _infoRow(
              "Địa chỉ",
              user["address"] != null
                  ? "${user["address"]["address"]}, ${user["address"]["city"]}"
                  : "Không có",
            ),

            _infoRow(
              "Công ty",
              user["company"] != null ? user["company"]["name"] : "Không có",
            ),

            _infoRow(
              "Phòng/Bộ phận",
              user["company"] != null
                  ? user["company"]["department"]
                  : "Không có",
            ),

            SizedBox(height: 25),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: EdgeInsets.symmetric(horizontal: 25, vertical: 12),
              ),
              child: Text("Đăng xuất"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              title,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
          Expanded(flex: 4, child: Text(value, style: TextStyle(fontSize: 16))),
        ],
      ),
    );
  }
}
