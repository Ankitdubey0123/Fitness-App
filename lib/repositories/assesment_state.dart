import '../../models/assesment_model.dart';

class AssessmentState {
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasMore;
  final List<Assessment> items;
  final Set<String> favorites;
  final String? error;

  AssessmentState({
    this.isLoading = false,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.items = const [],
    this.favorites = const {},
    this.error,
  });

  AssessmentState copyWith({
    bool? isLoading,
    bool? isLoadingMore,
    bool? hasMore,
    List<Assessment>? items,
    Set<String>? favorites,
    String? error,
  }) {
    return AssessmentState(
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      items: items ?? this.items,
      favorites: favorites ?? this.favorites,
      error: error,
    );
  }
}
