import 'package:flutter/material.dart';

class HoverBtn extends StatefulWidget {
  const HoverBtn({
    super.key,
    required this.text,
    required this.onPressed,
    this.width = 282,
    this.height = 56,
    this.icon,
    this.fontSize = 18,
    this.borderRadius = 16,
    this.backgroundColor = const Color(0xFFD9898A),
    this.hoverColor = const Color(0xFFE29495),
    this.textColor = Colors.white,
  });

  final String text;
  final VoidCallback onPressed;
  final double width;
  final double height;
  final IconData? icon;
  final double fontSize;
  final double borderRadius;
  final Color backgroundColor;
  final Color hoverColor;
  final Color textColor;

  @override
  State<HoverBtn> createState() => _HoverBtnState();
}

class _HoverBtnState extends State<HoverBtn> {
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final isActive = _isHovered || _isPressed;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapCancel: () => setState(() => _isPressed = false),
        onTapUp: (_) => setState(() => _isPressed = false),
        child: AnimatedScale(
          scale: _isPressed ? 0.98 : (_isHovered ? 1.02 : 1),
          duration: const Duration(milliseconds: 140),
          curve: Curves.easeOut,
          child: AnimatedContainer(
            width: widget.width,
            height: widget.height,
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            decoration: BoxDecoration(
              color: isActive ? widget.hoverColor : widget.backgroundColor,
              borderRadius: BorderRadius.circular(widget.borderRadius),
              boxShadow: [
                BoxShadow(
                  color: const Color(
                    0xFF9F6F70,
                  ).withValues(alpha: isActive ? 0.34 : 0.28),
                  blurRadius: isActive ? 13 : 10,
                  spreadRadius: isActive ? 1 : 0,
                  offset: Offset(0, isActive ? 5 : 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      widget.text,
                      maxLines: 1,
                      style: TextStyle(
                        color: widget.textColor,
                        fontSize: widget.fontSize,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Comfortaa',
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                if (widget.icon != null) ...[
                  Icon(widget.icon, color: widget.textColor, size: 24),
                  const SizedBox(width: 10),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
