import 'package:flutter/material.dart';
import '../models/news_model.dart';
import '../views/detail_screen.dart';

class NewsItemWidget extends StatelessWidget {
  final News news;
  const NewsItemWidget({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(news.imageUrl, width: 60, height: 60, fit: BoxFit.cover),
        ),
        title: Text(news.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(news.date, style: const TextStyle(fontSize: 12)),
        onTap: () {
          // DÙNG PUSH ĐỂ GIỮ LẠI NÚT BACK
          Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => DetailScreen(news: news))
          );
        },
      ),
    );
  }
}