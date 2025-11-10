import 'package:flutter/material.dart';

class ImplicitAnimationPage extends StatefulWidget {
  const ImplicitAnimationPage({Key? key}) : super(key: key);

  @override
  State<ImplicitAnimationPage> createState() => _ImplicitAnimationPageState();
}

class _ImplicitAnimationPageState extends State<ImplicitAnimationPage> {
  bool _isExpanded = false;
  Color _currentColor = Colors.blue;

  void _toggleBox() {
    setState(() {
      _isExpanded = !_isExpanded;
      _currentColor = _isExpanded ? Colors.green : Colors.blue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Animasi Implisit")),
      body: Center(
        child: GestureDetector(
          onTap: _toggleBox,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            width: _isExpanded ? 200 : 120,
            height: _isExpanded ? 200 : 120,
            color: _currentColor,
            child: const Icon(Icons.local_laundry_service,
                color: Colors.white, size: 50),
          ),
        ),
      ),
    );
  }
}
