import 'package:flutter/material.dart';

class LangSwitcher extends StatelessWidget {
  final Locale currentLocale;
  final void Function(Locale) onLocaleChanged;

  const LangSwitcher({super.key, required this.currentLocale, required this.onLocaleChanged});

  @override
  Widget build(BuildContext context) {
    return DropdownButton<Locale>(
      value: currentLocale,
      items: const [
        DropdownMenuItem(
          value: Locale('en'),
          child: Text('English'),
        ),
        DropdownMenuItem(
          value: Locale('ar'),
          child: Text('العربية'),
        ),
      ],
      onChanged: (locale) {
        if (locale != null) onLocaleChanged(locale);
      },
    );
  }
}
