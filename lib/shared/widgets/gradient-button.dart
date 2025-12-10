import 'package:flutter/material.dart';

class GradientButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final double height;
  final BorderRadius? borderRadius;

  const GradientButton({
    Key? key,
    required this.label,
    required this.onPressed,
    this.height = 48,
    this.borderRadius,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final br = borderRadius ?? BorderRadius.circular(18);
    // If disabled, reduce opacity to indicate disabled state
    final bool enabled = onPressed != null;
    // Use a stacked Material for elevation shadow underneath the gradient
    // This prevents ancestor clipping from cutting off the shadow.
    return Stack(
      alignment: Alignment.center,
      children: [
        // Shadow layer rendered by Material's elevation
        Material(
          color: Colors.transparent,
          elevation: 4,
          shadowColor: Colors.black.withOpacity(0.3),
          shape: RoundedRectangleBorder(borderRadius: br),
        ),
        // Gradient + ripple layer
        Material(
          color: Colors.transparent,
          child: Ink(
            decoration: BoxDecoration(
              gradient: enabled
                  ? const LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [Color(0xFF095EA7), Color(0xFF2A9DF4)],
                    )
                  : LinearGradient(
                      colors: [
                        const Color(0xFF095EA7).withOpacity(0.5),
                        const Color(0xFF2A9DF4).withOpacity(0.5)
                      ],
                    ),
              borderRadius: br,
            ),
            child: InkWell(
              borderRadius: br,
              splashColor: Colors.white.withOpacity(0.18),
              highlightColor: Colors.white.withOpacity(0.08),
              onTap: onPressed,
              child: SizedBox(
                height: height,
                child: Center(
                  child: Text(
                    label,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}