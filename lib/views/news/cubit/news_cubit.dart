import 'package:bloc/bloc.dart';
import 'package:news_app/API/api_manager.dart';
import 'package:news_app/repository/news/dataNews/news_remote_data_source.dart';
import 'package:news_app/repository/news/dataNews/news_remote_data_source_impl.dart';
import 'package:news_app/repository/news/repository/news_repository.dart';
import 'package:news_app/repository/news/repository/news_repository_impl.dart';
 import 'news_state.dart';
class NewsCubit extends Cubit<NewsState> {
  late NewsRepository newsRepository;
  late NewsRemoteDataSource newsRemoteDataSource;
  late ApiManager apiManager;
  NewsCubit() : super(NewsInitialState()) {
    apiManager = ApiManager();
    newsRemoteDataSource = NewsRemoteDataSourceImpl(apiManager: apiManager);
    newsRepository = NewsRepositoryImpl(newsRemoteDataSource: newsRemoteDataSource);}
  Future<void > getNews(String sourceId) async {
     try{
       emit(NewsLoadingState());
       var response =await newsRepository.getNews(sourceId);
       if(response.status=='error'){
         emit(NewsErrorState(errorMsg: response.message));
       }
       else {
          emit(NewsSuccessState(newsList: response.articles));
       }

     }
         catch(e){
       emit(NewsErrorState(errorMsg: e.toString()));
         }
  }
}
