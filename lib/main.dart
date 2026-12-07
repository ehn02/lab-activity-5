import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green.shade800),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green.shade800,
            foregroundColor: Colors.white,
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.green.shade800,
            side: BorderSide(color: Colors.green.shade800, width: 1.5),
          ),
        ),
      ),
      home: const StudentDashboard(),
    );
  }
}

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});
  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  int points = 0;
  bool isExpanded = false;
  bool isBlue = false;
  bool isDarkMode = false;
  String studentName = "Erin Hannah";
  String studentStatus = "Beginner";
  // PART A: Points functions using setState()
  void addPoints() {
    setState(() {
      points += 10;
    });
  }

  void subtractPoints() {
    setState(() {
      if (points >= 10) {
        points -= 10;
      }
    });
  }

  void resetPoints() {
    setState(() {
      points = 0;
    });
  }

  // PART B: Gesture detection handlers
  void toggleCardColor() {
    setState(() {
      isBlue = !isBlue;
    });
  }

  void showGestureSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Great Job! Keep Learning!"),
        duration: Duration(seconds: 2),
      ),
    );
  }

  // PART C: Animation toggle function
  void animateCard() {
    setState(() {
      isExpanded = !isExpanded;
    });
  }

  // PART D: Dynamic status & personalized message functions
  void changeStatus() {
    setState(() {
      if (studentStatus == "Beginner") {
        studentStatus = "Active Learner";
      } else if (studentStatus == "Active Learner") {
        studentStatus = "Outstanding Student";
      } else {
        studentStatus = "Beginner";
      }
    });
  }

  void showPersonalizedMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Hello, $studentName! Status: $studentStatus | Points: $points",
        ),
        backgroundColor: Colors.green.shade900,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // BONUS: Dynamic greeting based on studentStatus
  String getStatusGreeting() {
    if (studentStatus == "Beginner") {
      return "Great start! Keep building your momentum.";
    } else if (studentStatus == "Active Learner") {
      return "Nice progress! You are doing well.";
    } else {
      return "Amazing achievement! Keep leading by example.";
    }
  }

  Color getStatusColor() {
    if (studentStatus == "Beginner") {
      return Colors.green.shade700;
    } else if (studentStatus == "Active Learner") {
      return Colors.teal.shade700;
    } else {
      return Colors.green.shade900;
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = isDarkMode
        ? Colors.grey.shade900
        : Colors.grey.shade100;
    final Color textColor = isDarkMode ? Colors.white : Colors.black87;
    final Color subTextColor = isDarkMode
        ? Colors.grey.shade300
        : Colors.black54;
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text("Student Dashboard"),
        backgroundColor: Colors.green.shade800,
        foregroundColor: Colors.white,
        actions: [
          // BONUS: Dark / Light mode toggle
          Row(
            children: [
              Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode),
              Switch(
                value: isDarkMode,
                activeTrackColor: Colors.green.shade900,
                inactiveTrackColor: Colors.green.shade700,
                onChanged: (value) {
                  setState(() {
                    isDarkMode = value;
                  });
                },
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // BONUS: Profile picture using CircleAvatar & Icon
              CircleAvatar(
                radius: 42,
                backgroundColor: Colors.green.shade800,
                child: const Icon(Icons.school, size: 48, color: Colors.white),
              ),
              const SizedBox(height: 12),
              Text(
                "Welcome, $studentName!",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              // BONUS: Greeting that changes depending on studentStatus
              Text(
                getStatusGreeting(),
                style: TextStyle(
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                  color: subTextColor,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              // PART D: Display student status
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: getStatusColor(),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "Status: $studentStatus",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // PART A: Activity points counter
              Text(
                "Activity Points: $points",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 8),
              // BONUS: Progress bar based on activity points (target: 100 pts)
              SizedBox(
                width: 260,
                child: Column(
                  children: [
                    LinearProgressIndicator(
                      value: (points / 100).clamp(0.0, 1.0),
                      minHeight: 10,
                      color: Colors.green.shade800,
                      backgroundColor: isDarkMode
                          ? Colors.grey.shade700
                          : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Goal Progress: ${points.clamp(0, 100)} / 100 pts",
                      style: TextStyle(fontSize: 12, color: subTextColor),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              // PART A: Add Points, Subtract Points, and Reset buttons
              Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: addPoints,
                    child: const Text("Add Points"),
                  ),
                  ElevatedButton(
                    onPressed: subtractPoints,
                    child: const Text("Subtract Points"),
                  ),
                  OutlinedButton(
                    onPressed: resetPoints,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: isDarkMode
                          ? Colors.green.shade400
                          : Colors.green.shade800,
                      side: BorderSide(
                        color: isDarkMode
                            ? Colors.green.shade400
                            : Colors.green.shade800,
                        width: 1.5,
                      ),
                    ),
                    child: const Text("Reset"),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // PART B: GestureDetector interactive profile card
              GestureDetector(
                onTap: toggleCardColor,
                onLongPress: showGestureSnackBar,
                child: Container(
                  width: double.infinity,
                  constraints: const BoxConstraints(maxWidth: 340),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: isBlue
                        ? Colors.teal.shade800
                        : Colors.green.shade800,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isBlue
                          ? Colors.teal.shade900
                          : Colors.green.shade900,
                      width: 2,
                    ),
                  ),
                  child: Column(
                    children: [
                      const Icon(Icons.person, size: 36, color: Colors.white),
                      const SizedBox(height: 8),
                      Text(
                        "Student Profile Card: $studentName",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Current Card Theme: ${isBlue ? 'Deep Teal-Green' : 'Forest Green'}",
                        style: const TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        "Tap or Long Press Me!",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // PART C: AnimatedContainer + Animate Card button
              AnimatedContainer(
                duration: const Duration(seconds: 1),
                width: isExpanded ? 250 : 150,
                height: isExpanded ? 180 : 100,
                decoration: BoxDecoration(
                  color: isExpanded
                      ? Colors.green.shade900
                      : Colors.green.shade700,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Center(
                  child: Text(
                    "My Animated Card",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: animateCard,
                child: const Text("Animate Card"),
              ),
              const SizedBox(height: 20),
              // PART D: Change Status and Show Message buttons
              Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: changeStatus,
                    child: const Text("Change Status"),
                  ),
                  ElevatedButton(
                    onPressed: showPersonalizedMessage,
                    child: const Text("Show Message"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
