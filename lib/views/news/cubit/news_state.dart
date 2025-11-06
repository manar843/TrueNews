
import '../../../model/newsResponse.dart';

abstract class NewsState {}

final class NewsInitialState extends NewsState {}
final class NewsLoadingState extends NewsState {}
final class NewsErrorState extends NewsState {
  String? errorMsg;
  NewsErrorState({required this.errorMsg});
}
final class NewsSuccessState extends NewsState {
  List<Articles>? newsList;
  NewsSuccessState({required this.newsList});
}
