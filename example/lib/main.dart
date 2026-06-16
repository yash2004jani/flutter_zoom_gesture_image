import 'package:flutter/material.dart';
import 'package:flutter_zoom_gesture_image/flutter_zoom_gesture_image.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Zoom Gesture Image Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const DemoHomePage(),
    );
  }
}

class DemoHomePage extends StatefulWidget {
  const DemoHomePage({super.key});

  @override
  State<DemoHomePage> createState() => _DemoHomePageState();
}

class _DemoHomePageState extends State<DemoHomePage> {
  final List<Map<String, String>> _images = [
    {
      'url': 'https://picsum.photos/id/10/800/600',
      'title': 'Nature',
    },
    {
      'url': 'https://picsum.photos/id/20/800/600',
      'title': 'Office',
    },
    {
      'url': 'https://picsum.photos/id/30/800/600',
      'title': 'Coffee',
    },
  ];

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Zoom Gesture Image Demo'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Testing: ${_images[_currentIndex]['title']}',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
          Expanded(
            child: Center(
              child: ZoomGestureImage(
                key: ValueKey(_images[_currentIndex]['url']),
                image: NetworkImage(_images[_currentIndex]['url']!),
                minScale: 1.0,
                maxScale: 5.0,
                doubleTapScale: 2.5,
                backgroundColor: Colors.black12,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _currentIndex = (_currentIndex - 1 + _images.length) % _images.length;
                    });
                  },
                  child: const Text('Previous'),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _currentIndex = (_currentIndex + 1) % _images.length;
                    });
                  },
                  child: const Text('Next'),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(bottom: 24.0),
            child: Text(
              'Try: Pinch to Zoom, Drag to Pan, Double Tap to Zoom',
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
          ),
        ],
      ),
    );
  }
}
