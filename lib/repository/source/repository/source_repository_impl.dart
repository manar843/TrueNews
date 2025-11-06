import 'package:news_app/model/sourceResponse.dart';
import 'package:news_app/repository/source/repository/source_repository.dart';

import '../dataSource/source_remote_data_source.dart';

class SourceRepositoryImpl implements SourceRepository {
  SourceRemoteDataSource sourceRemoteDataSource;

  SourceRepositoryImpl({required this.sourceRemoteDataSource});

  @override
  Future<SourceResponse> getSource(String categoryId) {

    return sourceRemoteDataSource.getSource(categoryId);
  }
}
