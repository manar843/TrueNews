import 'package:news_app/model/newsResponse.dart';
import 'package:news_app/repository/news/dataNews/news_remote_data_source.dart';

import 'news_repository.dart';

class NewsRepositoryImpl implements NewsRepository{
   NewsRemoteDataSource newsRemoteDataSource;
   NewsRepositoryImpl({required this.newsRemoteDataSource});
  @override
  Future<NewsResponse> getNews(String sourceId) async {
    return await newsRemoteDataSource.getNews(sourceId);
  }

}