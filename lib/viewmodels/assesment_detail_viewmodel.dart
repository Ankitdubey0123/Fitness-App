import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../models/assesment_detail_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

/// Provider for AssessmentDetailViewModel
final assessmentDetailProvider = StateNotifierProvider.family<
    AssessmentDetailViewModel, AssessmentDetail?, String>((ref, id) {
  return AssessmentDetailViewModel(id);
});

class AssessmentDetailViewModel extends StateNotifier<AssessmentDetail?> {
  final String assessmentId;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  AssessmentDetailViewModel(this.assessmentId) : super(null) {
    _loadAssessment();
  }

  /// Load assessment detail from Firestore
  void _loadAssessment() {
    _firestore
        .collection('assessments')
        .doc(assessmentId)
        .snapshots()
        .listen((doc) {
      state = AssessmentDetail.fromFirestore(doc);
    });
  }
}

/// Favorite management for detail
final detailFavoriteProvider =
StateNotifierProvider<DetailFavoriteViewModel, Set<String>>(
        (ref) => DetailFavoriteViewModel());

class DetailFavoriteViewModel extends StateNotifier<Set<String>> {
  DetailFavoriteViewModel() : super({});

  void toggle(String assessmentId) {
    final newState = Set<String>.from(state);
    if (newState.contains(assessmentId)) {
      newState.remove(assessmentId);
    } else {
      newState.add(assessmentId);
    }
    state = newState;
  }
}
