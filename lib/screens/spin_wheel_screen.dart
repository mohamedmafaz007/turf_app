import 'dart:math';
import 'package:flutter/material.dart';
import '../utils/theme.dart';

class SpinWheelScreen extends StatefulWidget {
  final String type; // 'lucky' or 'bumper'
  final Function(Map<String, dynamic> result) onFinish;

  const SpinWheelScreen({super.key, required this.type, required this.onFinish});

  @override
  State<SpinWheelScreen> createState() => _SpinWheelScreenState();
}

class _SpinWheelScreenState extends State<SpinWheelScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  double _currentRotation = 0;
  bool _isSpinning = false;
  Map<String, dynamic>? _result;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 4));
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
  }

  void _spin() {
    if (_isSpinning) return;
    setState(() {
      _isSpinning = true;
      _result = null;
    });

    final random = Random();
    final double targetRotation = _currentRotation + (2 * pi * 5) + (random.nextDouble() * 2 * pi);
    
    _animation = Tween<double>(begin: _currentRotation, end: targetRotation).animate(_controller)
      ..addListener(() {
        setState(() {
          _currentRotation = _animation.value;
        });
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          setState(() {
            _isSpinning = false;
            _result = {'label': '10% OFF', 'value': 10}; // Static for demo, match logic later
          });
        }
      });

    _controller.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020617),
      body: Column(
        children: [
          const SizedBox(height: 60),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
              ],
            ),
          ),
          Text(
            '${widget.type.toUpperCase()} SPIN',
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 3),
          ),
          const SizedBox(height: 40),
          Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Transform.rotate(
                  angle: _currentRotation,
                  child: Container(
                    width: 300,
                    height: 300,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.primary, width: 8),
                      image: const DecorationImage(
                        image: NetworkImage('https://via.placeholder.com/300'), // Replace with actual asset
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                // Needle
                Positioned(
                  top: -20,
                  child: Icon(Icons.location_on, color: AppColors.accent, size: 40),
                ),
                // Center Hub
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.bgBlack,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.primary, width: 4),
                  ),
                  child: const Center(
                    child: Text('SPIN', style: TextStyle(fontWeight: FontWeight.w900, color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 60),
          if (!_isSpinning && _result == null)
            ElevatedButton(
              onPressed: _spin,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 20),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: const Text('START SPINNING', style: TextStyle(color: Colors.black, fontWeight: FontWeight.w900)),
            ),
          if (_result != null)
            Container(
              padding: const EdgeInsets.all(24),
              margin: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                color: AppColors.bgCard,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.primary),
              ),
              child: Column(
                children: [
                  const Text('You Won!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                  Text(_result!['label'], style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: AppColors.primary)),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => widget.onFinish(_result!),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text('CONTINUE', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
