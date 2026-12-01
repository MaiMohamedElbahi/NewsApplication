import 'package:flutter/material.dart';
import 'package:news/customwidges/article.dart';
import 'package:news/providers.dart';
import 'package:news/screens/articlespage.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  new({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final searchcont = TextEditingController();

  String searched = "";

  @override
  Widget build(BuildContext context) {
    final newsprov = context.read<NewsProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 6, 0, 47),
        centerTitle: true,
        title: Text(
          "Articles",
          style: TextStyle(
            fontSize: 32,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Container(
        color: const Color.fromARGB(255, 255, 253, 247),
        child: Column(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 350,
                      height: 40,
                      child: FilledButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ArticlesPage(title: "Sports"),
                            ),
                          );
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 6, 0, 47),
                          padding: EdgeInsets
                              .zero, // Removes uneven default vertical padding
                          alignment: Alignment.center,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(5),
                          ),
                        ),
                        child: Text(
                          "Sports",
                          style: TextStyle(
                            fontSize: 22,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    SizedBox(
                      width: 350,
                      height: 40,
                      child: FilledButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ArticlesPage(title: "Technology"),
                            ),
                          );
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 6, 0, 47),
                          padding: EdgeInsets
                              .zero, // Removes uneven default vertical padding
                          alignment: Alignment.center,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(5),
                          ),
                        ),
                        child: Text(
                          "Technology",
                          style: TextStyle(
                            fontSize: 22,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    SizedBox(
                      width: 350,
                      height: 40,
                      child: FilledButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ArticlesPage(title: "Science"),
                            ),
                          );
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 6, 0, 47),
                          padding: EdgeInsets
                              .zero, // Removes uneven default vertical padding
                          alignment: Alignment.center,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(5),
                          ),
                        ),
                        child: Text(
                          "Science",
                          style: TextStyle(
                            fontSize: 22,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    SizedBox(
                      width: 350,
                      height: 40,
                      child: FilledButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ArticlesPage(title: "Business"),
                            ),
                          );
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 6, 0, 47),
                          padding: EdgeInsets
                              .zero, // Removes uneven default vertical padding
                          alignment: Alignment.center,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(5),
                          ),
                        ),
                        child: Text(
                          "Business",
                          style: TextStyle(
                            fontSize: 22,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                  ],
                ),
                SizedBox(height: 15),
                SizedBox(
                  width: 600,
                  child: TextFormField(
                    controller: searchcont,
                    onChanged: (value) {
                      setState(() {
                        searched = value;
                        if (value.isEmpty) {
                          searched = "";
                        }
                        newsprov.searchnews = null;
                      });
                    },
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      prefixIcon: Icon(Icons.search, size: 25),
                      hint: Text("Search"),
                    ),
                  ),
                ),
              ],
            ),
            if (!searched.isEmpty)
              Expanded(
                child: Consumer<NewsProvider>(
                  builder: (context, value, child) {
                    final news = value.searchnews?.articles;
                    if (news == null) {
                      value.SearchNewsAbout(title: searched);
                      return Center(child: CircularProgressIndicator());
                    } else {
                      return ListView.separated(
                        itemBuilder: (context, index) {
                          return ArticlePreview(article: news[index]);
                        },
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 10),
                        itemCount: news.length,
                      );
                    }
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
