import 'package:flutter/material.dart';

class CircularProgressBarDemo extends StatefulWidget {
  const CircularProgressBarDemo({super.key});

  @override
  _CircularProgressBarDemoState createState() =>
      _CircularProgressBarDemoState();
}

class _CircularProgressBarDemoState extends State<CircularProgressBarDemo> {
  double _progress = 0.0; // range: 0.0 to 1.0

  void _incrementProgress() {
    setState(() {
      if (_progress < 1.0) {
        _progress += 0.2;
        if (_progress > 1.0) _progress = 1.0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Circular Progress Example")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  height: 100,
                  width: 100,
                  child: CircularProgressIndicator(
                    value: _progress,
                    strokeWidth: 8,
                    backgroundColor: Colors.grey[300],
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(Colors.blue),
                  ),
                ),
                Text("${(_progress * 100).round()}%"),
              ],
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _incrementProgress,
              child: const Text("Next"),
            ),
          ],
        ),
      ),
    );
  }
}
