import 'dart:math';

import 'package:flutter/material.dart';

class AnimatedBoxDemo extends StatefulWidget {
  const AnimatedBoxDemo({super.key});

  @override
  State<AnimatedBoxDemo> createState() => _AnimatedBoxDemoState();
}

class _AnimatedBoxDemoState extends State<AnimatedBoxDemo> {
  final Random _random = Random();

  bool _isExapanded = false;

  double _width = 100;
  double _height = 100;
  Color _color = Colors.yellow;
  Alignment _alignment = Alignment.center;

  void _toggleBox() {
    setState(() {
      _isExapanded = !_isExapanded;
      _width = _isExapanded ? 200 : 100;
      _height = _isExapanded ? 200 : 100;
      _color = _isExapanded ? Colors.red : Colors.blue;
      _alignment = _isExapanded ? Alignment.topLeft : Alignment.bottomRight;
    });
  }

  void _randomizeBox() {
    setState(() {
      _width = 100.0 + _random.nextInt(200);
      _height = 100.0 + _random.nextInt(200);
      _color = Color.fromRGBO(
        _random.nextInt(256),
        _random.nextInt(256),
        _random.nextInt(256),
        1,
      );
      _alignment = Alignment(
        _random.nextDouble() * 2 - 1,
        _random.nextDouble() * 2 - 1,
      );
    });
  }

  void _resetBox() {
    setState(() {
      _isExapanded = false;

      _width = 100;
      _height = 100;
      _color = Colors.yellow;
      _alignment = Alignment.center;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: _toggleBox,
            child: AnimatedContainer(
              duration: Duration(milliseconds: 500),
              decoration: BoxDecoration(
                border: Border.all(),
                borderRadius: BorderRadius.circular(8),
                color: _color,
              ),
              width: _width,
              height: _height,
              alignment: _alignment,
              child: FlutterLogo(),
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton(onPressed: _randomizeBox, child: Text("Randomize")),
          const SizedBox(height: 10),
          ElevatedButton(onPressed: _resetBox, child: Text("Reset")),
        ],
      ),
    );
  }
}
