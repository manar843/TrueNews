import 'package:flutter/material.dart';
import 'package:news_app/model/category_model.dart';
import 'package:news_app/views/category/viewModel/catagory_details_view_model.dart';
import 'package:news_app/views/category/widget/source_tab_widget.dart';
import 'package:provider/provider.dart';

class CategoryDetails extends StatefulWidget {
  final CategoryModel categoryModel;
  CategoryDetails({required this.categoryModel});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  final CategoryDetailsViewModel viewModel = CategoryDetailsViewModel();

  @override
  void initState() {
    super.initState();
    viewModel.getSource(widget.categoryModel.id);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: Consumer<CategoryDetailsViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.errorMsg != null) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(viewModel.errorMsg!),
                ElevatedButton(
                  onPressed: () {
                    viewModel.getSource(widget.categoryModel.id);
                  },
                  child: Text('Try again'),
                ),
              ],
            );
          }

          if (viewModel.sourcesList == null) {
            return Center(
              child: CircularProgressIndicator(color: Colors.red),
            );
          } else {
            return SourceTabWidget(SourceList: viewModel.sourcesList!);
          }
        },
      ),
    );
  }
}
