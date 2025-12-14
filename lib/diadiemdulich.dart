import 'package:flutter/material.dart';

class DiaDiemDuLich extends StatelessWidget {
  const DiaDiemDuLich({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: myBody());
  }

  Widget myBody() {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: ListView(
        scrollDirection: Axis.vertical,
        children: [
          block1(),
          SizedBox(height: 10),
          block2(),
          SizedBox(height: 15),
          block3(),
          SizedBox(height: 40),
          block4(),
          block5(),
        ],
      ),
    );
  }

  Widget block5() {
    return Row(
      children: [
        Expanded(
          child: GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            children: [
              buildImg('japan.jpg'),
              buildImg('spain.jpg'),
              buildImg('hungary.jpg'),
              buildImg('italy.jpg'),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildImg(String path) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.asset(path, fit: BoxFit.cover),
    );
  }

  Widget block4() {
    return Row(
      children: [
        Text(
          "Saved Places",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
      ],
    );
  }

  Widget block3() {
    return Row(
      children: [
        Expanded(
          //Giới hạn textfield
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search',
              hintStyle: TextStyle(color: Colors.grey[400]),
              prefixIcon: Icon(Icons.search, color: Colors.blueAccent),
              enabledBorder: OutlineInputBorder(
                //Khi chưa focus
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.blue, width: 1.5),
              ),
              focusedBorder: OutlineInputBorder(
                //Đang focus
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide(color: Colors.blue, width: 2.5),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget block2() {
    var title = "Welcome,";
    var subTitle = "Truong Vu";
    return Row(
      children: [
        Column(
          children: [
            RichText(
              text: TextSpan(
                text: title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 30,
                  color: Colors.black,
                ),
              ),
            ),
            RichText(
              text: TextSpan(text: subTitle, style: TextStyle(fontSize: 28)),
            ),
          ],
        ),
      ],
    );
  }

  Widget block1() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        IconButton(onPressed: () {}, icon: Icon(Icons.notifications)),
        IconButton(onPressed: () {}, icon: Icon(Icons.settings)),
      ],
    );
  }
}
