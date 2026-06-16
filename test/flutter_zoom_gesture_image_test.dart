import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_zoom_gesture_image/flutter_zoom_gesture_image.dart';

void main() {
  testWidgets('ZoomGestureImage renders correctly', (WidgetTester tester) async {
    const imageProvider = NetworkImage('https://example.com/image.png');
    
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ZoomGestureImage(
            image: imageProvider,
          ),
        ),
      ),
    );

    expect(find.byType(ZoomGestureImage), findsOneWidget);
    expect(find.byType(InteractiveViewer), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
  });

  testWidgets('Double tap triggers zoom animation', (WidgetTester tester) async {
    const imageProvider = NetworkImage('https://example.com/image.png');
    
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ZoomGestureImage(
            image: imageProvider,
            doubleTapScale: 2.0,
          ),
        ),
      ),
    );

    final interactiveViewerFinder = find.byType(InteractiveViewer);
    final InteractiveViewer viewer = tester.widget(interactiveViewerFinder);
    final controller = viewer.transformationController!;

    expect(controller.value.getMaxScaleOnAxis(), 1.0);

    // Perform double tap
    await tester.tap(find.byType(ZoomGestureImage));
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tap(find.byType(ZoomGestureImage));
    
    // Pump animation
    await tester.pumpAndSettle();

    expect(controller.value.getMaxScaleOnAxis(), 2.0);

    // Double tap again to reset
    await tester.tap(find.byType(ZoomGestureImage));
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tap(find.byType(ZoomGestureImage));
    await tester.pumpAndSettle();

    expect(controller.value.getMaxScaleOnAxis(), 1.0);
  });
}
