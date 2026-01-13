import 'package:flutter/material.dart';

class CustomSearch extends StatelessWidget {
  final Function(String)? onChanged;
  const CustomSearch({super.key, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color.fromARGB(255, 215, 215, 215)),
      ),
      child: SizedBox(
        height: 30,
        child: TextField(
          onChanged: onChanged,
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.search),
            contentPadding: EdgeInsets.all(0),
            border: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(10),
            ),
            hintText:
                'Search transictions by ID , Customer and payement methode',
            hintStyle: TextStyle(fontSize: 12, color: Colors.grey),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
              borderRadius: BorderRadius.circular(10),
            ),
            disabledBorder: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(10),
            ),
            fillColor: const Color.fromARGB(255, 231, 231, 231),
            filled: true,
          ),
        ),
      ),
    );
  }
}
