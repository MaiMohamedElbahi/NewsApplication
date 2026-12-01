import 'package:dio/dio.dart';
import 'package:news/models.dart';

// class RegistrationService{
//   static Dio dio = Dio();
//   static Future<RegistrationModel> LoginService({required String Email,required String Password})async{
//     final  response = await dio.get("")
//   }
// }

class NewsService {
  static Dio dio = Dio();
  static Future<NewsModel> GetNewsAboutService({required String title}) async {
    final response = await dio.get(
      "https://newsapi.org/v2/top-headlines?country=us&category=$title&apiKey=9a9f224719584ce79b49e2db99537fba",
    );
    return NewsModel.fromJson(response.data);
  }

  static Future<NewsModel> SearchNewsAboutService({
    required String title,
  }) async {
    final response = await dio.get(
      "https://newsapi.org/v2/everything?q=$title&from=2026-11-01&sortBy=publishedAt&apiKey=9a9f224719584ce79b49e2db99537fba",
    );
    return NewsModel.fromJson(response.data);
  }
}
