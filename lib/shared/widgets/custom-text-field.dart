import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final String? label;
  final String? hintText;
  final String? prefixText;
  final Widget? prefix;
  final Widget? suffix;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final bool obscureText;
  final bool enableObscureToggle;
  final EdgeInsetsGeometry contentPadding;
  final double borderRadius;
  final Color? fillColor;
  final bool filled;
  final ValueChanged<String>? onChanged;

  const CustomTextField({
    super.key,
    this.label,
    this.hintText,
    this.prefixText,
    this.prefix,
    this.suffix,
    this.controller,
    this.keyboardType,
    this.obscureText = false,
    this.enableObscureToggle = false,
    this.contentPadding = const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
    this.borderRadius = 12.0,
    this.fillColor = const Color(0xFFF1F1F1),
    this.filled = true,
    this.onChanged,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscure;

  @override
  void initState() {
    super.initState();
    _obscure = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    final suffixWidget = widget.enableObscureToggle && widget.obscureText
        ? IconButton(
            icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
            onPressed: () => setState(() => _obscure = !_obscure),
          )
        : widget.suffix;

    final input = TextField(
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      obscureText: _obscure,
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        prefix: widget.prefix,
        prefixText: widget.prefix == null ? widget.prefixText : null,
        prefixStyle: const TextStyle(
          fontSize: 16,
          color: Colors.black,
          fontWeight: FontWeight.w600,
        ),
        suffixIcon: suffixWidget,
        filled: widget.filled,
        fillColor: widget.fillColor,
        hintText: widget.hintText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: BorderSide.none,
        ),
        contentPadding: widget.contentPadding,
      ),
    );

    if (widget.label == null || widget.label!.isEmpty) return input;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label!,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        input,
      ],
    );
  }
}
