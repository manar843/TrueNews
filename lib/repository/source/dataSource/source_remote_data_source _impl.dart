 import 'package:news_app/API/api_manager.dart';
import 'package:news_app/model/sourceResponse.dart';
import 'package:news_app/repository/source/dataSource/source_remote_data_source.dart';

class SourceRemoteDataSourceImpl implements SourceRemoteDataSource {
  ApiManager apiManager;
  SourceRemoteDataSourceImpl({required this.apiManager});
  @override
  Future<SourceResponse > getSource(String categoryId) async{
    // TODO: implement getSource
     var response =await apiManager.getSource(categoryId);
     return response;
  }
}