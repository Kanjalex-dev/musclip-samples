import 'package:flutter/widgets.dart';
import 'package:video_player/video_player.dart';

/// A silent, looping exercise animation with no playback controls.
class ExerciseLoop extends StatefulWidget {
  const ExerciseLoop({
    super.key,
    required this.asset,
    required this.label,
    this.active = true,
  });

  /// Path of the MP4 file in your assets.
  final String asset;

  /// Name read by screen readers.
  final String label;

  /// Set to false for rows that are off screen.
  final bool active;

  @override
  State<ExerciseLoop> createState() => _ExerciseLoopState();
}

class _ExerciseLoopState extends State<ExerciseLoop> {
  late VideoPlayerController _controller;
  bool _reduced = false;

  @override
  void initState() {
    super.initState();
    _open();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduced = MediaQuery.disableAnimationsOf(context);
    _sync();
  }

  @override
  void didUpdateWidget(ExerciseLoop oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.asset != widget.asset) {
      _controller.dispose();
      _open();
    } else {
      _sync();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _open() async {
    final controller = VideoPlayerController.asset(
      widget.asset,
      videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
    );
    _controller = controller;
    await controller.initialize();
    if (!mounted || controller != _controller) return;
    await controller.setLooping(true);
    await controller.setVolume(0);
    if (!mounted || controller != _controller) return;
    setState(_sync);
  }

  void _sync() {
    if (!_controller.value.isInitialized) return;
    if (widget.active && !_reduced) {
      _controller.play();
    } else {
      _controller.pause();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: widget.label,
      image: true,
      child: AspectRatio(
        aspectRatio: 1,
        child: ColoredBox(
          color: const Color(0xFFFFFFFF),
          child: _controller.value.isInitialized
              ? VideoPlayer(_controller)
              : null,
        ),
      ),
    );
  }
}
