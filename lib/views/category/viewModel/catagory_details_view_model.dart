// import 'package:flutter/cupertino.dart';
// import 'package:news_app/API/api_manager.dart';
//
// import '../../../model/sourceResponse.dart';
//
// class CategoryDetailsViewModel extends ChangeNotifier{
// ///hold data handel logic
//
//   List<Sources>? sourcesList;
//
//   String? errorMsg;
//    //get news sources
// Future<void> getSource(String categoryId) async {
//   sourcesList=null;
//   errorMsg=null;
//   notifyListeners();
//  try{
//   var response =await apiManager.getSource(categoryId);
//   if(response.status=='error'){
//     errorMsg=response.message!;
//   }else{
//     sourcesList=response.sources!;
//   }}catch(e){
//    errorMsg=e.toString();
//  }
// notifyListeners();
// }
//
// }