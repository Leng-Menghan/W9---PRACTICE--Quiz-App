import 'package:flutter/material.dart';

class ResultLine extends StatelessWidget {
  final int earnedScore;
  final int totalScore;
  final bool isCurrently;
  const ResultLine({
    super.key,
    this.isCurrently = false,
    required this.earnedScore,
    required this.totalScore
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isCurrently ? Colors.yellow : null,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            isCurrently? Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text("Your currently score : ", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            ) : SizedBox(),
            Stack(
              alignment: Alignment.center,
              children: [
                LinearProgressIndicator(
                  value: (earnedScore/totalScore), 
                  backgroundColor: Colors.red,
                  color: Colors.green,
                  minHeight: 25,
                  borderRadius: BorderRadius.circular(20),
                ),
                Text("$earnedScore/$totalScore", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),)
              ],
            ),
          ],
        ),
      ),
    );
  }
}