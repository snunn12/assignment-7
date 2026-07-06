import 'package:flutter/material.dart';

import '../models/hobby.dart';


class HobbyCard extends StatefulWidget {
  const HobbyCard({
    super.key,
    required this.hobby,
    required this.onLog,
  });

  final Hobby hobby;
  final VoidCallback onLog;

  @override
  State<HobbyCard> createState() => _HobbyCardState();
}

class _HobbyCardState extends State<HobbyCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 300),
  );
  late final Animation<double> _scale = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.12), weight: 50),
    TweenSequenceItem(tween: Tween(begin: 1.12, end: 1.0), weight: 50),
  ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    _controller.forward(from: 0);
    widget.onLog();
  }

  @override
  Widget build(BuildContext context) {
    final hobby = widget.hobby;
    return GestureDetector(
      onTap: _handleTap,
      child: ScaleTransition(
        scale: _scale,
        child: Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: hobby.color.withValues(alpha: 0.15),
                  child: Icon(hobby.icon, color: hobby.color, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        hobby.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        hobby.streak == 0
                            ? 'No sessions yet — tap to log one'
                            : '🔥 ${hobby.streak} session${hobby.streak == 1 ? '' : 's'} logged',
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.drag_handle, color: Colors.grey),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
