import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const ValentineApp());

class ValentineApp extends StatelessWidget {
  const ValentineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const ValentineHome(),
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
  final List<String> emojiOptions = [
    "😍 Sweet Love",
    "🥳 Party Love",
  ];

  String selectedEmoji = "😍 Sweet Love";

  late AnimationController controller;
  late Animation<double> pulse;

  bool showBalloons = false;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);

    pulse = Tween(begin: 0.9, end: 1.2).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  String get mainEmoji {
    if (selectedEmoji.contains("Party")) {
      return "🥰🎉";
    }
    return "😍";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cupid's Emoji Canvas 💘")),
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            colors: [Color(0xFFFFCDD2), Color(0xFFE91E63)],
            radius: 1.2,
            center: Alignment(0, -0.2),
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 20),

            /// Emoji Selector
            DropdownButton<String>(
              value: selectedEmoji,
              dropdownColor: Colors.white,
              items: emojiOptions
                  .map((e) =>
                      DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (value) =>
                  setState(() => selectedEmoji = value ?? selectedEmoji),
            ),

            const SizedBox(height: 10),

            /// Balloon Toggle
            ElevatedButton(
              onPressed: () {
                setState(() {
                  showBalloons = !showBalloons;
                });
              },
              child: const Text("Grand Celebration 🎈"),
            ),

            const SizedBox(height: 20),

            /// Pulsing Emoji
            Expanded(
              child: Center(
                child: AnimatedBuilder(
                  animation: pulse,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: pulse.value,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [

                          /// Love Trail Aura
                          Text(
                            "💖",
                            style: TextStyle(
                              fontSize: 200,
                              color: Colors.white.withOpacity(0.15),
                            ),
                          ),

                          /// Main Emoji
                          Text(
                            mainEmoji,
                            style: const TextStyle(fontSize: 120),
                          ),

                          /// Sparkles
                          ...List.generate(8, (index) {
                            final angle =
                                (2 * pi / 8) * index + controller.value * 2 * pi;
                            final radius = 120.0;
                            return Positioned(
                              left: 150 + cos(angle) * radius,
                              top: 150 + sin(angle) * radius,
                              child: const Text(
                                "✨",
                                style: TextStyle(fontSize: 24),
                              ),
                            );
                          }),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),

            /// Balloons Row
            if (showBalloons)
              const Padding(
                padding: EdgeInsets.only(bottom: 20),
                child: Text(
                  "🎈 🎈 🎈 🎈 🎈",
                  style: TextStyle(fontSize: 40),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
