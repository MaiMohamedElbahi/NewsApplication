import 'package:flutter/material.dart';
import 'package:news/customwidges/article.dart';
import 'package:news/providers.dart';
import 'package:provider/provider.dart';

class ArticlesPage extends StatelessWidget {
  final String title;
  const new({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final newsprovider = context.read<NewsProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 6, 0, 47),
        leading: IconButton(
          onPressed: () {
            newsprovider.getnews = null;
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        centerTitle: true,
        title: Text(
          "$title Articles",
          style: TextStyle(
            fontSize: 32,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Container(
        color: const Color.fromARGB(255, 255, 253, 247),
        child: Consumer<NewsProvider>(
          builder: (context, value, child) {
            final news = value.getnews?.articles;
            if (news == null) {
              value.GetNewsAbout(title: title);
              return Center(child: CircularProgressIndicator());
            } else {
              return ListView.separated(
                itemBuilder: (context, index) {
                  return ArticlePreview(article: news[index]);
                },
                separatorBuilder: (context, index) => SizedBox(height: 10),
                itemCount: news.length,
              );
            }
          },
        ),
      ),
    );
  }
}
