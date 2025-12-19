import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ResultPage extends ConsumerStatefulWidget {
  final List<String> participants;

  const ResultPage({super.key, this.participants = const []});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ResultPageState();
}

class _ResultPageState extends ConsumerState<ResultPage> {
  String _displayName = '?';
  bool _isCycling = false;
  Timer? _cycleTimer;
  Timer? _stopTimer;
  Map<String, String>? _assignments;
  int _revealIndex = 0;
  Timer? _revealTimer;
  bool _isRevealing = false;
  String? _currentGiver;
  String? _currentReceiver;
  // speed settings (adjustable)
  static const Duration _cycleInterval = Duration(milliseconds: 40);
  static const Duration _cycleTotal = Duration(milliseconds: 1200);
  @override
  Widget build(BuildContext context) {
    final cardWidth = MediaQuery.of(context).size.width * 0.86;
    final cardBg = const Color(0xFFF2FBF6);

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
          child: Container(
            width: cardWidth,
            padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 20),
            decoration: BoxDecoration(
              color: cardBg,
              borderRadius: BorderRadius.circular(18),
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
                const SizedBox(height: 8),
                const Text(
                  '🎁 Yılbaşı Çekilişi 🎄',
                  style: TextStyle(
                    color: Color(0xFF16384A),
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  _isRevealing
                      ? 'Eşleşmeler Gösteriliyor...'
                      : _isCycling
                      ? 'Çekiliş Yapılıyor...'
                      : '${widget.participants.length} Katılımcı',
                  style: const TextStyle(
                    color: Color(0xFF7C9C99),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 20),

                // Circular ring with decorative dots
                SizedBox(
                  width: 280,
                  height: 280,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // outer gradient ring
                      Container(
                        width: 240,
                        height: 240,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const SweepGradient(
                            startAngle: 0,
                            endAngle: 6.28,
                            colors: [
                              Color(0xFFE76A6A),
                              Color(0xFFFFB84D),
                              Color(0xFF2CA58D),
                              Color(0xFF6A9EE7),
                              Color(0xFFE76A6A),
                            ],
                            stops: [0.0, 0.25, 0.5, 0.75, 1.0],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 16,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Container(
                            width: 200,
                            height: 200,
                            decoration: BoxDecoration(
                              color: cardBg,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Center(
                              child: _isRevealing
                                  ? Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          if (_currentGiver != null)
                                            Text(
                                              _currentGiver!,
                                              style: const TextStyle(
                                                fontSize: 14,
                                                color: Color(0xFF7C9C99),
                                                fontWeight: FontWeight.w500,
                                              ),
                                              textAlign: TextAlign.center,
                                            ),
                                          const SizedBox(height: 4),
                                          const Icon(
                                            Icons.arrow_downward,
                                            color: Color(0xFFE76A6A),
                                            size: 20,
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            _currentReceiver ?? '?',
                                            style: const TextStyle(
                                              fontSize: 22,
                                              color: Color(0xFF16384A),
                                              fontWeight: FontWeight.w700,
                                            ),
                                            textAlign: TextAlign.center,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 4),
                                          const Text(
                                            '🎁',
                                            style: TextStyle(fontSize: 24),
                                          ),
                                        ],
                                      ),
                                    )
                                  : Text(
                                      _displayName,
                                      style: const TextStyle(
                                        fontSize: 28,
                                        color: Color(0xFF16384A),
                                        fontWeight: FontWeight.w600,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                            ),
                          ),
                        ),
                      ),

                      // decorative small dots around the ring (more festive)
                      Positioned(
                        left: 18,
                        top: 35,
                        child: _smallDot(Colors.redAccent),
                      ),
                      Positioned(
                        right: 18,
                        top: 45,
                        child: _smallDot(const Color(0xFFFFB84D)),
                      ),
                      Positioned(
                        left: 10,
                        bottom: 65,
                        child: _smallDot(const Color(0xFF2CA58D)),
                      ),
                      Positioned(
                        right: 10,
                        bottom: 75,
                        child: _smallDot(Colors.redAccent),
                      ),
                      Positioned(
                        top: 12,
                        child: _smallDot(const Color(0xFF6A9EE7)),
                      ),
                      Positioned(
                        bottom: 12,
                        child: _smallDot(const Color(0xFF2CA58D)),
                      ),
                      Positioned(
                        left: 60,
                        top: 5,
                        child: _smallDot(Colors.redAccent),
                      ),
                      Positioned(
                        right: 60,
                        bottom: 5,
                        child: _smallDot(const Color(0xFFFFB84D)),
                      ),
                      Positioned(
                        left: 5,
                        top: 110,
                        child: _smallDot(const Color(0xFF6A9EE7)),
                      ),
                      Positioned(
                        right: 5,
                        top: 110,
                        child: _smallDot(Colors.redAccent),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                // Gradient Start button with small snowflake overlay
                Stack(
                  alignment: Alignment.center,
                  children: [
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFE76A6A), Color(0xFF2CA58D)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.12),
                            blurRadius: 10,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          if (widget.participants.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Katılımcı yok. Lütfen önce katılımcı ekleyin.',
                                ),
                              ),
                            );
                            return;
                          }
                          if (!_isCycling && !_isRevealing) {
                            _startCycle();
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          fixedSize: const Size.fromHeight(52),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          _isCycling || _isRevealing
                              ? 'Çekiliş Devam Ediyor...'
                              : 'Çekilişi Başlat',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 26,
                      child: Opacity(
                        opacity: 0.9,
                        child: Transform.rotate(
                          angle: 0.1,
                          child: Icon(
                            Icons.ac_unit,
                            color: Colors.white.withOpacity(0.9),
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // page indicator dots
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _indicatorDot(active: false),
                    const SizedBox(width: 8),
                    _indicatorDot(active: false),
                    const SizedBox(width: 8),
                    _indicatorDot(active: true),
                    const SizedBox(width: 8),
                    _indicatorDot(active: false),
                    const SizedBox(width: 8),
                    _indicatorDot(active: false),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _startCycle() {
    final names = widget.participants;
    if (names.isEmpty) return;

    // rapid cycling: change name every _cycleInterval for _cycleTotal total
    final interval = _cycleInterval;
    final total = _cycleTotal;

    _stopTimer?.cancel();
    _cycleTimer?.cancel();

    int idx = 0;
    setState(() {
      _isCycling = true;
    });

    _cycleTimer = Timer.periodic(interval, (_) {
      setState(() {
        _displayName = names[idx % names.length];
      });
      idx++;
    });

    _stopTimer = Timer(total, () {
      _cycleTimer?.cancel();
      _cycleTimer = null;
      setState(() {
        _isCycling = false;
      });
      // After cycling ends, perform assignments and reveal them one-by-one
      _runAssignmentsSequence();
    });
  }

  Map<String, String> _generateSecretSanta(List<String> names) {
    // Secret Santa algorithm with true randomization
    // Creates a derangement where no one gives to themselves
    final n = names.length;
    if (n <= 1) return {};

    // Create two independent shuffled lists
    final givers = List<String>.from(names)..shuffle();
    final receivers = List<String>.from(names)..shuffle();

    // Fix any cases where someone would give to themselves
    for (int i = 0; i < n; i++) {
      if (givers[i] == receivers[i]) {
        // Swap with next person (wrapping around)
        final nextIdx = (i + 1) % n;
        final temp = receivers[i];
        receivers[i] = receivers[nextIdx];
        receivers[nextIdx] = temp;
      }
    }

    // Double-check: if after swap someone still gives to themselves, do another pass
    bool hasConflict = true;
    int attempts = 0;
    while (hasConflict && attempts < 100) {
      hasConflict = false;
      for (int i = 0; i < n; i++) {
        if (givers[i] == receivers[i]) {
          hasConflict = true;
          // Find someone to swap with who won't create new conflicts
          for (int j = 0; j < n; j++) {
            if (i != j &&
                givers[i] != receivers[j] &&
                givers[j] != receivers[i]) {
              final temp = receivers[i];
              receivers[i] = receivers[j];
              receivers[j] = temp;
              break;
            }
          }
        }
      }
      attempts++;
    }

    // Build the final map
    final map = <String, String>{};
    for (int i = 0; i < n; i++) {
      map[givers[i]] = receivers[i];
    }

    return map;
  }

  void _runAssignmentsSequence() {
    final names = widget.participants;
    if (names.isEmpty) return;

    _assignments = _generateSecretSanta(names);
    _revealIndex = 0;
    _isRevealing = true;

    const step = Duration(milliseconds: 500);

    _revealTimer?.cancel();
    _revealTimer = Timer.periodic(step, (t) {
      if (_revealIndex >= names.length) {
        t.cancel();
        _revealTimer = null;
        setState(() {
          _isRevealing = false;
        });
        // Navigate to summary page showing all assignments
        if (mounted) {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) =>
                  AssignmentsSummaryPage(assignments: _assignments!),
            ),
          );
        }
        return;
      }
      final giver = names[_revealIndex];
      final receiver = _assignments![giver]!;
      setState(() {
        _currentGiver = giver;
        _currentReceiver = receiver;
        _displayName = '$giver → $receiver';
      });
      _revealIndex++;
    });
  }

  @override
  void dispose() {
    _cycleTimer?.cancel();
    _stopTimer?.cancel();
    _revealTimer?.cancel();
    super.dispose();
  }

  Widget _smallDot(Color color) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.4),
            blurRadius: 8,
            spreadRadius: 1,
          ),
        ],
      ),
    );
  }

  Widget _indicatorDot({required bool active}) {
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

// Summary page showing all gift assignments
class AssignmentsSummaryPage extends StatefulWidget {
  final Map<String, String> assignments;

  const AssignmentsSummaryPage({super.key, required this.assignments});

  @override
  State<AssignmentsSummaryPage> createState() => _AssignmentsSummaryPageState();
}

class _AssignmentsSummaryPageState extends State<AssignmentsSummaryPage> {
  bool _hideResults = false;

  void _copyToClipboard() {
    final buffer = StringBuffer();
    buffer.writeln('🎁 Yılbaşı Çekilişi Sonuçları 🎄\n');
    int idx = 1;
    for (var entry in widget.assignments.entries) {
      buffer.writeln('${idx++}. ${entry.key} → ${entry.value} 🎁');
    }
    Clipboard.setData(ClipboardData(text: buffer.toString()));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('✅ Sonuçlar panoya kopyalandı!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _shareResults() {
    final buffer = StringBuffer();
    buffer.writeln('🎁 Yılbaşı Çekilişi Sonuçları 🎄\n');
    int idx = 1;
    for (var entry in widget.assignments.entries) {
      buffer.writeln('${idx++}. ${entry.key} → ${entry.value} 🎁');
    }
    // Copy to clipboard as fallback for share
    Clipboard.setData(ClipboardData(text: buffer.toString()));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          '✅ Sonuçlar panoya kopyalandı! İstediğiniz uygulamada paylaşabilirsiniz.',
        ),
        duration: Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cardWidth = MediaQuery.of(context).size.width * 0.9;
    final entries = widget.assignments.entries.toList();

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
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text(
                '🎁 Çekiliş Sonuçları 🎄',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${entries.length} Eşleşme',
                style: const TextStyle(color: Color(0xFFB8E6D5), fontSize: 14),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: _copyToClipboard,
                    icon: const Icon(Icons.copy, size: 18),
                    label: const Text('Kopyala'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2CA58D),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton.icon(
                    onPressed: _shareResults,
                    icon: const Icon(Icons.share, size: 18),
                    label: const Text('Paylaş'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6A9EE7),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        _hideResults = !_hideResults;
                      });
                    },
                    icon: Icon(
                      _hideResults ? Icons.visibility : Icons.visibility_off,
                      color: Colors.white,
                    ),
                    tooltip: _hideResults
                        ? 'Sonuçları Göster'
                        : 'Sonuçları Gizle',
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Container(
                  width: cardWidth,
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF2FBF6),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.12),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ListView.separated(
                    itemCount: entries.length,
                    separatorBuilder: (_, __) =>
                        const Divider(color: Color(0xFFD6E6E2), height: 1),
                    itemBuilder: (context, index) {
                      final entry = entries[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 12.0,
                          horizontal: 8,
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: const Color(0xFFE76A6A),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  '${index + 1}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                _hideResults ? '•••' : entry.key,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Color(0xFF16384A),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            const Icon(
                              Icons.arrow_forward,
                              color: Color(0xFF2CA58D),
                              size: 20,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                _hideResults ? '•••' : entry.value,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Color(0xFF16384A),
                                  fontWeight: FontWeight.w700,
                                ),
                                textAlign: TextAlign.end,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text('🎁', style: TextStyle(fontSize: 20)),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(
                      context,
                    ).popUntil((route) => route.isFirst),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE76A6A),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Ana Sayfaya Dön',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
