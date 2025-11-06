import 'package:news_app/API/api_manager.dart';
import 'package:news_app/model/newsResponse.dart';

import 'news_remote_data_source.dart';

class NewsRemoteDataSourceImpl implements NewsRemoteDataSource{
  ApiManager apiManager;
  NewsRemoteDataSourceImpl({required this.apiManager});
  @override
  Future<NewsResponse> getNews(String sourceId) async{
     var response = await apiManager.getNews(sourceId);
         return response;
  }

}