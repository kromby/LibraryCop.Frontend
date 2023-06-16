import 'package:flutter/material.dart';

class InputField extends StatelessWidget {
  final String name;
  final TextEditingController controller;
  final IconData icon;
  final bool obscureText;
  final TextInputType textInputType;

  const InputField({
    super.key,
    required this.name,
    required this.controller,
    required this.icon,
    this.obscureText = false,
    this.textInputType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(
        name,
        style: Theme.of(context).textTheme.titleLarge,
        textAlign: TextAlign.right,
      ),
      const SizedBox(height: 10),
      Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Theme.of(context).colorScheme.secondary,
        ),
        child: TextField(
          controller: controller,
          keyboardType: textInputType,
          style: Theme.of(context).textTheme.titleMedium,
          decoration: InputDecoration(
            border: InputBorder.none,
            prefixIcon: Icon(
              icon,
              color: Theme.of(context).colorScheme.onPrimary,
            ),
            hintText: name,
            hintStyle:
                TextStyle(color: Theme.of(context).colorScheme.onPrimary),
          ),
          obscureText: obscureText,
        ),
      ),
      const SizedBox(height: 30)
    ]);
  }
}
