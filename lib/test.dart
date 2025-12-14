import 'package:flutter/material.dart';

void main() {
  runApp(const Test());
}

class Test extends StatefulWidget {
  const Test({super.key});

  @override
  State<Test> createState() => _TestState();
}

class _TestState extends State<Test> {
  String value = "";
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Test TextFiled'),
          backgroundColor: Colors.blue,
        ),
        body: mybody(),
      ),
    );
  }

  Widget mybody() {
    TextEditingController _controller = TextEditingController();

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(color: Colors.grey),
      child: Column(
        children: [
          Text('Nhập dữ liệu: '),
          TextField(
            controller: _controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              //hintText: "30",
            ),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                value = _controller.text;
              });
            },
            child: Text('Lấy dữ liệu'),
          ),
          SizedBox(width: 20, height: 20),
          Container(
            padding: EdgeInsets.all(10),
            width: 120,
            decoration: BoxDecoration(
              color: Colors.green,
              border: Border.all(color: Colors.blue),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text('Kết quả: $value'),
          ),
        ],
      ),
    );
  }
}
