import 'package:bloc/bloc.dart';
import 'package:news_app/API/api_manager.dart';
import 'package:news_app/repository/source/dataSource/source_remote_data_source%20_impl.dart';
import 'package:news_app/repository/source/dataSource/source_remote_data_source.dart';
import 'package:news_app/repository/source/repository/source_repository.dart';
import 'package:news_app/repository/source/repository/source_repository_impl.dart';

import 'catagory_state.dart';


class CategoryCubit extends Cubit<CategoryState> {
  late SourceRepository sourceRepository;
  late SourceRemoteDataSource sourceRemoteDataSource;
  late  ApiManager apiManager;
    CategoryCubit( ) : super(CategoryInitialState()){
      apiManager= ApiManager() ;
      sourceRemoteDataSource=SourceRemoteDataSourceImpl(apiManager: apiManager);
      sourceRepository =SourceRepositoryImpl(sourceRemoteDataSource: sourceRemoteDataSource);
    }

  Future<void> getSource(String categoryId) async {
    try {
      emit(CategoryLoadingState());
      var response = await sourceRepository.getSource(categoryId);
      if(response.status=='error'){
        emit(CategoryErrorState(errorMsg: response.message));
      }else{
        emit(CategorySuccessState(sourcesList: response.sources));
      }
    } catch (e) {
      emit(CategoryErrorState(errorMsg: e.toString()));
    }
  }
}
