import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fitness Tracker',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.green),
      home: MainScreen(),
    );
  }
}

// ===================== MAIN SCREEN =====================
class MainScreen extends StatefulWidget {
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentTab = 0;

  final List<Widget> _screens = [
    DashboardScreen(),
    WorkoutScreen(),
    BMIScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentTab],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentTab,
        onTap: (index) => setState(() => _currentTab = index),
        selectedItemColor: Colors.green,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.fitness_center), label: 'Workout'),
          BottomNavigationBarItem(icon: Icon(Icons.monitor_weight), label: 'BMI'),
        ],
      ),
    );
  }
}

// ===================== DASHBOARD SCREEN =====================
class DashboardScreen extends StatefulWidget {
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int steps = 6500;
  int calories = 320;
  int water = 4;
  int sleepHours = 7;

  final List<double> weeklySteps = [4000, 7500, 5000, 8000, 6500, 9000, 6500];
  final List<String> days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Good Morning! 💪', style: TextStyle(color: Colors.grey, fontSize: 14)),
                      Text('Hamza Bhai', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  CircleAvatar(
                    backgroundColor: Colors.green,
                    radius: 24,
                    child: Text('H', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),

              SizedBox(height: 20),

              // Stats Cards
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.4,
                children: [
                  _statCard('Steps', '$steps', Icons.directions_walk, Colors.blue, '${(steps / 10000 * 100).round()}%'),
                  _statCard('Calories', '$calories kcal', Icons.local_fire_department, Colors.orange, 'burned'),
                  _statCard('Water', '$water glasses', Icons.water_drop, Colors.cyan, 'of 8 glasses'),
                  _statCard('Sleep', '$sleepHours hrs', Icons.bedtime, Colors.purple, 'last night'),
                ],
              ),

              SizedBox(height: 20),

              // Steps Progress
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Daily Steps Goal', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    SizedBox(height: 4),
                    Text('$steps / 10,000 steps', style: TextStyle(color: Colors.grey)),
                    SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: steps / 10000,
                        minHeight: 12,
                        backgroundColor: Colors.grey.shade200,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
                      ),
                    ),
                    SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () => setState(() => steps += 500),
                          icon: Icon(Icons.add, size: 16),
                          label: Text('+500 Steps'),
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
                        ),
                        ElevatedButton.icon(
                          onPressed: () => setState(() => water = (water + 1).clamp(0, 8)),
                          icon: Icon(Icons.water_drop, size: 16),
                          label: Text('+1 Water'),
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.cyan, foregroundColor: Colors.white),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              // Weekly Chart
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Weekly Steps', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    SizedBox(height: 20),
                    SizedBox(
                      height: 180,
                      child: BarChart(
                        BarChartData(
                          alignment: BarChartAlignment.spaceAround,
                          maxY: 10000,
                          barTouchData: BarTouchData(enabled: false),
                          titlesData: FlTitlesData(
                            leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                getTitlesWidget: (value, meta) {
                                  return Text(days[value.toInt()], style: TextStyle(fontSize: 11, color: Colors.grey));
                                },
                              ),
                            ),
                          ),
                          gridData: FlGridData(show: false),
                          borderData: FlBorderData(show: false),
                          barGroups: weeklySteps.asMap().entries.map((entry) {
                            return BarChartGroupData(
                              x: entry.key,
                              barRods: [
                                BarChartRodData(
                                  toY: entry.value,
                                  color: entry.key == 6 ? Colors.green : Colors.green.shade200,
                                  width: 22,
                                  borderRadius: BorderRadius.vertical(top: Radius.circular(6)),
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              // Calories Burned
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [Colors.orange.shade400, Colors.deepOrange]),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Calories Burned Today 🔥', style: TextStyle(color: Colors.white70, fontSize: 13)),
                        SizedBox(height: 4),
                        Text('$calories kcal', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                        SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () => setState(() => calories += 50),
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.orange),
                          child: Text('+50 kcal'),
                        ),
                      ],
                    ),
                    Text('🔥', style: TextStyle(fontSize: 60)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statCard(String title, String value, IconData icon, Color color, String subtitle) {
    return Container(
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          Spacer(),
          Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Text(subtitle, style: TextStyle(color: Colors.grey, fontSize: 11)),
          Text(title, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}

// ===================== WORKOUT SCREEN =====================
class WorkoutScreen extends StatefulWidget {
  @override
  State<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen> {
  final List<Map<String, dynamic>> workouts = [
    {'name': 'Push Ups', 'sets': 3, 'reps': 15, 'icon': '💪', 'done': false},
    {'name': 'Squats', 'sets': 4, 'reps': 20, 'icon': '🦵', 'done': false},
    {'name': 'Running', 'sets': 1, 'reps': 30, 'icon': '🏃', 'done': false},
    {'name': 'Pull Ups', 'sets': 3, 'reps': 10, 'icon': '🏋️', 'done': false},
    {'name': 'Plank', 'sets': 3, 'reps': 60, 'icon': '🧘', 'done': false},
  ];

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _setsController = TextEditingController();
  final TextEditingController _repsController = TextEditingController();

  void _addWorkout() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Naya Workout Add Karo 💪'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _nameController, decoration: InputDecoration(labelText: 'Exercise Name')),
            TextField(controller: _setsController, decoration: InputDecoration(labelText: 'Sets'), keyboardType: TextInputType.number),
            TextField(controller: _repsController, decoration: InputDecoration(labelText: 'Reps/Seconds'), keyboardType: TextInputType.number),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (_nameController.text.isNotEmpty) {
                setState(() {
                  workouts.add({
                    'name': _nameController.text,
                    'sets': int.tryParse(_setsController.text) ?? 3,
                    'reps': int.tryParse(_repsController.text) ?? 10,
                    'icon': '💪',
                    'done': false,
                  });
                });
                _nameController.clear();
                _setsController.clear();
                _repsController.clear();
                Navigator.pop(context);
              }
            },
            child: Text('Add Karo'),
          ),
        ],
      ),
    );
  }

  int get completedCount => workouts.where((w) => w['done'] == true).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text('Workout Log 🏋️', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addWorkout,
        backgroundColor: Colors.green,
        child: Icon(Icons.add, color: Colors.white),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Progress
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [Colors.green.shade400, Colors.green.shade700]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Aaj ka Progress', style: TextStyle(color: Colors.white70)),
                      SizedBox(height: 4),
                      Text('$completedCount / ${workouts.length} Done ✅',
                          style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  CircularProgressIndicator(
                    value: workouts.isEmpty ? 0 : completedCount / workouts.length,
                    backgroundColor: Colors.white30,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    strokeWidth: 6,
                  ),
                ],
              ),
            ),

            SizedBox(height: 16),

            // Workout List
            Expanded(
              child: ListView.builder(
                itemCount: workouts.length,
                itemBuilder: (context, index) {
                  final workout = workouts[index];
                  return Container(
                    margin: EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: workout['done'] ? Colors.green.shade50 : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
                      border: Border.all(
                        color: workout['done'] ? Colors.green : Colors.transparent,
                      ),
                    ),
                    child: ListTile(
                      leading: Text(workout['icon'], style: TextStyle(fontSize: 32)),
                      title: Text(workout['name'],
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            decoration: workout['done'] ? TextDecoration.lineThrough : null,
                          )),
                      subtitle: Text('${workout['sets']} sets × ${workout['reps']} reps'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Checkbox(
                            value: workout['done'],
                            activeColor: Colors.green,
                            onChanged: (val) => setState(() => workout['done'] = val),
                          ),
                          IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: () => setState(() => workouts.removeAt(index)),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===================== BMI SCREEN =====================
class BMIScreen extends StatefulWidget {
  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  double height = 170;
  double weight = 70;
  double bmi = 0;
  String bmiCategory = '';
  Color bmiColor = Colors.green;

  void calculateBMI() {
    final h = height / 100;
    setState(() {
      bmi = weight / (h * h);
      if (bmi < 18.5) {
        bmiCategory = 'Underweight 😟';
        bmiColor = Colors.blue;
      } else if (bmi < 25) {
        bmiCategory = 'Normal ✅';
        bmiColor = Colors.green;
      } else if (bmi < 30) {
        bmiCategory = 'Overweight ⚠️';
        bmiColor = Colors.orange;
      } else {
        bmiCategory = 'Obese ❗';
        bmiColor = Colors.red;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text('BMI Calculator ⚖️', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Height Slider
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Height', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('${height.round()}', style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.green)),
                      Text(' cm', style: TextStyle(fontSize: 20, color: Colors.grey)),
                    ],
                  ),
                  Slider(
                    value: height,
                    min: 100,
                    max: 220,
                    activeColor: Colors.green,
                    onChanged: (val) => setState(() => height = val),
                  ),
                ],
              ),
            ),

            SizedBox(height: 16),

            // Weight
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Weight', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('${weight.round()}', style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.green)),
                      Text(' kg', style: TextStyle(fontSize: 20, color: Colors.grey)),
                    ],
                  ),
                  Slider(
                    value: weight,
                    min: 30,
                    max: 200,
                    activeColor: Colors.green,
                    onChanged: (val) => setState(() => weight = val),
                  ),
                ],
              ),
            ),

            SizedBox(height: 16),

            // Calculate Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: calculateBMI,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text('BMI Calculate Karo', style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),

            SizedBox(height: 16),

            // BMI Result
            if (bmi > 0)
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: bmiColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: bmiColor),
                ),
                child: Column(
                  children: [
                    Text('Tera BMI', style: TextStyle(color: Colors.grey, fontSize: 14)),
                    SizedBox(height: 8),
                    Text(bmi.toStringAsFixed(1),
                        style: TextStyle(fontSize: 64, fontWeight: FontWeight.bold, color: bmiColor)),
                    Text(bmiCategory, style: TextStyle(fontSize: 22, color: bmiColor, fontWeight: FontWeight.bold)),
                    SizedBox(height: 12),
                    Text(
                      bmi < 18.5
                          ? 'Thoda aur khao bhai! Healthy weight gain karo.'
                          : bmi < 25
                              ? 'Bhai ekdum fit ho! Keep it up! 🎉'
                              : bmi < 30
                                  ? 'Thodi exercise badhao aur diet watch karo!'
                                  : 'Doctor se mil lo aur lifestyle change karo!',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}