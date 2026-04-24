import 'package:cubit/cubit/news_states.dart';
import 'package:cubit/data/services/news_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NewsCubit extends Cubit<NewsStates> {
  final NewsService newsService;
  NewsCubit(this.newsService) : super(NewsInitialState());

  String currentCategory = 'Sports';

  Future<void> fetchNews({String? category}) async {
    if (category != null) {
      currentCategory = category;
    }
    emit(NewsLoadingState());

    try {
      final article = await newsService.fetchNews(category: currentCategory);

      emit(NewsSuccessState(articles: article));
    } catch (e) {
      emit(NewsErrorState(errorMessage: e.toString()));
    }
  }
}
