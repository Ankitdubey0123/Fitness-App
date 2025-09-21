// lib/viewmodels/splash_viewmodel.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:async';

import 'package:flutter_riverpod/legacy.dart';

// Simple boolean state: true while checking, false when done
final splashProvider = StateNotifierProvider<SplashNotifier, bool>(
      (ref) => SplashNotifier(ref),
);

class SplashNotifier extends StateNotifier<bool> {
  final Ref ref;
  SplashNotifier(this.ref) : super(true) {
    _init();
  }

  Future<void> _init() async {
    // small artificial delay to show animation; in real app listen to auth provider
    await Future.delayed(const Duration(milliseconds: 900));

    // TODO: you can check auth via ref.read(authViewModelProvider).value etc.
    // Example:
    // final user = ref.read(authViewModelProvider).value;
    // if (user != null) navigate to home, else to auth.

    state = false;
  }
}
