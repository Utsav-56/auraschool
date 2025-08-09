import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:animate_do/animate_do.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:auraschool/app_configs/consts.dart';
import 'package:auraschool/ui/components/app_bar.dart';
import 'package:auraschool/ui/components/bottom_navigation_menu.dart';
import 'package:auraschool/ui/components/drawer.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage>
    with TickerProviderStateMixin {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  late AnimationController _animationController;

  // Dummy event data
  final Map<DateTime, List<CalendarEvent>> _events = {
    DateTime(2025, 8, 1): [
      CalendarEvent('Summer Vacation', EventType.vacation, 23),
    ],
    DateTime(2025, 8, 2): [
      CalendarEvent('Summer Vacation', EventType.vacation, 22),
    ],
    DateTime(2025, 8, 3): [CalendarEvent('Saturday', EventType.weekend, 21)],
    DateTime(2025, 8, 4): [
      CalendarEvent(
        'School Reopens after Summer Break',
        EventType.important,
        20,
      ),
    ],
    DateTime(2025, 8, 8): [
      CalendarEvent(
        'English Poetry Writing I - V and VI - X',
        EventType.academic,
        16,
      ),
    ],
    DateTime(2025, 8, 15): [
      CalendarEvent('Independence Day', EventType.holiday, 9),
    ],
    DateTime(2025, 8, 20): [
      CalendarEvent('Parent-Teacher Meeting', EventType.meeting, 4),
    ],
  };

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  List<CalendarEvent> _getEventsForDay(DateTime day) {
    return _events[DateTime(day.year, day.month, day.day)] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(),
      body: FadeInUp(
        duration: const Duration(milliseconds: 500),
        child: Column(
          children: [
            _buildCalendarHeader(),
            _buildCalendar(),
            _buildEventsList(),
          ],
        ),
      ),
      bottomNavigationBar: MyBottomNavBar(),
      drawer: MyAppDrawer(),
    );
  }

  Widget _buildCalendarHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.blueAccent.withOpacity(0.8),
            Colors.blue.withOpacity(0.9),
          ],
        ),
      ),
      child: Row(
        children: [
          FadeInLeft(
            child: const FaIcon(
              FontAwesomeIcons.calendar,
              color: WHITE_COLOR,
              size: 28,
            ),
          ),
          const SizedBox(width: 12),
          FadeInRight(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Academic Calendar',
                  style: TextStyle(
                    color: WHITE_COLOR,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Year ${_focusedDay.year}',
                  style: TextStyle(
                    color: WHITE_COLOR.withOpacity(0.9),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendar() {
    return SlideInUp(
      duration: const Duration(milliseconds: 600),
      child: Container(
        margin: const EdgeInsets.all(8),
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
        child: TableCalendar<CalendarEvent>(
          firstDay: DateTime(2020),
          lastDay: DateTime(2030),
          focusedDay: _focusedDay,
          calendarFormat: _calendarFormat,
          eventLoader: _getEventsForDay,
          startingDayOfWeek: StartingDayOfWeek.sunday,
          weekendDays: [DateTime.saturday],
          daysOfWeekStyle: const DaysOfWeekStyle(
            weekdayStyle: TextStyle(color: Colors.black),
            weekendStyle: TextStyle(color: Colors.red),
          ),
          selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
          calendarStyle: CalendarStyle(
            outsideDaysVisible: true,

            defaultTextStyle: TextStyle(
              color: Colors.grey[900],
              fontWeight: FontWeight.w500,
            ),
            weekendTextStyle: const TextStyle(color: Colors.red),

            holidayTextStyle: const TextStyle(color: Colors.red),
            selectedDecoration: BoxDecoration(
              color: Colors.blueAccent,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.blueAccent.withOpacity(0.3),
                  spreadRadius: 2,
                  blurRadius: 4,
                ),
              ],
            ),
            todayDecoration: BoxDecoration(
              color: Colors.orange,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.orange.withOpacity(0.3),
                  spreadRadius: 2,
                  blurRadius: 4,
                ),
              ],
            ),
            markerDecoration: const BoxDecoration(
              color: Colors.green,
              shape: BoxShape.circle,
            ),
            markersMaxCount: 3,
          ),
          headerStyle: const HeaderStyle(
            formatButtonVisible: false,
            titleCentered: true,
            leftChevronIcon: Icon(Icons.chevron_left, color: Colors.blueAccent),
            rightChevronIcon: Icon(
              Icons.chevron_right,
              color: Colors.blueAccent,
            ),
            titleTextStyle: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blueAccent,
            ),
          ),
          onDaySelected: (selectedDay, focusedDay) {
            if (!isSameDay(_selectedDay, selectedDay)) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            }
          },
          onFormatChanged: (format) {
            if (_calendarFormat != format) {
              setState(() {
                _calendarFormat = format;
              });
            }
          },
          onPageChanged: (focusedDay) {
            _focusedDay = focusedDay;
          },
        ),
      ),
    );
  }

  Widget _buildEventsList() {
    final events = _getEventsForDay(_selectedDay ?? _focusedDay);

    return Expanded(
      child: FadeInUp(
        duration: const Duration(milliseconds: 700),
        child: Container(
          margin: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Events on ${_selectedDay?.day ?? _focusedDay.day}/${_selectedDay?.month ?? _focusedDay.month}/${_selectedDay?.year ?? _focusedDay.year}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent,
                  ),
                ),
              ),
              Expanded(
                child: events.isEmpty
                    ? _buildNoEventsWidget()
                    : ListView.builder(
                        itemCount: events.length,
                        itemBuilder: (context, index) {
                          return SlideInLeft(
                            delay: Duration(milliseconds: 100 * index),
                            child: _buildEventCard(events[index]),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNoEventsWidget() {
    return Center(
      child: FadeIn(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(
              FontAwesomeIcons.calendarXmark,
              size: 64,
              color: Colors.grey[300],
            ),
            const SizedBox(height: 16),
            Text(
              'No events scheduled',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEventCard(CalendarEvent event) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: WHITE_COLOR,
        borderRadius: BorderRadius.circular(12),
        border: Border(
          left: BorderSide(width: 4, color: _getEventColor(event.type)),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: _getEventColor(event.type).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            '${event.daysAgo}',
            style: TextStyle(
              color: _getEventColor(event.type),
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
        title: Text(
          event.title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
        subtitle: Text(
          '${event.daysAgo} day(s) ago',
          style: TextStyle(color: Colors.grey[600], fontSize: 12),
        ),
        trailing: FaIcon(
          _getEventIcon(event.type),
          color: _getEventColor(event.type),
          size: 20,
        ),
      ),
    );
  }

  Color _getEventColor(EventType type) {
    switch (type) {
      case EventType.vacation:
        return Colors.orange;
      case EventType.weekend:
        return Colors.grey;
      case EventType.important:
        return Colors.green;
      case EventType.academic:
        return Colors.green;
      case EventType.holiday:
        return Colors.red;
      case EventType.meeting:
        return Colors.blue;
    }
  }

  IconData _getEventIcon(EventType type) {
    switch (type) {
      case EventType.vacation:
        return FontAwesomeIcons.umbrellaBeach;
      case EventType.weekend:
        return FontAwesomeIcons.calendarWeek;
      case EventType.important:
        return FontAwesomeIcons.exclamation;
      case EventType.academic:
        return FontAwesomeIcons.graduationCap;
      case EventType.holiday:
        return FontAwesomeIcons.gift;
      case EventType.meeting:
        return FontAwesomeIcons.users;
    }
  }
}

class CalendarEvent {
  final String title;
  final EventType type;
  final int daysAgo;

  CalendarEvent(this.title, this.type, this.daysAgo);
}

enum EventType { vacation, weekend, important, academic, holiday, meeting }
