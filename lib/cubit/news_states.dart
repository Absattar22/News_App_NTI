// -------- Cubit: States --------
// These are the possible states for the News feature.
// The UI will rebuild based on which state is emitted.

import 'package:cubit/data/models/article_model.dart';

// Base class — all news states extend this
class NewsStates {}

// Initial state — before any data is loaded
class NewsInitialState extends NewsStates {}

// Loading state — while fetching data from the API
class NewsLoadingState extends NewsStates {}

// Success state — data loaded successfully
class NewsSuccessState extends NewsStates {
  final List<Article> articles;

  NewsSuccessState({required this.articles});
}

// Error state — something went wrong
class NewsErrorState extends NewsStates {
  final String errorMessage;

  NewsErrorState({required this.errorMessage});
}
