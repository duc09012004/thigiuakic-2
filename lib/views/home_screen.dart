import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';
import '../widgets/news_item_widget.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<NewsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Tin Tức Mới"),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(60),
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: TextField(
              onChanged: (val) => provider.searchNews(val),
              decoration: InputDecoration(
                hintText: "Tìm kiếm bài viết...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                filled: true, fillColor: Colors.white,
              ),
            ),
          ),
        ),
      ),
      body: provider.isLoading
          ? Center(child: CircularProgressIndicator())
          : provider.errorMessage != null
          ? Center(child: Text(provider.errorMessage!))
          : RefreshIndicator(
        onRefresh: () => provider.fetchNews(),
        child: ListView.builder(
          itemCount: provider.items.length,
          itemBuilder: (ctx, i) => NewsItemWidget(news: provider.items[i]),
        ),
      ),
    );
  }
}