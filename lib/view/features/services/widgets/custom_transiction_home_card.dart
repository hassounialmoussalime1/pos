import 'package:finsync/core/constatnt/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTransictionHomeCard extends StatelessWidget {
  const CustomTransictionHomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: const Color.from(
              alpha: 1,
              red: 0.843,
              green: 0.843,
              blue: 0.843,
            ),
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'ahmad zakaria',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text(
                'TX0001 , 10:42 AM',
                style: TextStyle(fontSize: 13, color: Colors.grey),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                '220\$',
                style: TextStyle(
                  fontSize: 15,
                  color: const Color.fromARGB(255, 0, 0, 0),
                ),
              ),
              SizedBox(width: 10),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.edit, color: AppColors.secondary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
