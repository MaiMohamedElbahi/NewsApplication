import 'package:flutter/material.dart';
import 'package:news/models.dart';
import 'package:news/services.dart';

class NewsProvider extends ChangeNotifier {
  NewsModel? getnews;
  NewsModel? searchnews;
  Future<void> GetNewsAbout({required String title}) async {
    getnews = await NewsService.GetNewsAboutService(title: title);
    notifyListeners();
  }

  Future<void> SearchNewsAbout({required String title}) async {
    searchnews = await NewsService.SearchNewsAboutService(title: title);
    notifyListeners();
  }
}
