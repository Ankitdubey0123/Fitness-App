
import 'package:flutter_riverpod/legacy.dart';
import '../repositories/assesment_repo.dart';
import '../repositories/assesment_state.dart';

final assessmentViewModelProvider =
StateNotifierProvider<AssessmentViewModel, AssessmentState>((ref) {
  return AssessmentViewModel(repository: AssessmentRepository());
});

class AssessmentViewModel extends StateNotifier<AssessmentState> {
  final AssessmentRepository repository;
  final int _pageSize = 10;
  int _currentPage = 0;

  AssessmentViewModel({required this.repository}) : super(AssessmentState());

  // Initial load
  Future<void> loadInitial() async {
    state = state.copyWith(isLoading: true, error: null, items: []);
    _currentPage = 0;

    try {
      final items = await repository.fetchAssessments(
        page: _currentPage,
        pageSize: _pageSize,
      );
      state = state.copyWith(
        items: items,
        isLoading: false,
        hasMore: items.length == _pageSize,
      );
      _currentPage++;
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  // Load more (pagination)
  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;

    state = state.copyWith(isLoadingMore: true);

    try {
      final moreItems = await repository.fetchAssessments(
        page: _currentPage,
        pageSize: _pageSize,
      );

      state = state.copyWith(
        items: [...state.items, ...moreItems],
        isLoadingMore: false,
        hasMore: moreItems.length == _pageSize,
      );

      _currentPage++;
    } catch (e) {
      state = state.copyWith(isLoadingMore: false, error: e.toString());
    }
  }

  // Pull-to-refresh
  Future<void> refresh() async {
    await loadInitial();
  }

  // Toggle favorite (local-only)
  void toggleFavorite(String id) {
    final newFavs = Set<String>.from(state.favorites);
    if (newFavs.contains(id)) {
      newFavs.remove(id);
    } else {
      newFavs.add(id);
    }
    state = state.copyWith(favorites: newFavs);
  }
}
