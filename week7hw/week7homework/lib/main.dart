import 'package:flutter/material.dart';

class ScoreCard extends StatefulWidget {
  final String title;
  final int initialScore;
  final Color color;

  const ScoreCard({
    super.key,
    required this.title,
    required this.initialScore,
    required this.color,
  });

  @override
  State<ScoreCard> createState() => _ScoreCardState();
}

class _ScoreCardState extends State<ScoreCard> {
  late int _currentScore;
  final int _maxScore = 10;

  @override
  void initState() {
    super.initState();
    _currentScore = widget.initialScore;
  }

  void _decrement() {
    if (_currentScore > 0) {
      setState(() {
        _currentScore--;
      });
    }
  }

  void _increment() {
    if (_currentScore < _maxScore) {
      setState(() {
        _currentScore++;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double percentage = _currentScore / _maxScore;
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Text(
            widget.title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: _decrement,
                icon: Icon(Icons.remove, color: Colors.black),
              ),
              IconButton(
                onPressed: _increment,
                icon: Icon(Icons.add, color: Colors.black),
              ),
            ],
          ),
          const SizedBox(height: 10),

          Stack(
            children: [
              Container(
                height: 40,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              LayoutBuilder(
                builder: (context, constraints) {
                  return Container(
                    height: 40,
                    width: constraints.maxWidth * percentage,
                    decoration: BoxDecoration(
                      color: widget.color,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  );
                },
              ),
            ],
          ),
          
        ],
      ),
    );
  }
}

class ScoreBoardScreen extends StatelessWidget {
  const ScoreBoardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          children: [
            ScoreCard(
              title: "My score in Flutter",
              initialScore: 4,
              color: Color(0xFF3CAF43),
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false, // Why this line ? Can you explain it ?
      home: const ScoreBoardScreen(),
    ),
  );
}
