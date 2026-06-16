import 'package:flutter/material.dart';
import 'zoom_transformation_helper.dart';

class ZoomGestureImage extends StatefulWidget {
  final ImageProvider image;
  final double minScale;
  final double maxScale;
  final double doubleTapScale;
  final Duration animationDuration;
  final BoxFit fit;
  final Alignment alignment;
  final Color? backgroundColor;

  const ZoomGestureImage({
    super.key,
    required this.image,
    this.minScale = 1.0,
    this.maxScale = 4.0,
    this.doubleTapScale = 2.0,
    this.animationDuration = const Duration(milliseconds: 300),
    this.fit = BoxFit.contain,
    this.alignment = Alignment.center,
    this.backgroundColor,
  });

  @override
  State<ZoomGestureImage> createState() => _ZoomGestureImageState();
}

class _ZoomGestureImageState extends State<ZoomGestureImage>
    with SingleTickerProviderStateMixin {
  late TransformationController _transformationController;
  late AnimationController _animationController;
  Animation<Matrix4>? _animation;

  @override
  void initState() {
    super.initState();
    _transformationController = TransformationController();
    _animationController = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    )..addListener(() {
        _transformationController.value = _animation!.value;
      });
  }

  @override
  void dispose() {
    _transformationController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _handleDoubleTapDown(TapDownDetails details) {
    _animationController.stop();

    final double currentScale = _transformationController.value.getMaxScaleOnAxis();
    final double targetScale = ZoomTransformationHelper.getTargetScale(
      currentScale: currentScale,
      doubleTapScale: widget.doubleTapScale,
    );

    final Matrix4 endMatrix = ZoomTransformationHelper.calculateEndMatrix(
      tapPosition: details.localPosition,
      targetScale: targetScale,
      currentMatrix: _transformationController.value,
    );

    _animation = Matrix4Tween(
      begin: _transformationController.value,
      end: endMatrix,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _animationController.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: widget.backgroundColor,
      child: GestureDetector(
        onDoubleTapDown: _handleDoubleTapDown,
        onDoubleTap: () {},
        child: InteractiveViewer(
          transformationController: _transformationController,
          minScale: widget.minScale,
          maxScale: widget.maxScale,
          child: Image(
            image: widget.image,
            fit: widget.fit,
            alignment: widget.alignment,
          ),
        ),
      ),
    );
  }
}
