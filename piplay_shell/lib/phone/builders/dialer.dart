import 'package:flutter/material.dart';
import 'pad_button.dart';

class Dialer extends StatelessWidget {
  final String dialedNumber;
  final void Function(String) onKeyPress;
  final VoidCallback onBackspace;
  final VoidCallback onCall;

  const Dialer({
    super.key,
    required this.dialedNumber,
    required this.onKeyPress,
    required this.onBackspace,
    required this.onCall,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const double actionBarHeight = 35.0;
        final double gridHeight = constraints.maxHeight - 84;

        return Column(
          children: [
            SizedBox(
              height: 30,
              child: Center(
                child: Text(
                  dialedNumber,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 5),

            SizedBox(
              height: gridHeight,
              child: GridView.count(
                crossAxisCount: 3,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  for (final val in [
                    '1','2','3',
                    '4','5','6',
                    '7','8','9',
                    '*','0','#'
                  ])
                    PadButton(
                      label: val,
                      onPressed: () => onKeyPress(val),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              height: actionBarHeight,
              child: Row(
                children: [
                  Expanded(
                    child: PadButton(
                      label: '⌫',
                      color: Colors.grey,
                      onPressed: onBackspace,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: PadButton(
                      label: 'CALL',
                      color: Colors.green,
                      onPressed: onCall,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}