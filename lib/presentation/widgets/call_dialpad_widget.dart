import 'package:flutter/material.dart';

class CallDialPadWidget extends StatelessWidget {
  final void Function(String) onInput;

  const CallDialPadWidget({
    super.key,
    required this.onInput,
  });

  static const _keys = [
    '1', '2', '3',
    '4', '5', '6',
    '7', '8', '9',
    '*', '0', '#',
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 3,
      childAspectRatio: 1.2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(horizontal: 64),
      children: _keys.map((key) {
        return ElevatedButton(
          onPressed: () => onInput(key),
          style: ElevatedButton.styleFrom(
            shape: const CircleBorder(),
            padding: const EdgeInsets.all(24),
          ),
          child: Text(
            key,
            style: const TextStyle(fontSize: 24),
          ),
        );
      }).toList(),
    );
  }
}
