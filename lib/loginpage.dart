import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:flutter_nhom6/profilepage.dart';

class LoginForm extends StatefulWidget {
  LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool isLoading = false;

  Future<void> login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    final dio = Dio();

    try {
      final response = await dio.post(
        "https://dummyjson.com/auth/login",
        data: {
          "username": _usernameController.text.trim(),
          "password": _passwordController.text.trim(),
          "expiresInMins": 30,
        },
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
          },
        ),
      );

      final token = response.data["accessToken"];

      final me = await dio.get(
        "https://dummyjson.com/auth/me",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );

      final userData = me.data;

      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => ProfilePage(user: userData)),
      );
    } on DioException catch (e) {
      print("DIO ERROR: ${e.response?.data}");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Sai tài khoản hoặc mật khẩu")));
    } catch (e) {
      print("OTHER ERROR: $e");
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Form Đăng nhập',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: myBody(),
    );
  }

  Widget myBody() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextFormField(
              controller: _usernameController,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.account_circle_rounded),
                labelText: "Tên người dùng",
                border: OutlineInputBorder(),
              ),
              validator: (value) =>
                  value!.isEmpty ? "Vui lòng nhập tên người dùng" : null,
            ),

            const SizedBox(height: 20),

            TextFormField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.lock_outline),
                labelText: "Mật khẩu",
                border: OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                  onPressed: () {
                    setState(() => _obscurePassword = !_obscurePassword);
                  },
                ),
              ),
              validator: (value) =>
                  value!.isEmpty ? "Vui lòng nhập mật khẩu" : null,
            ),

            const SizedBox(height: 30),

            ElevatedButton.icon(
              onPressed: isLoading ? null : login,
              icon: isLoading
                  ? SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : Icon(Icons.login_outlined, color: Colors.white),
              label: Text(
                isLoading ? "Đang xử lý..." : "Đăng nhập",
                style: TextStyle(color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
