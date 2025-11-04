import 'package:bloc/bloc.dart';
import 'package:news_app/API/api_manager.dart';

import '../../../model/sourceResponse.dart';

part 'catagory_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit() : super(CategoryInitialState());

  Future<void> getSource(String categoryId) async {
    try {
      emit(CategoryLoadingState());
      var response = await ApiManager.getSource(categoryId);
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
