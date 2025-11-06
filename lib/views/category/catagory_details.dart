import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/model/category_model.dart';
 import 'package:news_app/views/category/widget/source_tab_widget.dart';
import 'cubit/catagory_cubit.dart';
import 'cubit/catagory_state.dart';

class CategoryDetails extends StatefulWidget {
  final CategoryModel categoryModel;

  CategoryDetails({required this.categoryModel});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  final CategoryCubit viewModel = CategoryCubit();

  @override
  void initState() {
    super.initState();
    viewModel.getSource(widget.categoryModel.id);
  }

  @override
  Widget build(BuildContext context) {
    return
      BlocProvider(
      create: (context) => viewModel,
      child: BlocBuilder<CategoryCubit, CategoryState>(
       // bloc:viewModel ,
        builder: (context, CategoryState) {
          if (CategoryState is CategoryLoadingState) {
            return Center(child: CircularProgressIndicator(color: Colors.red));
          } else if (CategoryState is CategoryErrorState) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(CategoryState.errorMsg!),
                ElevatedButton(
                  onPressed: () {
                    viewModel.getSource(widget.categoryModel.id);
                  },
                  child: Text('Try again'),
                ),
              ],
            );
          } else if (CategoryState is CategorySuccessState) {
            return SourceTabWidget(SourceList: CategoryState.sourcesList!);
          }
          return Container();
        },
      ),
    );
  }
}
//   ChangeNotifierProvider.value(
//   value: viewModel,
//   child: Consumer<CategoryDetailsViewModel>(
//     builder: (context, viewModel, child) {
//       if (viewModel.errorMsg != null) {
//         return Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(viewModel.errorMsg!),
//             ElevatedButton(
//               onPressed: () {
//                 viewModel.getSource(widget.categoryModel.id);
//               },
//               child: Text('Try again'),
//             ),
//           ],
//         );
//       }
//
//       if (viewModel.sourcesList == null) {
//         return Center(
//           child: CircularProgressIndicator(color: Colors.red),
//         );
//       } else {
//         return SourceTabWidget(SourceList: viewModel.sourcesList!);
//       }
//     },
//   ),
// );

