import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_fit/views/auth_wrapper.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';

import 'models/appointment_model.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

    final firestore = FirebaseFirestore.instance;

    // List of sample health assessments

  // List of sample health assessments with challenges & workouts
  final assessments = [
    {
      'title': 'Healthy Eating 101',
      'shortDescription': 'Learn the fundamentals of a balanced diet and essential nutrients for a healthier lifestyle.',
      'imageUrl': 'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg',
      'challenges': [
        'Eat 5 servings of fruits daily',
        'Avoid sugary drinks',
        'Include protein in every meal',
        'Reduce processed food intake',
        'Plan meals weekly'
      ],
      'workouts': [
        'Morning stretching',
        'Evening walk 30 min',
        'Light jogging',
        'Core exercises',
        'Breathing exercises'
      ],
    },
    {
      'title': 'Morning Yoga Routine',
      'shortDescription': 'A gentle yoga flow to start your day energized and improve flexibility and posture.',
      'imageUrl': 'https://images.pexels.com/photos/3823039/pexels-photo-3823039.jpeg',
      'challenges': [
        'Hold each pose for 30 sec',
        'Focus on breathing',
        'Practice daily consistency',
        'Avoid skipping warm-ups',
        'Maintain posture alignment'
      ],
      'workouts': [
        'Sun Salutation',
        'Cat-Cow stretch',
        'Tree pose',
        'Downward dog',
        'Warrior II pose'
      ],
    },
    {
      'title': 'Cardio for Beginners',
      'shortDescription': 'Simple cardio exercises to improve heart health and boost stamina.',
      'imageUrl': 'https://images.pexels.com/photos/841130/pexels-photo-841130.jpeg',
      'challenges': [
        'Walk 10,000 steps daily',
        'Avoid elevators',
        'Increase pace gradually',
        'Hydrate before workouts',
        'Track heart rate'
      ],
      'workouts': [
        'Jumping jacks',
        'High knees',
        'Jog in place',
        'Butt kicks',
        'Mountain climbers'
      ],
    },
    {
      'title': 'Strength Training Basics',
      'shortDescription': 'Learn key strength exercises for building muscle safely at home or gym.',
      'imageUrl': 'https://images.pexels.com/photos/1552249/pexels-photo-1552249.jpeg',
      'challenges': [
        'Increase weight gradually',
        'Keep proper form',
        'Train each muscle twice a week',
        'Rest adequately between sets',
        'Track progress weekly'
      ],
      'workouts': [
        'Push-ups',
        'Bodyweight squats',
        'Dumbbell curls',
        'Lunges',
        'Plank holds'
      ],
    },
    {
      'title': 'Mental Wellness Tips',
      'shortDescription': 'Practical ways to reduce stress, improve sleep, and maintain mental health.',
      'imageUrl': 'https://images.pexels.com/photos/4056530/pexels-photo-4056530.jpeg',
      'challenges': [
        'Meditate 10 min daily',
        'Journal your thoughts',
        'Avoid screen time before bed',
        'Practice gratitude',
        'Take short mindful breaks'
      ],
      'workouts': [
        'Deep breathing',
        'Guided meditation',
        'Stretching exercises',
        'Nature walk',
        'Mindful yoga'
      ],
    },
    {
      'title': 'Hydration & Lifestyle',
      'shortDescription': 'Understand the importance of hydration and how to maintain healthy daily habits.',
      'imageUrl': 'https://images.pexels.com/photos/694280/pexels-photo-694280.jpeg',
      'challenges': [
        'Drink 2L water daily',
        'Avoid caffeinated drinks before sleep',
        'Track daily water intake',
        'Eat water-rich fruits',
        'Set reminders to drink water'
      ],
      'workouts': [
        'Light morning jog',
        'Evening walk',
        'Stretching session',
        'Yoga breathing exercises',
        'Quick core routine'
      ],
    },
  ];

  for (var assessment in assessments) {
    await firestore.collection('assessments').add(assessment);
    print('Added: ${assessment['title']}');
  }

  print('All assessments added successfully!');
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Assignment',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const AuthWrapper(),
    );
  }
}
