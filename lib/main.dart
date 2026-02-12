import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const ValentineApp());
}

class ValentineApp extends StatelessWidget {
  const ValentineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ValentineHome(),
    );
  }
}

class ValentineHome extends StatefulWidget {
  const ValentineHome({super.key});

  @override
  State<ValentineHome> createState() => _ValentineHomeState();
}

class _ValentineHomeState extends State<ValentineHome>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  List<Widget> tapEffects = [];
  String? loveNote;

  final List<String> loveNotes = [
    "You make my heart smile 💖",
    "Be my Valentine 💌",
    "You are loved 😍",
    "Forever & Always 💕",
    "Cupid approves 💘",
    "You're my favorite person 💞",
  ];

  @override
  void initState() {
    super.initState();
    controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 6))
          ..repeat();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void handleTap(TapDownDetails details) {
    final random = Random();

    setState(() {
      tapEffects.add(Positioned(
        left: details.localPosition.dx,
        top: details.localPosition.dy,
        child: const Text("💖", style: TextStyle(fontSize: 40)),
      ));

      loveNote = loveNotes[random.nextInt(loveNotes.length)];
    });

    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        tapEffects.clear();
        loveNote = null;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final random = Random();

    return Scaffold(
      body: GestureDetector(
        onTapDown: handleTap,
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFFE4EC), Color(0xFFE91E63)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            children: [

              // 🌹 Floating Roses
              ...List.generate(10, (index) {
                return AnimatedBuilder(
                  animation: controller,
                  builder: (_, child) {
                    return Positioned(
                      left: (index * 35.0) % 400,
                      top: 800 - (controller.value * 850),
                      child: const Text(
                        "🌹",
                        style: TextStyle(fontSize: 26),
                      ),
                    );
                  },
                );
              }),

              // 💕 Floating Hearts
              ...List.generate(12, (index) {
                return AnimatedBuilder(
                  animation: controller,
                  builder: (_, child) {
                    return Positioned(
                      left: ((index * 50.0) + 20) % 400,
                      top: 850 - (controller.value * 900),
                      child: const Text(
                        "💕",
                        style: TextStyle(fontSize: 24),
                      ),
                    );
                  },
                );
              }),

              // ✨ Sparkles Background
              ...List.generate(20, (index) {
                return Positioned(
                  left: random.nextDouble() * 400,
                  top: random.nextDouble() * 800,
                  child: const Text(
                    "✨",
                    style: TextStyle(fontSize: 16),
                  ),
                );
              }),

              // 💘 Flying Cupid Arrow
              AnimatedBuilder(
                animation: controller,
                builder: (_, child) {
                  return Positioned(
                    left: controller.value * 400,
                    top: 120,
                    child: const Text(
                      "💘",
                      style: TextStyle(fontSize: 40),
                    ),
                  );
                },
              ),

              // 😍 Pulsing Center Emoji
              Center(
                child: ScaleTransition(
                  scale: Tween(begin: 0.9, end: 1.2).animate(
                    CurvedAnimation(
                      parent: controller,
                      curve: Curves.easeInOut,
                    ),
                  ),
                  child: const Text(
                    "😍",
                    style: TextStyle(fontSize: 120),
                  ),
                ),
              ),

              // 💖 Tap Effects
              ...tapEffects,

              // 💌 Love Note Popup
              if (loveNote != null)
                Center(
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 400),
                    opacity: loveNote != null ? 1 : 0,
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      margin: const EdgeInsets.symmetric(horizontal: 30),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.pink.withOpacity(0.4),
                            blurRadius: 20,
                          )
                        ],
                      ),
                      child: Text(
                        loveNote!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.pink,
                        ),
                      ),
                    ),
                  ),
                ),

              const Positioned(
                bottom: 40,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(
                    "Tap anywhere for love 💕",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
