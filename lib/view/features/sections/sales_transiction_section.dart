import 'package:finsync/view/features/services/widgets/custom_top_bar.dart';
import 'package:flutter/material.dart';

class SalesTransictionSection extends StatelessWidget {
  const SalesTransictionSection({super.key});


  @override
  Widget build(BuildContext context) {
    return  Container(
      color: Colors.grey[100],
      child: Column(
        children: [
          CustomTopBar(title: 'sales', subtitle: 'manage sales and transictions'),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 30),
              child: Column(
                children: [
                
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}