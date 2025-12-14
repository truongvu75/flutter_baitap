import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_nhom6/api/api_news.dart';
import 'package:flutter_nhom6/detailnews.dart';
import 'package:flutter_nhom6/model/news.dart';

class My_NewsApp extends StatefulWidget {
  const My_NewsApp({super.key});

  @override
  State<My_NewsApp> createState() => _My_NewsAppState();
}

class _My_NewsAppState extends State<My_NewsApp> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    test_newsapi.getAllNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'News',
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.grey,
      ),
      body: FutureBuilder<News>(
        future: test_newsapi.getAllNews(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting)
            return Center(child: CircularProgressIndicator());

          if (snap.hasError) return Center(child: Text("Lỗi: ${snap.error}"));

          News news = snap.data!;

          return myListView(news.articles);
        },
      ),
    );
  }

  Widget myListView(List<Article> ls) {
    return ListView(children: ls.map((item) => myItem(item)).toList());
  }

  Widget myItem(Article a) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailNews(article: a)),
        );
      },
      child: Card(
        child: Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      a.publishedAt.toString(),
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    SizedBox(height: 10),
                    Text(
                      a.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        if (a.author.isNotEmpty)
                          Text(
                            'By ${a.author}',
                            style: TextStyle(color: Colors.blueGrey),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  width: 100,
                  height: 100,
                  child: Image.network(a.urlToImage, fit: BoxFit.cover),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
