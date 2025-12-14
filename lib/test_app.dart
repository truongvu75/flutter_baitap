import 'package:flutter/material.dart';

// ignore: camel_case_types
class Test_App extends StatelessWidget {
  const Test_App({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: myBody());
  }

  Widget myBody() {
    return Column(children: [block1(), block2(), block3(), block4()]);
  }

  Widget block3() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            children: [
              Icon(Icons.call, color: Colors.blue),
              Text(
                "Call",
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Column(
            children: [
              Icon(Icons.near_me, color: Colors.blue),
              Text(
                "Router",
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Column(
            children: [
              Icon(Icons.share, color: Colors.blue),
              Text(
                "Share",
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget block2() {
    var title = "Quần đảo Hawaii";
    var subTitle = "tiểu bang Hoa Kỳ";
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              Text(subTitle, style: TextStyle(color: Colors.grey)),
            ],
          ),
          Row(
            children: [
              Icon(Icons.star, color: Colors.red),
              Text("4.1"),
            ],
          ),
        ],
      ),
    );
  }

  Widget block4() {
    var data =
        "Hawaii (tiếng Hawaii: Hawaiʻi) là tiểu bang Hoa Kỳ nằm hoàn toàn trên quần đảo Hawaiʻi (ngày xưa được gọi quần đảo Sandwich bởi những người Châu Âu), nằm trong Thái Bình Dương cách lục địa khoảng 3.700 kilômét (2.300 dặm). Khi bang được gia nhập Liên bang ngày 21 tháng 8 năm 1959, Hawaiʻi được trở thành tiểu bang thứ 50 của Hoa Kỳ. Tên của tiểu bang trong tiếng Hawaiʻi có dấu ʻokina (ʻ), cho nên tiếng Anh chuẩn của Hawaiʻi (thổ ngữ Hawaiʻi) cũng phải được viết với dấu này. Đây là tiểu bang có tỷ lệ cư dân gốc Á cao nhất tại Hoa Kỳ.";
    return Padding(padding: const EdgeInsets.all(20.0), child: Text(data));
  }

  Widget block1() {
    //Image
    var srcImg =
        "https://genk.mediacdn.vn/zoom/700_430/139269124445442048/2020/12/3/photo1607006973130-16070069734271773219698.jpg";
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Image.network(srcImg, width: double.infinity, height: 300),
    );
  }
}
