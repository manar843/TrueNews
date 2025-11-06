// import 'package:flutter/foundation.dart';
// import 'package:news_app/API/api_manager.dart';
//
// import '../../../model/newsResponse.dart';
//
// class NewsWidgetViewModel extends ChangeNotifier {
//   //hold data /handel logic
//   List<Articles>? newsList;
//   String? errorMsg;
//
//   Future<void> getNews(String sourceId) async {
//     try {
//       var response = await ApiManager.getNews(sourceId);
//       if (response.status == 'error') {
//         errorMsg = response.message;
//       } else {
//         newsList = response.articles!;
//       }
//     } catch (e) {
//       errorMsg = e.toString();
//     }
//     notifyListeners();
//   }
// }
