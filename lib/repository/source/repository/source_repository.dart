
import '../../../model/sourceResponse.dart';

// 1- you remember method ib api manager  which get source will do it in repo
abstract class SourceRepository{
  Future<SourceResponse> getSource(String categoryId);
}