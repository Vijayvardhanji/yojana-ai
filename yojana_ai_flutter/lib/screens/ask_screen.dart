import 'package:flutter/material.dart';
import '../client.dart';

class AskScreen extends StatefulWidget {
  const AskScreen({super.key});
  @override
  State<AskScreen> createState() => _AskScreenState();
}

class _AskScreenState extends State<AskScreen> {
  final _controller = TextEditingController();
  String _answer = '';
  bool _loading = false;

  Future<void> _send() async {
    final q = _controller.text.trim();
    if (q.isEmpty) return;
    setState(() {
      _loading = true;
      _answer = '';
    });
    try {
      final a = await client.ask.ask(q);
      setState(() => _answer = a);
    } catch (e) {
      setState(() => _answer = 'Error: $e');
    } finally {
      setState(() => _loading = false);
    }
  }

    @override
  Widget build(BuildContext context) {
    const examples = [
      'PM Kisan yojana kya hai?',
      'Ayushman Bharat card kaise banaye?',
      'Ration card ke liye kya documents chahiye?',
    ];
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'YojanaSetu AI',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const Text(
                  'Sarkari yojana, aasaan bhasha mein (Hindi / English / Hinglish)',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: [
                    for (final e in examples)
                      ActionChip(
                        label: Text(e),
                        onPressed: _loading
                            ? null
                            : () {
                                _controller.text = e;
                                _send();
                              },
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _controller,
                  minLines: 2,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Apna sawal likho...',
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: _loading ? null : _send,
                  child: Text(_loading ? 'Soch raha hoon...' : 'Poocho'),
                ),
                const SizedBox(height: 16),
                if (_loading) const LinearProgressIndicator(),
                Expanded(
                  child: SingleChildScrollView(
                    child: SelectableText(_answer),
                  ),
                ),
                const Text(
                  'AI jawab galat ho sakta hai. Official website se confirm karein.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
