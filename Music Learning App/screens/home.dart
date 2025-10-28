import 'package:flutter/material.dart';

class EqualizerScreen extends StatefulWidget {
  @override
  _EqualizerScreenState createState() => _EqualizerScreenState();
}

class _EqualizerScreenState extends State<EqualizerScreen> {
  double _bass = 0.5;
  double _treble = 0.5;
  double _mid = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Equalizer')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            _buildEQSlider('Bass', _bass, (value) => setState(() => _bass = value)),
            _buildEQSlider('Mid', _mid, (value) => setState(() => _mid = value)),
            _buildEQSlider('Treble', _treble, (value) => setState(() => _treble = value)),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {},
              child: Text('Reset to Default'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEQSlider(String label, double value, Function(double) onChanged) {
    return Column(
      children: [
        Text(label, style: TextStyle(fontSize: 16)),
        Slider(
          value: value,
          onChanged: onChanged,
        ),
],);
}
}