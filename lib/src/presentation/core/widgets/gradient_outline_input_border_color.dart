import 'package:flutter/material.dart';

class GradientOutlineInputBorder extends InputBorder {
  final Gradient gradient;
  final double width;
  final BorderRadius borderRadius;

  const GradientOutlineInputBorder({
    required this.gradient,
    this.width = 1.0,
    this.borderRadius = const BorderRadius.all(Radius.circular(12)),
  }) : super(borderSide: const BorderSide(color: Colors.transparent));

  @override
  void paint(
    Canvas canvas,
    Rect rect, {
    double? gapStart,
    double gapExtent = 0.0,
    double gapPercentage = 0.0,
    TextDirection? textDirection,
  }) {
    final Paint paint = Paint()
      ..shader = gradient.createShader(rect)
      ..strokeWidth = width
      ..style = PaintingStyle.stroke;

    final RRect rrect = RRect.fromRectAndRadius(rect, borderRadius.topLeft);
    canvas.drawRRect(rrect, paint);
  }

  @override
  InputBorder copyWith({
    BorderSide? borderSide,
    Gradient? gradient,
    double? width,
    BorderRadius? borderRadius,
  }) {
    return GradientOutlineInputBorder(
      gradient: gradient ?? this.gradient,
      width: width ?? this.width,
      borderRadius: borderRadius ?? this.borderRadius,
    );
  }

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.all(width);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    return Path()..addRRect(
      RRect.fromRectAndRadius(rect, borderRadius.topLeft).deflate(width),
    );
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    return Path()
      ..addRRect(RRect.fromRectAndRadius(rect, borderRadius.topLeft));
  }

  @override
  bool get isOutline => true;

  @override
  ShapeBorder scale(double t) {
    return GradientOutlineInputBorder(
      gradient: gradient,
      width: width * t,
      borderRadius: borderRadius * t,
    );
  }
}
