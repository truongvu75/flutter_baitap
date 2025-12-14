import 'package:flutter/material.dart';

class FormDangKy extends StatefulWidget {
  const FormDangKy({super.key});

  @override
  State<FormDangKy> createState() => _FormDangKyState();
}

class _FormDangKyState extends State<FormDangKy> {
  final _keyForm = GlobalKey<FormState>();
  final _hoTenController = TextEditingController();
  final _emailController = TextEditingController();
  final _matKhauController = TextEditingController();
  final _matKhauXacNhanController = TextEditingController();
  bool _passState = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Form Đăng ký tài khoản',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: myBody(),
    );
  }

  Widget myBody() {
    return Form(
      key: _keyForm,
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            //Họ tên
            TextFormField(
              controller: _hoTenController,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              decoration: InputDecoration(
                labelText: 'Họ tên',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Vui lòng nhập họ tên";
                }
                return null;
              },
            ),
            SizedBox(height: 20),
            //Email
            TextFormField(
              controller: _emailController,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              decoration: InputDecoration(
                labelText: "Email",
                prefixIcon: Icon(Icons.email_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Vui lòng nhập email";
                }
                if (!value.contains('@')) {
                  return "Email không hợp lệ";
                }
                return null;
              },
            ),
            SizedBox(height: 20),
            //Mật khẩu
            TextFormField(
              controller: _matKhauController,
              obscureText: _passState, //Ẩn mật khẩu
              autovalidateMode: AutovalidateMode.onUserInteraction,
              decoration: InputDecoration(
                labelText: "Mật khẩu",
                prefixIcon: Icon(Icons.lock_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _passState = !_passState;
                    });
                  },
                  icon: Icon(
                    _passState
                        ? Icons.visibility_off_rounded
                        : Icons.visibility_rounded,
                  ),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Vui lòng nhập mật khẩu";
                }
                if (value.length < 6) {
                  return "Mật khẩu không được dưới 6 kí tự";
                }
                return null;
              },
            ),
            SizedBox(height: 20),
            //Xác nhận mật khẩu
            TextFormField(
              controller: _matKhauXacNhanController,
              obscureText: _passState,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              decoration: InputDecoration(
                labelText: "Xác nhận mật khẩu",
                prefixIcon: Icon(Icons.lock_outline_rounded),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _passState = !_passState;
                    });
                  },
                  icon: Icon(
                    _passState
                        ? Icons.visibility_off_rounded
                        : Icons.visibility_rounded,
                  ),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Vui lòng xác nhận mật khẩu";
                }
                if (value.length < 6) {
                  return "Mật khẩu không được dưới 6 kí tự";
                }
                if (_matKhauController.text != _matKhauXacNhanController.text) {
                  return "Mật khẩu và xác nhận mật khẩu không trùng nhau! Hãy nhập lại";
                }
                return null;
              },
            ),
            SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                if (_keyForm.currentState!.validate()) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Đăng ký tài khoản thành công')),
                  );
                }
              },
              label: Text('Đăng ký', style: TextStyle(color: Colors.white)),
              icon: Icon(Icons.person_add, color: Colors.white),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 66, 18, 150),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10.0),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
