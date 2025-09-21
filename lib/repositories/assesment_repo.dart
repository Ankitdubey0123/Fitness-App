import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/assesment_model.dart';

class AssessmentRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  DocumentSnapshot? _lastDoc;

  Future<List<Assessment>> fetchAssessments({
    required int page,
    required int pageSize,
  }) async {
    Query query = _firestore
        .collection('assessments')
        .orderBy('title')
        .limit(pageSize);

    if (page > 0 && _lastDoc != null) {
      query = query.startAfterDocument(_lastDoc!);
    }

    final snapshot = await query.get();

    if (snapshot.docs.isNotEmpty) {
      _lastDoc = snapshot.docs.last;
    }

    return snapshot.docs.map((doc) => Assessment.fromFirestore(doc)).toList();
  }

  void resetPagination() {
    _lastDoc = null;
  }
}
