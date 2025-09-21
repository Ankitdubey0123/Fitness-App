import 'package:cloud_firestore/cloud_firestore.dart';

class AssessmentDetail {
  final String id;
  final String title;
  final String shortDescription;
  final String imageUrl;
  final List<String> challenges;
  final List<String> workouts;

  AssessmentDetail({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.imageUrl,
    required this.challenges,
    required this.workouts,
  });

  factory AssessmentDetail.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};

    List<String> parseList(List<dynamic>? list) {
      if (list == null) return [];
      return list.map((e) => e.toString()).toList();
    }

    return AssessmentDetail(
      id: doc.id,
      title: data['title'] ?? '',
      shortDescription: data['shortDescription'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      challenges: parseList(data['challenges'] as List<dynamic>?),
      workouts: parseList(data['workouts'] as List<dynamic>?),
    );
  }
}
