import 'package:flutter/material.dart';

class ZoomTransformationHelper {
  static Matrix4 calculateEndMatrix({
    required Offset tapPosition,
    required double targetScale,
    required Matrix4 currentMatrix,
  }) {
    final Matrix4 endMatrix = Matrix4.identity();
    
    endMatrix.setTranslationRaw(
      -tapPosition.dx * (targetScale - 1),
      -tapPosition.dy * (targetScale - 1),
      0.0,
    );
    
    final Matrix4 scaleMatrix = Matrix4.diagonal3Values(targetScale, targetScale, 1.0);
    endMatrix.multiply(scaleMatrix);
    
    return endMatrix;
  }

  static double getTargetScale({
    required double currentScale,
    required double doubleTapScale,
  }) {
    return currentScale > 1.1 ? 1.0 : doubleTapScale;
  }
}
