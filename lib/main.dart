import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grades',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // Hebrew UI: lay everything out right-to-left.
      builder: (context, child) =>
          Directionality(textDirection: TextDirection.rtl, child: child!),
      home: const GradesPage(),
    );
  }
}

class Student {
  Student(this.name, this.grade);

  final String name;
  int grade;
}

class GradesPage extends StatefulWidget {
  const GradesPage({super.key});

  @override
  State<GradesPage> createState() => _GradesPageState();
}

class _GradesPageState extends State<GradesPage> {
  static const passingGrade = 55;

  final List<Student> _students = [
    Student('נועה', 92),
    Student('דנה', 71),
    Student('יוסף', 54),
    Student('עומר', 48),
  ];

  bool _sortByGrade = false;

  double get _average => _students.isEmpty
      ? 0
      : _students.map((s) => s.grade).reduce((a, b) => a + b) /
          _students.length;

  List<Student> get _visibleStudents {
    if (!_sortByGrade) return _students;
    return [..._students]..sort((a, b) => b.grade.compareTo(a.grade));
  }

  void _changeGrade(Student student, int delta) {
    setState(() {
      student.grade = (student.grade + delta).clamp(0, 100);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ממוצע: ${_average.toStringAsFixed(1)}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sort),
            tooltip: _sortByGrade ? 'סדר מקורי' : 'מיין לפי ציון',
            isSelected: _sortByGrade,
            onPressed: () => setState(() => _sortByGrade = !_sortByGrade),
          ),
        ],
      ),
      body: ListView(
        children: [
          for (final student in _visibleStudents)
            ListTile(
              leading: student.grade >= passingGrade
                  ? const Icon(Icons.check_circle, color: Colors.green)
                  : const Icon(Icons.cancel, color: Colors.red),
              title: Text(student.name),
              subtitle: Text('ציון: ${student.grade}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove),
                    onPressed: () => _changeGrade(student, -1),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () => _changeGrade(student, 1),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
