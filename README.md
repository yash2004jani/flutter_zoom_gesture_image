# Zoom & Gesture Image
A powerful and easy-to-use Flutter package that provides a smooth, interactive image viewing experience with support for pinch-to-zoom, panning, and double-tap to zoom.

Easily implement a professional zoomable image UI with support for:

- **Pinch-to-Zoom**: Smooth zooming using standard gestures.
- **Panning**: Drag and move the image naturally when zoomed in.
- **Double-Tap to Zoom**: Quickly zoom in to a specific spot or reset to the original size.
- **Flexible Providers**: Works seamlessly with any `ImageProvider` (Network, Asset, File, etc.).
- **Modular Design**: Optimized for performance and clean architecture.

## Features
✅ **Pinch-to-Zoom**: Intuitive multi-touch scaling. ✅ **Panning**: Smooth drag-to-pan functionality. ✅ **Double-Tap**: Smart zoom-in and reset logic. ✅ **Customizable**: Control zoom levels, animation duration, and background color. ✅ **Lightweight**: Built on top of `InteractiveViewer` for native performance.

## Preview
![gesture .gif](asset/gesture%20.gif)

## Installation
Add the package to your `pubspec.yaml`:

```yaml
dependencies:
  flutter_zoom_gesture_image:
    path: https://github.com/Excelsior-Technologies-Community/flutter_zoom_gesture_image/tree/stagies
```

## Import
```dart
import 'package:flutter_zoom_gesture_image/flutter_zoom_gesture_image.dart';
```

## Basic Usage
### Default Zoom Image
```dart
ZoomGestureImage(
  image: NetworkImage('https://picsum.photos/800/600'),
)
```

### Customized Zoom Levels
```dart
ZoomGestureImage(
  image: AssetImage('assets/photo.jpg'),
  minScale: 1.0,
  maxScale: 5.0,
  doubleTapScale: 2.5,
  animationDuration: Duration(milliseconds: 500),
)
```

## Full Example
```dart
import 'package:flutter/material.dart';
import 'package:flutter_zoom_gesture_image/flutter_zoom_gesture_image.dart';

class MyZoomPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Zoom Image Demo')),
      body: Center(
        child: ZoomGestureImage(
          image: NetworkImage('https://picsum.photos/800/600'),
          backgroundColor: Colors.black12,
        ),
      ),
    );
  }
}
```

## Available Parameters
| Parameter | Type | Description |
|-----------|------|-------------|
| `image` | `ImageProvider` | The image to display (required). |
| `minScale` | `double` | Minimum zoom level (default: 1.0). |
| `maxScale` | `double` | Maximum zoom level (default: 4.0). |
| `doubleTapScale` | `double` | Scale level when double-tapped (default: 2.0). |
| `animationDuration`| `Duration` | Duration of zoom animations (default: 300ms). |
| `fit` | `BoxFit` | How the image fits the container (default: contain). |
| `alignment` | `Alignment` | Alignment of the image (default: center). |
| `backgroundColor` | `Color?` | Background color of the viewer. |

## Package Structure
```
lib/
├── flutter_zoom_gesture_image.dart
└── src/
    ├── zoom_gesture_image.dart
    └── zoom_transformation_helper.dart
```

## License
MIT License

Copyright (c) 2026 Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
