import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

/// Enum to manage the selected tab
enum HomeTab { assessments, appointments }

/// Provider for HomeViewModel
final homeViewModelProvider =
StateNotifierProvider<HomeViewModel, HomeTab>((ref) => HomeViewModel());

class HomeViewModel extends StateNotifier<HomeTab> {
  HomeViewModel() : super(HomeTab.assessments);

  /// Switch tabs
  void selectTab(HomeTab tab) {
    state = tab;
  }
}
