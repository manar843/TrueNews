

import '../../../model/sourceResponse.dart';

abstract class CategoryState {}

final class CategoryInitialState extends CategoryState {}
final class CategoryLoadingState extends CategoryState {}
final class CategoryErrorState extends CategoryState {
  String? errorMsg;
  CategoryErrorState({required this.errorMsg});
}
final class CategorySuccessState extends CategoryState {
  List<Sources>? sourcesList;
  CategorySuccessState({required this.sourcesList});
}
