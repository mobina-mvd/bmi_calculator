import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  double bmi = 0.00;

  void _calc() {
    FocusScope.of(context).unfocus();
    if (_heightController.text.isNotEmpty &&
        _weightController.text.isNotEmpty) {
      final height = double.parse(_heightController.text) / 100;
      final weight = double.parse(_weightController.text);
      bmi = weight / (height * height);
      setState(() {});
    }
  }

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text(
          'BMI Calculator',
          style: TextStyle(color: Colors.yellow.shade100),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 32,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _heightController,
                              textAlign: TextAlign.center,
                              cursorHeight: 32,
                              minLines: 1,
                              maxLines: 1,
                              style: const TextStyle(fontSize: 32),
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              cursorColor: Colors.yellow.shade200,
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                ),

                                hintText: 'Height',
                                contentPadding: EdgeInsets.all(0),
                                hintStyle: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ),

                          Expanded(
                            child: TextFormField(
                              controller: _weightController,
                              textAlign: TextAlign.center,
                              cursorHeight: 32,
                              minLines: 1,
                              maxLines: 1,
                              cursorColor: Colors.yellow.shade200,
                              style: const TextStyle(fontSize: 32),

                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                ),

                                hintText: 'Weight',
                                contentPadding: EdgeInsets.all(0),
                                hintStyle: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    TextButton(
                      onPressed: _calc,
                      style: TextButton.styleFrom(
                        splashFactory: NoSplash.splashFactory,
                      ),
                      child: Text(
                        'Calculate',
                        style: TextStyle(
                          color: Colors.yellow.shade300,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Text(
                        bmi.toStringAsFixed(2),
                        style: const TextStyle(
                          fontSize: 58,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Column(
              children: [
                _yellowContainer(
                  alignment: Alignment.centerRight,
                  width: 110,
                  edge: RoundedEdge.left,
                ),
                _yellowContainer(
                  alignment: Alignment.centerRight,
                  width: 70,
                  edge: RoundedEdge.left,
                ),
                _yellowContainer(
                  alignment: Alignment.centerRight,
                  width: 140,
                  edge: RoundedEdge.left,
                ),
                _yellowContainer(
                  alignment: Alignment.centerLeft,
                  width: 90,
                  edge: RoundedEdge.right,
                ),
                _yellowContainer(
                  alignment: Alignment.centerLeft,
                  width: 60,
                  edge: RoundedEdge.right,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _yellowContainer({
    required double width,
    required Alignment alignment,
    required RoundedEdge edge,
  }) {
    return Align(
      alignment: alignment,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 12),
        width: width,
        height: 30,
        decoration: BoxDecoration(
          color: Colors.yellow,
          borderRadius: edge.radius,
        ),
      ),
    );
  }
}

enum RoundedEdge { left, right }

extension RoundedEdgeX on RoundedEdge {
  BorderRadius get radius {
    switch (this) {
      case RoundedEdge.left:
        return const BorderRadius.only(
          topLeft: Radius.circular(20),
          bottomLeft: Radius.circular(20),
        );
      case RoundedEdge.right:
        return const BorderRadius.only(
          topRight: Radius.circular(20),
          bottomRight: Radius.circular(20),
        );
    }
  }
}
