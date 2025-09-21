// lib/views/assessments/assessment_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/assesment_model.dart';
import '../viewmodels/assesment_detail_viewmodel.dart';
import '../viewmodels/assesment_viewmodel.dart';

class AssessmentDetailScreen extends ConsumerStatefulWidget {
  final String assessmentId;
  final String heroTag;

  const AssessmentDetailScreen({
    super.key,
    required this.assessmentId,
    required this.heroTag,
  });

  @override
  ConsumerState<AssessmentDetailScreen> createState() =>
      _AssessmentDetailScreenState();
}

class _AssessmentDetailScreenState
    extends ConsumerState<AssessmentDetailScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final detail = ref.watch(assessmentDetailProvider(widget.assessmentId));
    final favorites = ref.watch(detailFavoriteProvider);

    if (detail == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final isFavorite = favorites.contains(detail.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(detail.title),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: Colors.redAccent,
            ),
            onPressed: () {
              ref.read(detailFavoriteProvider.notifier).toggle(detail.id);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Hero(
            tag: widget.heroTag,
            child: Image.network(
              detail.imageUrl,
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              detail.shortDescription,
              style: const TextStyle(fontSize: 16),
            ),
          ),
          const SizedBox(height: 12),
          TabBar(
            controller: _tabController,
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.grey,
            tabs: const [
              Tab(text: 'Challenges'),
              Tab(text: 'Workouts'),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildAnimatedList(detail.challenges, 'Challenge'),
                _buildAnimatedList(detail.workouts, 'Workout'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedList(List<String> items, String type) {
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (_, index) {
        final item = items[index];
        return TweenAnimationBuilder<double>(
          duration: Duration(milliseconds: 300 + index * 100),
          tween: Tween(begin: 0, end: 1),
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(0, 30 * (1 - value)),
                child: child,
              ),
            );
          },
          child: Card(
            elevation: 3,
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: CircleAvatar(child: Text('${index + 1}')),
              title: Text('$type: $item'),
              subtitle: const Text('Tap for more info'),
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  builder: (_) => Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      '$type: $item\n\nDetailed info and tips go here.',
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
