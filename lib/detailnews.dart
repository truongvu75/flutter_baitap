import 'package:flutter/material.dart';
import 'package:flutter_nhom6/model/news.dart';

class DetailNews extends StatelessWidget {
  final Article article;
  const DetailNews({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('')),
      body: myBody(),
    );
  }

  Widget myBody() {
    return ListView(
      children: [
        Text(article.title),
        ClipRRect(
          child: Container(
            width: double.infinity,
            height: 200,
            child: Image.network(article.urlToImage, fit: BoxFit.contain),
          ),
        ),
        Text(article.description),
      ],
    );
  }
}
