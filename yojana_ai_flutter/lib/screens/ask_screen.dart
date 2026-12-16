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
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _controller,
            minLines: 2,
            maxLines: 4,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'Apna sawal likho, jaise: PM Kisan yojana kya hai?',
            ),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _loading ? null : _send,
            child: Text(_loading ? 'Soch raha hoon...' : 'Poocho'),
          ),
          const SizedBox(height: 16),
          Expanded(child: SingleChildScrollView(child: SelectableText(_answer))),
        ],
      ),
    );
  }
}
