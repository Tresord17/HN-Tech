import 'package:flutter/material.dart';
import 'package:hn_tech/widgets/style.dart';

class AnimatedText extends StatefulWidget {
  final String text;
  final Duration duration;

  const AnimatedText(
      {super.key,
      required this.text,
      this.duration = const Duration(seconds: 2)});

  @override
  _AnimatedTextState createState() => _AnimatedTextState();
}

class _AnimatedTextState extends State<AnimatedText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final words = widget.text.split(' ');

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final value = _animation.value;
        final index = (value * words.length).floor();

        return Text(
          words.sublist(0, index + 1).join(' '),
          style: Texte.sousTitre(context),
        );
      },
    );
  }
}
