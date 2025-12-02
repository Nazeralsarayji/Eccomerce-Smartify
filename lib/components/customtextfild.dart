import 'package:flutter/material.dart';
import 'package:smartify/constants.dart';

// ignore: must_be_immutable
class Customtextfild extends StatefulWidget {
  Customtextfild({
    super.key,
    required this.label,
    this.controller,
    // required this.icon,
    this.isPassword = false,
    required this.validator,
    required this.keyboardType,
    required this.obscure,

    //  required this.icone,
  });

  final String label;
  final TextEditingController? controller;
  //final icone;
  final bool isPassword;
  final validator;
  TextInputType? keyboardType;
  final bool obscure;

  @override
  State<Customtextfild> createState() => _CustomtextfildState();
}

class _CustomtextfildState extends State<Customtextfild> {
  bool _obscureText = true;

  void _toggleVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        validator: widget.validator,
        controller: widget.controller,
        keyboardType: widget.keyboardType,
        obscureText: widget.obscure,
        decoration: InputDecoration(
          fillColor: colorContainer2,
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
          suffixIcon: widget.isPassword
              ? IconButton(
                  icon: Icon(
                    _obscureText ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: _toggleVisibility,
                )
              : null,
          label: Text(
            widget.label,
            style: TextStyle(color: colorFormFild),
          ),
        ),
      ),
    );
  }
}
