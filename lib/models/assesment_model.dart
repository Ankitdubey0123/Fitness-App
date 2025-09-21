import 'package:cloud_firestore/cloud_firestore.dart';

class Assessment {
  final String id;
  final String title;
  final String description; // renamed from shortDescription
  final String image;       // renamed from imageUrl


  Assessment({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
  });

  // Factory constructor to create Assessment from Firestore
  factory Assessment.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Assessment(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['shortDescription'] ?? '',
      image: data['imageUrl'] ?? '',
    );
  }

  // Convert object back to Firestore map (optional, for saving)
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'shortDescription': description,
      'imageUrl': image,
    };
  }
}
