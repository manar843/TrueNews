import '../../../model/sourceResponse.dart';
// online
abstract class SourceRemoteDataSource  {
  Future<SourceResponse> getSource(String categoryId);

}
