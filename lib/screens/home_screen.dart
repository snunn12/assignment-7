import 'package:flutter/material.dart';

import '../models/hobby.dart';
import '../widgets/hobby_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Hobby> _hobbies = [
    Hobby(name: 'Reading', icon: Icons.menu_book, color: Colors.red),
    Hobby(name: 'Guitar', icon: Icons.music_note, color: Colors.purple),
    Hobby(name: 'Carpentry', icon: Icons.handyman, color: Colors.orange),
    Hobby(name: 'Drawing', icon: Icons.palette, color: Colors.yellow),
    Hobby(name: 'Coding', icon: Icons.code, color: Colors.blue),
  ];

  void _logSession(int index) {
    setState(() => _hobbies[index].streak++);
  }

  void _resetAll() {
    setState(() {
      for (final hobby in _hobbies) {
        hobby.streak = 0;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All streaks reset')),
    );
  }

  void _reorder(int oldIndex, int newIndex) {
    setState(() {
      final hobby = _hobbies.removeAt(oldIndex);
      _hobbies.insert(newIndex, hobby);
    });
  }

  @override
  Widget build(BuildContext context) {
    final totalSessions =
        _hobbies.fold<int>(0, (sum, hobby) => sum + hobby.streak);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hobby Tracker'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Reset all streaks',
            onPressed: _resetAll,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              totalSessions == 0
                  ? 'No sessions logged yet — tap a hobby to start!'
                  : '🔥 $totalSessions session${totalSessions == 1 ? '' : 's'} logged today',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Tap a hobby to log a session. Long-press and drag to reorder by priority.',
              style: TextStyle(color: Colors.grey),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ReorderableListView.builder(
              padding: const EdgeInsets.only(bottom: 16),
              itemCount: _hobbies.length,
              onReorderItem: _reorder,
              proxyDecorator: (child, index, animation) {
                return AnimatedBuilder(
                  animation: animation,
                  builder: (context, child) {
                    final scale = 1.0 + (animation.value * 0.05);
                    return Transform.scale(
                      scale: scale,
                      child: Material(
                        elevation: 6,
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.transparent,
                        child: child,
                      ),
                    );
                  },
                  child: child,
                );
              },
              itemBuilder: (context, index) {
                final hobby = _hobbies[index];
                return HobbyCard(
                  key: ValueKey(hobby.name),
                  hobby: hobby,
                  onLog: () => _logSession(index),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
