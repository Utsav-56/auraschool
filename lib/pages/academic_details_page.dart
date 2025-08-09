import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:animate_do/animate_do.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:auraschool/app_configs/consts.dart';
import 'package:auraschool/ui/components/app_bar.dart';
import 'package:auraschool/ui/components/bottom_navigation_menu.dart';
import 'package:auraschool/ui/components/drawer.dart';

class AcademicDetailsPage extends StatefulWidget {
  const AcademicDetailsPage({super.key});

  @override
  State<AcademicDetailsPage> createState() => _AcademicDetailsPageState();
}

class _AcademicDetailsPageState extends State<AcademicDetailsPage>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  int selectedYearIndex = 0;

  // Dummy academic data
  final List<AcademicYear> academicYears = [
    AcademicYear(
      year: '2082/2083',
      className: 'BCA 4TH SEMESTER',
      rollNo: '33',
      section: 'A',
      scholarship: 'None',
      primaryContact: 'Father',
      gpa: 3.8,
      attendance: 92.5,
      subjects: [
        Subject('Data Structures', 85, 4),
        Subject('Database Management', 78, 3),
        Subject('Web Development', 92, 4),
        Subject('Software Engineering', 88, 4),
        Subject('Mathematics', 75, 3),
      ],
    ),
    AcademicYear(
      year: '2081/2082',
      className: 'BCA 2ND SEMESTER',
      rollNo: '33',
      section: 'A',
      scholarship: 'None',
      primaryContact: 'Father',
      gpa: 3.6,
      attendance: 89.0,
      subjects: [
        Subject('Programming in C', 82, 4),
        Subject('Digital Logic', 76, 3),
        Subject('Statistics', 88, 4),
        Subject('English', 90, 4),
        Subject('Nepali', 79, 3),
      ],
    ),
    AcademicYear(
      year: '2081/2082',
      className: 'BCA 3RD SEMESTER',
      rollNo: '33',
      section: 'A',
      scholarship: 'None',
      primaryContact: 'Father',
      gpa: 3.7,
      attendance: 91.2,
      subjects: [
        Subject('Object Oriented Programming', 87, 4),
        Subject('Data Structures', 83, 4),
        Subject('Computer Graphics', 89, 4),
        Subject('Numerical Methods', 74, 3),
        Subject('Discrete Mathematics', 81, 4),
      ],
    ),
    AcademicYear(
      year: '2080/2081',
      className: 'BCA 1ST SEMESTER',
      rollNo: '33',
      section: 'A',
      scholarship: 'Partial',
      primaryContact: 'Father',
      gpa: 3.5,
      attendance: 87.8,
      subjects: [
        Subject('Computer Fundamentals', 80, 4),
        Subject('Programming Logic', 85, 4),
        Subject('Mathematics I', 72, 3),
        Subject('English', 88, 4),
        Subject('Physics', 76, 3),
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(),
      body: FadeInUp(
        duration: const Duration(milliseconds: 500),
        child: Column(
          children: [
            _buildHeader(),
            _buildYearSelector(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildAcademicInfoCard(),
                    _buildPerformanceChart(),
                    _buildSubjectsGrid(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MyBottomNavBar(),
      drawer: MyAppDrawer(),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.deepPurple.withOpacity(0.8),
            Colors.purple.withOpacity(0.9),
          ],
        ),
      ),
      child: Row(
        children: [
          FadeInLeft(
            child: const FaIcon(
              FontAwesomeIcons.graduationCap,
              color: WHITE_COLOR,
              size: 28,
            ),
          ),
          const SizedBox(width: 12),
          FadeInRight(
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Academic Details',
                  style: TextStyle(
                    color: WHITE_COLOR,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Academic Progress & Performance',
                  style: TextStyle(color: WHITE_COLOR, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildYearSelector() {
    return Container(
      height: 60,
      margin: const EdgeInsets.all(8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: academicYears.length,
        itemBuilder: (context, index) {
          final isSelected = index == selectedYearIndex;
          return SlideInDown(
            delay: Duration(milliseconds: 100 * index),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedYearIndex = index;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.deepPurple : WHITE_COLOR,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? Colors.deepPurple : Colors.grey[300]!,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: Colors.deepPurple.withOpacity(0.3),
                            spreadRadius: 2,
                            blurRadius: 4,
                          ),
                        ]
                      : null,
                ),
                child: Center(
                  child: Text(
                    academicYears[index].year,
                    style: TextStyle(
                      color: isSelected ? WHITE_COLOR : Colors.grey[700],
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAcademicInfoCard() {
    final currentYear = academicYears[selectedYearIndex];

    return FadeInUp(
      duration: const Duration(milliseconds: 600),
      child: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: WHITE_COLOR,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildInfoItem(
                  'Year',
                  currentYear.year,
                  FontAwesomeIcons.calendar,
                ),
                _buildInfoItem(
                  'Roll No.',
                  currentYear.rollNo,
                  FontAwesomeIcons.idCard,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildInfoItem(
                  'Class',
                  currentYear.className,
                  FontAwesomeIcons.school,
                ),
                _buildInfoItem(
                  'Scholarship',
                  currentYear.scholarship,
                  FontAwesomeIcons.award,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildInfoItem(
                  'Section',
                  currentYear.section,
                  FontAwesomeIcons.users,
                ),
                _buildInfoItem(
                  'Primary Contact',
                  currentYear.primaryContact,
                  FontAwesomeIcons.phone,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                FaIcon(icon, size: 14, color: Colors.deepPurple),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPerformanceChart() {
    final currentYear = academicYears[selectedYearIndex];

    return SlideInUp(
      duration: const Duration(milliseconds: 700),
      child: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: WHITE_COLOR,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Performance Overview',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: _buildMetricCard(
                    'GPA',
                    '${currentYear.gpa}',
                    '/4.0',
                    Colors.green,
                    FontAwesomeIcons.chartLine,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildMetricCard(
                    'Attendance',
                    '${currentYear.attendance}',
                    '%',
                    Colors.blue,
                    FontAwesomeIcons.calendarCheck,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 200,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 100,
                  barTouchData: BarTouchData(enabled: true),
                  titlesData: FlTitlesData(
                    show: true,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          if (value.toInt() < currentYear.subjects.length) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(
                                currentYear.subjects[value.toInt()].name
                                    .split(' ')
                                    .first,
                                style: const TextStyle(fontSize: 10),
                              ),
                            );
                          }
                          return const Text('');
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            value.toInt().toString(),
                            style: const TextStyle(fontSize: 10),
                          );
                        },
                      ),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  barGroups: currentYear.subjects.asMap().entries.map((entry) {
                    int index = entry.key;
                    Subject subject = entry.value;
                    return BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: subject.marks.toDouble(),
                          color: _getSubjectColor(index),
                          width: 16,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(4),
                            topRight: Radius.circular(4),
                          ),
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
    );
  }

  Widget _buildMetricCard(
    String title,
    String value,
    String suffix,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          FaIcon(icon, color: color, size: 20),
          const SizedBox(height: 8),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: value,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                TextSpan(
                  text: suffix,
                  style: TextStyle(fontSize: 14, color: color.withOpacity(0.7)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: color.withOpacity(0.8),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectsGrid() {
    final currentYear = academicYears[selectedYearIndex];

    return SlideInUp(
      duration: const Duration(milliseconds: 800),
      child: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: WHITE_COLOR,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Subject Details',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: currentYear.subjects.length,
              itemBuilder: (context, index) {
                final subject = currentYear.subjects[index];
                return SlideInLeft(
                  delay: Duration(milliseconds: 100 * index),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: _getSubjectColor(index).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _getSubjectColor(index).withOpacity(0.3),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          subject.name,
                          style: const TextStyle(
                            color: BLACK_COLOR,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${subject.marks}%',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: _getSubjectColor(index),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const FaIcon(
                              FontAwesomeIcons.star,
                              size: 12,
                              color: Colors.orange,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${subject.credits} Credits',
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.orange,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Color _getSubjectColor(int index) {
    final colors = [
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.red,
      Colors.teal,
      Colors.indigo,
      Colors.pink,
    ];
    return colors[index % colors.length];
  }
}

class AcademicYear {
  final String year;
  final String className;
  final String rollNo;
  final String section;
  final String scholarship;
  final String primaryContact;
  final double gpa;
  final double attendance;
  final List<Subject> subjects;

  AcademicYear({
    required this.year,
    required this.className,
    required this.rollNo,
    required this.section,
    required this.scholarship,
    required this.primaryContact,
    required this.gpa,
    required this.attendance,
    required this.subjects,
  });
}

class Subject {
  final String name;
  final int marks;
  final int credits;

  Subject(this.name, this.marks, this.credits);
}
