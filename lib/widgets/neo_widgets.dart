import 'package:flutter/material.dart';

import '../theme/neubrutal_theme.dart';

/// Box bergaya neubrutalism: outline hitam tebal + hard shadow tanpa blur.
class NeoBox extends StatelessWidget {
  final Widget child;
  final Color color;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final double borderWidth;
  final Offset shadowOffset;
  final VoidCallback? onTap;

  const NeoBox({
    super.key,
    required this.child,
    this.color = NeoColors.white,
    this.padding = const EdgeInsets.all(16),
    this.margin = EdgeInsets.zero,
    this.borderWidth = NeoTheme.borderWidth,
    this.shadowOffset = NeoTheme.shadowOffset,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isi = Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        border: Border.all(
          color: NeoColors.black,
          width: borderWidth,
        ),
        boxShadow: [
          BoxShadow(
            color: NeoColors.black,
            offset: shadowOffset,
            blurRadius: 0,
          ),
        ],
      ),
      child: child,
    );

    if (onTap == null) {
      return isi;
    }
    return GestureDetector(onTap: onTap, child: isi);
  }
}

/// Tombol bergaya neubrutalism: warna solid, outline hitam, hard shadow.
///
/// Saat ditekan, tombol bergeser mengikuti offset shadow (efek "press").
class NeoButton extends StatefulWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final Color color;
  final Color foregroundColor;
  final bool expanded;

  const NeoButton({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.color = NeoColors.yellow,
    this.foregroundColor = NeoColors.black,
    this.expanded = true,
  });

  @override
  State<NeoButton> createState() => _NeoButtonState();
}

class _NeoButtonState extends State<NeoButton> {
  bool _tertekan = false;

  @override
  Widget build(BuildContext context) {
    final aktif = widget.onPressed != null;
    final isi = AnimatedContainer(
      duration: const Duration(milliseconds: 60),
      transform: Matrix4.translationValues(
        _tertekan ? NeoTheme.shadowOffset.dx : 0,
        _tertekan ? NeoTheme.shadowOffset.dy : 0,
        0,
      ),
      decoration: BoxDecoration(
        color: aktif ? widget.color : NeoColors.grey,
        border: Border.all(
          color: NeoColors.black,
          width: NeoTheme.borderWidth,
        ),
        boxShadow: [
          BoxShadow(
            color: NeoColors.black,
            offset: _tertekan ? Offset.zero : NeoTheme.shadowOffset,
            blurRadius: 0,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          mainAxisSize: widget.expanded ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget.icon != null) ...[
              Icon(
                widget.icon,
                color: widget.foregroundColor,
                size: 22,
              ),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Text(
                widget.label,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: widget.foregroundColor,
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                  letterSpacing: 0.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );

    return GestureDetector(
      onTap: widget.onPressed,
      onTapDown: (_) => setState(() => _tertekan = true),
      onTapUp: (_) => setState(() => _tertekan = false),
      onTapCancel: () => setState(() => _tertekan = false),
      child: widget.expanded ? SizedBox(width: double.infinity, child: isi) : isi,
    );
  }
}

/// Judul bagian bergaya neubrutalism dengan garis bawah tebal.
class NeoSectionTitle extends StatelessWidget {
  final String text;
  final Color color;
  final Widget? trailing;

  const NeoSectionTitle({
    super.key,
    required this.text,
    this.color = NeoColors.black,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 6),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: NeoColors.black, width: 3),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              text,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.3,
                color: color,
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}
