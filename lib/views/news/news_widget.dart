import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/views/news/cubit/news_cubit.dart';
import 'package:news_app/views/news/news_item.dart';
import 'package:news_app/views/news/view_model/news_widget_view_model.dart';
import 'package:provider/provider.dart';
import '../../model/sourceResponse.dart';
import 'cubit/news_state.dart';

class NewsWidget extends StatefulWidget {
  static const String routeName = 'news';
  final Sources sources;

  const NewsWidget({required this.sources, Key? key}) : super(key: key);

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  final NewsCubit viewModel = NewsCubit();

  @override
  void initState() {
    super.initState();
    viewModel.getNews(widget.sources.id!);
  }

  @override
  Widget build(BuildContext context) {
    return
      BlocProvider(
        create: (context) => viewModel,
        child: BlocBuilder<NewsCubit, NewsState>(
          // bloc:viewModel ,
          builder: (context, NewsState) {
            if (NewsState is NewsLoadingState) {
              return Center(child: CircularProgressIndicator(color: Colors.red));
            } else if (NewsState is NewsErrorState) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(NewsState.errorMsg!),
                  ElevatedButton(
                    onPressed: () {
                     viewModel.getNews(widget.sources.id!);

                    },
                    child: Text('Try again'),
                  ),
                ],
              );
            } else if (NewsState is NewsSuccessState) {
              final newsList = NewsState.newsList;
                      return SizedBox(
                          height: 696,
                          child: ListView.builder(
                          itemCount: newsList?.length ,
                          itemBuilder: (context, index) {

                        return NewsItem(articles: newsList![index]);
                      },
                          )
                    );
             }
            return Container();
          },
        ),
      );
    //   ChangeNotifierProvider.value(
    //   value: viewModel,
    //   child: Consumer<NewsWidgetViewModel>(
    //     builder: (context, viewModel, child) {
    //       if (viewModel.errorMsg != null) {
    //         return Column(
    //           mainAxisAlignment: MainAxisAlignment.center,
    //           children: [
    //             Text(viewModel.errorMsg!),
    //             ElevatedButton(
    //               onPressed: () {
    //                 viewModel.getNews(widget.sources.id!);
    //               },
    //               child: Text('Try again'),
    //             ),
    //           ],
    //         );
    //       }
    //
    //       if (viewModel.newsList == null) {
    //         return const Center(
    //           child: CircularProgressIndicator(color: Colors.red),
    //         );
    //       } else {
    //         final newsList = viewModel.newsList!;
    //         return SizedBox(
    //             height: 696,
    //             child: ListView.builder(
    //             itemCount: newsList.length,
    //             itemBuilder: (context, index) {
    //
    //           return NewsItem(articles: newsList[index]);
    //         },
    //             )
    //       );
    //       }
    //     },
    //   ),
    // );
  }
}
