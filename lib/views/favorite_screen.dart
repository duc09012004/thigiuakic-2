import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';
import '../widgets/news_item_widget.dart';

class FavoriteScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final favorites = Provider.of<NewsProvider>(context).favoriteItems;

    return Scaffold(
      appBar: AppBar(title: Text("Tin Đã Lưu")),
      body: favorites.isEmpty
          ? Center(child: Text("Chưa có tin tức yêu thích nào."))
          : ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (ctx, i) => NewsItemWidget(news: favorites[i]),
      ),
    );
  }
}