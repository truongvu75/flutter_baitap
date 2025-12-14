import 'package:flutter/material.dart';

class DiaDiemDuLich2 extends StatelessWidget {
  const DiaDiemDuLich2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 30.0),
          child: myBody(),
        ),
      ),
    );
  }

  Widget myBody() {
    return ListView(
      scrollDirection: Axis.vertical,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Padding(padding: const EdgeInsets.only(top: 40), child: block2()),
            block1(),
          ],
        ),
        Row(children: [Text('757 chỗ nghỉ')]),
        block(
          4,
          'diadiemdulich/img1.jpg',
          'aNhil Boutique',
          '9.5',
          'Xuất sắc',
          '94 đánh giá',
          'Huế',
          'Cách bạn 0,4km',
          '1 phòng khách sạc - 1 giường',
          'US\$100',
          'Đã bao gồm thuế và phí',
        ),
        block(
          4,
          'diadiemdulich/img2.jpg',
          'An Nam Huế',
          '9.2',
          'Tuyệt hảo',
          '23 đánh giá',
          'Cư Chinh',
          'Cách bạn 0,8km',
          '1 phòng khách sạc - 1 giường',
          'US\$20',
          'Đã bao gồm thuế và phí',
        ),
        block(
          3,
          'diadiemdulich/img3.jpg',
          'Huế Jade Hill Villa',
          '8.0',
          'Rất tốt',
          '1 đánh giá',
          'Cư Chinh',
          'Cách bạn 1,3km',
          '1 biệt thự nguyên căn - 1.000m²',
          'US\$285',
          'Đã bao gồm thuế và phí',
        ),
      ],
    );
  }

  Widget getSao(int soSao) {
    List<Widget> stars = [];
    for (int i = 0; i < soSao; i++) {
      stars.add(const Icon(Icons.star, color: Colors.amber));
    }

    return Row(children: stars);
  }

  Widget block(
    int soSao,
    String linkAnh,
    String ten,
    String diem,
    String danhGia,
    String luotDanhGia,
    String diaChi,
    String soKM,
    String moTa,
    String gia,
    String moTaPhu,
  ) {
    return Container(
      margin: EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 220, 226, 220),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            left(linkAnh),
            Expanded(
              child: right(
                soSao,
                linkAnh,
                ten,
                diem,
                danhGia,
                luotDanhGia,
                diaChi,
                soKM,
                moTa,
                gia,
                moTaPhu,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget right(
    int soSao,
    String linkAnh,
    String ten,
    String diem,
    String danhGia,
    String luotDanhGia,
    String diaChi,
    String soKM,
    String moTa,
    String gia,
    String moTaPhu,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(left: 15.0, right: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(ten, style: TextStyle(fontWeight: FontWeight.bold)),
              IconButton(onPressed: () {}, icon: Icon(Icons.favorite_border)),
            ],
          ),
          getSao(soSao),
          Row(
            children: [
              Container(
                margin: EdgeInsets.only(right: 5),
                padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: const Color.fromARGB(255, 8, 65, 112),
                ),
                child: Text(
                  diem,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
              Text(danhGia + " · " + luotDanhGia),
            ],
          ),
          Row(
            children: [Icon(Icons.location_pin), Text(diaChi + " · " + soKM)],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(moTa, style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(gia, style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [Text(moTaPhu)],
          ),
        ],
      ),
    );
  }

  Widget left(String img) {
    return Container(
      width: 120,
      height: 150,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
      child: Image.asset(img, fit: BoxFit.cover),
    );
  }

  Widget block2() {
    return Row(
      children: [
        Expanded(
          child: Container(
            width: double.infinity,
            height: 50,
            decoration: BoxDecoration(color: Colors.white),
            child: Padding(
              padding: const EdgeInsets.only(left: 15.0, right: 15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  buildRow(
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.swap_vert_outlined),
                    ),
                    'Sắp xếp',
                  ),
                  buildRow(
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.tune_outlined),
                    ),
                    'Lọc',
                  ),
                  buildRow(
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.map_outlined),
                    ),
                    'Bản đồ',
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildRow(IconButton texticon, String data) {
    return Row(
      children: [
        texticon,
        Text(data, style: TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget block1() {
    var data = 'Xung quang vị trí hiện tại';
    var date = '23 thg 10 - 25 thg 10';
    return Row(
      children: [
        Expanded(
          child: Container(
            margin: EdgeInsets.only(left: 20, right: 20),
            width: double.infinity,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.yellow, width: 2),
              boxShadow: [BoxShadow(color: Colors.yellow, blurRadius: 5)],
            ),

            child: Padding(
              padding: const EdgeInsets.only(left: 10.0, right: 15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.arrow_back_ios_sharp),
                  ),
                  Text(
                    data,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    date,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
