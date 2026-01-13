import 'package:finsync/view/features/services/widgets/custom_top_bar.dart';
import 'package:flutter/material.dart';

class AnalysticsSection extends StatelessWidget {
  const AnalysticsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[100],
      child: Column(
        children: [
          CustomTopBar(title: 'Analystics', subtitle: 'show analystics'),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 30),
              child: Column(children: [
                
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
