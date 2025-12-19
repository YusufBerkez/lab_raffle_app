import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lab_raffle_app/raffle_page.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  Widget build(BuildContext context) {
    final cardWidth = MediaQuery.of(context).size.width * 0.86;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF18324A), Color(0xFF18A08A)],
          ),
        ),
        child: Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Rounded white card
              Container(
                width: cardWidth,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 28,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF2FBF6),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.12),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 6),
                    const Text(
                      'Yılbaşı Çekilişi 2025',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF16384A),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Laboratuvar Ekibi için Özel',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF4B6976),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Icons row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _giftBox(color: Colors.redAccent, angle: -0.12),
                        const SizedBox(width: 18),
                        _giftBox(color: Colors.teal, angle: 0.06),
                      ],
                    ),

                    const SizedBox(height: 28),

                    // Start button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => RafflePage(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          backgroundColor: Colors.redAccent,
                          elevation: 8,
                          shadowColor: Colors.redAccent.withOpacity(0.4),
                        ),
                        child: const Text(
                          'Başla',
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Page indicator
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _dot(active: false),
                        const SizedBox(width: 8),
                        _dot(active: true),
                        const SizedBox(width: 8),
                        _dot(active: false),
                        const SizedBox(width: 8),
                        _dot(active: false),
                      ],
                    ),

                    const SizedBox(height: 6),
                  ],
                ),
              ),

              // small decorative snowflake bottom-left
              Positioned(
                bottom: MediaQuery.of(context).size.height * 0.26,
                left: MediaQuery.of(context).size.width * 0.06,
                child: Opacity(
                  opacity: 0.12,
                  child: Transform.rotate(
                    angle: 0.2,
                    child: const Icon(
                      Icons.ac_unit,
                      size: 28,
                      color: Colors.white,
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

  Widget _giftBox({required Color color, double angle = 0}) {
    return Transform.rotate(
      angle: angle,
      child: Container(
        width: 92,
        height: 92,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.18),
              blurRadius: 12,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Center(
          child: Icon(
            Icons.card_giftcard,
            color: Colors.white.withOpacity(0.95),
            size: 44,
          ),
        ),
      ),
    );
  }

  Widget _dot({required bool active}) {
    return Container(
      width: active ? 10 : 8,
      height: active ? 10 : 8,
      decoration: BoxDecoration(
        color: active ? const Color(0xFF2CA58D) : const Color(0xFFD6E6E2),
        shape: BoxShape.circle,
      ),
    );
  }
}
