import 'dart:math';
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';

void main() {
  runApp(const ValentineApp());
}

class ValentineApp extends StatelessWidget {
  const ValentineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ValentinePage(),
    );
  }
}

class ValentinePage extends StatefulWidget {
  const ValentinePage({super.key});

  @override
  State<ValentinePage> createState() => _ValentinePageState();
}

class _ValentinePageState extends State<ValentinePage> {
  double yesScale = 1.0;
  Offset noPosition = const Offset(200, 60);
  bool accepted = false;

  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 2));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void moveNoButton(BoxConstraints constraints) {
    final random = Random();

    double maxX = constraints.maxWidth - 100;
    double maxY = 150;

    setState(() {
      noPosition = Offset(
        random.nextDouble() * maxX,
        random.nextDouble() * maxY,
      );

      yesScale = min(2.2, yesScale + 0.1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 💕 Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.topCenter,
                radius: 1.5,
                colors: [
                  Color(0xFFFFEEF6),
                  Color(0xFFFFD6E7),
                ],
              ),
            ),
          ),

          // 💖 Floating Heart Emojis
          ...List.generate(
            accepted ? 20 : 8,
            (index) => FloatingHeart(
              key: ValueKey(index),
            ),
          ),

          // 🎉 Confetti Explosion
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              numberOfParticles: 50,
            ),
          ),

          // 💘 Main Card
          Center(
            child: Container(
              width: 350,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(22),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 30,
                    color: Colors.black12,
                  )
                ],
              ),
              child: accepted
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          "YAY! 😍💖💕",
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          "You just made my day 🥰❤️",
                          style: TextStyle(fontSize: 20),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          "💖💘💝💓💞💗",
                          style: TextStyle(fontSize: 40),
                        ),
                        const SizedBox(height: 16),
                        Image.network(
                          "https://media.giphy.com/media/26ufdipQqU2lhNA4g/giphy.gif",
                          height: 200,
                        ),
                      ],
                    )
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          "🥰💖😍",
                          style: TextStyle(fontSize: 50),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          "Pineapple🍍 will you be my Valentine?❤️🥰",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "❤️💘💝",
                          style: TextStyle(fontSize: 28),
                        ),
                        const SizedBox(height: 24),

                        // Buttons Area
                        LayoutBuilder(
                          builder: (context, constraints) {
                            return SizedBox(
                              height: 150,
                              child: Stack(
                                children: [
                                  // 💗 YES BUTTON
                                  Positioned(
                                    left: 40,
                                    top: 50,
                                    child: Transform.scale(
                                      scale: yesScale,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.pink,
                                          shape: const StadiumBorder(),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 24, vertical: 16),
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            accepted = true;
                                          });
                                          _confettiController.play();
                                        },
                                        child: const Text(
                                          "Yes ❤️",
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ),
                                  ),

                                  // 😈 NO BUTTON
                                  Positioned(
                                    left: noPosition.dx,
                                    top: noPosition.dy,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.grey.shade300,
                                        foregroundColor: Colors.black,
                                        shape: const StadiumBorder(),
                                      ),
                                      onPressed: () =>
                                          moveNoButton(constraints),
                                      child: const Text("No 😈"),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 10),
                        const Text(
                          "“No” seems a bit shy 😏",
                          style: TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class FloatingHeart extends StatefulWidget {
  const FloatingHeart({super.key});

  @override
  State<FloatingHeart> createState() => _FloatingHeartState();
}

class _FloatingHeartState extends State<FloatingHeart>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  final random = Random();

  double startX = 0;

  @override
  void initState() {
    super.initState();

    startX = random.nextDouble() * 350;

    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 4 + random.nextInt(3)),
    )..repeat();

    _animation = Tween<double>(begin: 700, end: -50).animate(
      CurvedAnimation(parent: _controller, curve: Curves.linear),
    );
  }

  @override
  Widget build(BuildContext context) {
    final emojis = ["❤️", "💕", "💖", "💘", "😍", "🥰"];

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Positioned(
          left: startX,
          top: _animation.value,
          child: Opacity(
            opacity: 0.8,
            child: Text(
              emojis[random.nextInt(emojis.length)],
              style: TextStyle(
                fontSize: 20 + random.nextInt(20).toDouble(),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
