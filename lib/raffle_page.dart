import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lab_raffle_app/result_page.dart';

class RafflePage extends ConsumerStatefulWidget {
  const RafflePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _RafflePageState();
}

class _RafflePageState extends ConsumerState<RafflePage> {
  final TextEditingController _nameController = TextEditingController();
  final FocusNode _nameFocusNode = FocusNode();
  final List<String> _participants = [];
  bool _loading = false;
  @override
  void dispose() {
    _nameFocusNode.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _addParticipant() {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;
    setState(() {
      _participants.add(name);
      _nameController.clear();
      // keep focus on the text field so user can press Enter repeatedly
      _nameFocusNode.requestFocus();
    });
  }

  void _startRaffle() async {
    if (_participants.length < 2 || _loading) return;
    setState(() => _loading = true);
    // simulate work
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _loading = false);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ResultPage(participants: List.from(_participants)),
      ),
    );
  }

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
          child: Container(
            width: cardWidth,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFf1faee),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 6),
                const Text(
                  'Katılımcılar',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF16384A),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.people_outline, color: Color(0xFF2CA58D)),
                    const SizedBox(width: 6),
                    Text(
                      '${_participants.length} kişi',
                      style: const TextStyle(color: Color(0xFF2CA58D)),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // input + add button
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 44,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: TextField(
                            controller: _nameController,
                            focusNode: _nameFocusNode,
                            textInputAction: TextInputAction.done,
                            onSubmitted: (_) => _addParticipant(),
                            decoration: const InputDecoration.collapsed(
                              hintText: 'İsim ekle...',
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      height: 44,
                      child: ElevatedButton(
                        onPressed: _addParticipant,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2CA58D),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Row(
                          children: const [
                            Icon(Icons.add),
                            SizedBox(width: 6),
                            Text('Ekle'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                // participants area
                if (_participants.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 22.0),
                    child: Text(
                      'Henüz katılımcı eklenmedi',
                      style: TextStyle(color: Color(0xFF6B8A8A)),
                    ),
                  )
                //f1faee
                else
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 160),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: _participants.length,
                      separatorBuilder: (_, __) =>
                          const Divider(color: Color(0xFFE6F0EE)),
                      itemBuilder: (context, index) => Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                          ),
                          child: Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: CircleAvatar(
                                  backgroundColor: Colors.red,
                                  foregroundColor: Colors.white,
                                  radius: 18,
                                  child: Text((index + 1).toString()),
                                ),
                              ),
                              SizedBox(width: 8),
                              Text(_participants[index]),
                              Spacer(),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.redAccent,
                                ),
                                onPressed: () => setState(
                                  () => _participants.removeAt(index),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                const SizedBox(height: 18),

                // Start button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: (_participants.length >= 2 && !_loading)
                        ? _startRaffle
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: (_participants.length >= 2)
                          ? const Color(0xFF2CA58D)
                          : const Color(0xFFBFCFC9),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      _loading ? 'Başlatılıyor...' : 'Çekilişi Başlat',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // helper text
                Padding(
                  padding: const EdgeInsets.only(top: 6.0),
                  child: Text(
                    _participants.length >= 2
                        ? ''
                        : 'En az 2 katılımcı gereklidir',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF7C9C99),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // no animated dots on this page per design request
}
