import 'package:calorie_tracker_flutter/services/user_model.dart';
import 'package:gradient_progress_bar/gradient_progress_bar.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final User user;
  final double caloriesConsumed;
  HomePage({required this.user, this.caloriesConsumed = 0, super.key});
  double get calorieGoal {
    if (user.gender == "Male") {
      return 10 * user.weight + 6.25 * user.height - 5 * user.age + 5;
    } else {
      return 10 * user.weight + 6.25 * user.height - 5 * user.age - 161;
    }
  }

  @override
  Widget build(BuildContext context) {
    double progress = caloriesConsumed / calorieGoal;
    List<Color> gradient = user.goal == "Lose"
        ? [Colors.green, Colors.orange, Colors.red]
        : (user.goal == "Gain"
              ? [Colors.red, Colors.orange, Colors.green]
              : [Colors.orange, Colors.green]);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Calories: $caloriesConsumed / $calorieGoal",
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: GradientProgressIndicator(gradient, progress),
        ),
      ],
    );
  }
}