import 'package:flutter/material.dart';

class AnimatedButtonDemo extends StatefulWidget {
  const AnimatedButtonDemo({super.key});

  @override
  State<AnimatedButtonDemo> createState() => _AnimatedButtonDemoState();
}

class _AnimatedButtonDemoState extends State<AnimatedButtonDemo> {
  bool _isPurchased = false;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _isPurchased = !_isPurchased;
          });
        },
        child: AnimatedContainer(
          duration: Duration(milliseconds: 300),
          width: _isPurchased ? 120 : 150,
          height: 40,
          decoration: BoxDecoration(
            border: Border.all(),
            borderRadius: BorderRadius.circular(8),
            color: _isPurchased ? Colors.green : Colors.blue,
          ),
          child: _isPurchased
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      "Thank you",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Icon(Icons.check, color: Colors.white),
                  ],
                )
              : Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      "Purchased",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Icon(Icons.monetization_on_outlined, color: Colors.white),
                  ],
                ),
        ),
      ),
    );
  }
}
