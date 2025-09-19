import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart' show timeDilation;

void main() {
  timeDilation = 1.6; // Slow down animations for premium cinematic feel
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Justice League',
      theme: ThemeData.dark(),
      home: const HeroHomePage(),
    );
  }
}

class HeroHomePage extends StatelessWidget {
  const HeroHomePage({Key? key}) : super(key: key);

  final heroes = const [
    {
      "name": "Batman",
      "image": "web/icons/batman.jpg",
      "color": Colors.deepPurple
    },
    {
      "name": "Superman",
      "image": "web/icons/superman.jpg",
      "color": Colors.blue
    },
    {
      "name": "Wonder Woman",
      "image": "web/icons/wonderwoman.jpg",
      "color": Colors.pink
    },
    {"name": "Aquaman", "image": "web/icons/aquaman.jpg", "color": Colors.red},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Justice League Heroes"),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0f2027), Color(0xFF203a43), Color(0xFF2c5364)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: GridView.count(
          crossAxisCount: 2,
          padding: const EdgeInsets.all(16),
          children: heroes.map((hero) {
            return _buildHeroCard(
              context,
              hero["image"] as String,
              hero["name"] as String,
              hero["color"] as Color,
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildHeroCard(BuildContext context, String imageName,
      String description, Color bgColor) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 1000),
          pageBuilder: (context, animation, _) {
            return FadeTransition(
              opacity: animation,
              child: _buildPage(context, imageName, description, bgColor),
            );
          },
        ));
      },
      child: Hero(
        tag: imageName,
        child: AnimatedPulse(
          color: bgColor,
          child: Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [bgColor.withOpacity(0.8), Colors.black87],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                imageName,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPage(BuildContext context, String imageName, String description,
      Color bgColor) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Animated gradient background
          AnimatedBackground(color: bgColor),

          // Particles
          Positioned.fill(child: ParticleBackground(color: bgColor)),

          // Main content
          Column(
            children: [
              AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                centerTitle: true,
                title: Text(
                  description,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              const Spacer(),
              Hero(
                tag: imageName,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: bgColor.withOpacity(0.8),
                        blurRadius: 30,
                        spreadRadius: 6,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(25),
                    child: Image.asset(
                      imageName,
                      width: 220,
                      height: 220,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "Member of the Justice League",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.7),
                  letterSpacing: 1.4,
                ),
              ),
              const SizedBox(height: 40),
              GlassButton(
                text: "Learn More",
                icon: Icons.flash_on,
                color: bgColor,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text("More about $description coming soon!")),
                  );
                },
              ),
              const Spacer(),
            ],
          ),
        ],
      ),
    );
  }
}

/// 🌌 Animated Background Gradient
class AnimatedBackground extends StatefulWidget {
  final Color color;
  const AnimatedBackground({Key? key, required this.color}) : super(key: key);

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 8))
          ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                widget.color.withOpacity(0.4),
                Colors.black,
                widget.color.withOpacity(0.8),
              ],
              stops: [0.2, 0.5, 0.9],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              transform: GradientRotation(_controller.value * 2 * math.pi),
            ),
          ),
        );
      },
    );
  }
}

/// 🎇 Particle Background
class ParticleBackground extends StatefulWidget {
  final Color color;
  const ParticleBackground({Key? key, required this.color}) : super(key: key);

  @override
  _ParticleBackgroundState createState() => _ParticleBackgroundState();
}

class _ParticleBackgroundState extends State<ParticleBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final math.Random _random = math.Random();
  final List<Offset> _positions = [];
  final int _numParticles = 40;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 12))
          ..repeat();
    for (int i = 0; i < _numParticles; i++) {
      _positions.add(Offset(_random.nextDouble(), _random.nextDouble()));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return CustomPaint(
          painter: ParticlePainter(_positions, _controller.value, widget.color),
        );
      },
    );
  }
}

class ParticlePainter extends CustomPainter {
  final List<Offset> positions;
  final double progress;
  final Color color;
  final math.Random _random = math.Random();

  ParticlePainter(this.positions, this.progress, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color.withOpacity(0.6);
    for (final pos in positions) {
      final dx = (pos.dx * size.width) +
          math.sin(progress * 2 * math.pi + pos.dy * 10) * 30;
      final dy = (pos.dy * size.height) +
          math.cos(progress * 2 * math.pi + pos.dx * 10) * 30;

      canvas.drawCircle(Offset(dx, dy), 2 + _random.nextDouble() * 2, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

/// 💡 Animated Pulse Effect
class AnimatedPulse extends StatefulWidget {
  final Widget child;
  final Color color;
  const AnimatedPulse({Key? key, required this.child, required this.color})
      : super(key: key);

  @override
  _AnimatedPulseState createState() => _AnimatedPulseState();
}

class _AnimatedPulseState extends State<AnimatedPulse>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2))
          ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: widget.color.withOpacity(0.6),
                blurRadius: 15 + (_controller.value * 15),
                spreadRadius: 2 + (_controller.value * 3),
              ),
            ],
          ),
          child: widget.child,
        );
      },
    );
  }
}

/// 🥂 Glassmorphic Button
class GlassButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const GlassButton(
      {Key? key,
      required this.text,
      required this.icon,
      required this.color,
      required this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(40),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: Colors.white.withOpacity(0.08),
          border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.6),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 10),
            Text(
              text,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            )
          ],
        ),
      ),
    );
  }
}
