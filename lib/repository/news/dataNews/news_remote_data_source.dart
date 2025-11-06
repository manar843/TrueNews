import '../../../model/newsResponse.dart';

abstract class NewsRemoteDataSource {
  Future<NewsResponse > getNews(String sourceId);
}