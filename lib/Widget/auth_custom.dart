import 'package:flutter/material.dart';

class AuthCustom extends StatelessWidget {
  final IconData? Sicon;
  final IconData Picon;
  final String text;
  TextEditingController controller = TextEditingController();

  new({
    super.key,
    this.Sicon,
    required this.Picon,
    required this.text,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      height: 50,
      child: TextFormField(
        controller: controller,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Please Enter the ${text}";
          }
        },
        decoration: InputDecoration(
          prefixIcon: Icon(Picon),
          suffixIcon: Icon(Sicon),
          labelText: text,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        ),
      ),
    );
  }
}
