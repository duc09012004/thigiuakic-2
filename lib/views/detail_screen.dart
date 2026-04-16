import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/news_model.dart';
import '../providers/news_provider.dart';

class DetailScreen extends StatelessWidget {
  final News news;
  const DetailScreen({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nội dung tin tức")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hiển thị ảnh chất lượng cao
            Image.network(
              news.imageUrl,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
              // Hiển thị vòng xoay khi đang tải ảnh
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  height: 250,
                  color: Colors.grey[200],
                  child: const Center(child: CircularProgressIndicator()),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(news.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(news.date, style: const TextStyle(color: Colors.grey)),
                  const Divider(),
                  Text(news.body, style: const TextStyle(fontSize: 16, height: 1.5)),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Provider.of<NewsProvider>(context, listen: false).toggleFavorite(news.id);
          ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Đã cập nhật yêu thích"), duration: Duration(seconds: 1))
          );
        },
        child: Icon(news.isFavorite ? Icons.favorite : Icons.favorite_border, color: Colors.red),
      ),
    );
  }
}