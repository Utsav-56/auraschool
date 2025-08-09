import 'package:flutter/material.dart';

class NoticeModel {
  final int id;
  final IconData icon; // default of alert or mic icon
  final String title;
  final String description;
  final String date;

  NoticeModel({
    required this.id,
    required this.icon,
    required this.title,
    required this.description,
    required this.date,
  });

  static List<NoticeModel> notices = [
    NoticeModel(
      id: 1,
      icon: Icons.warning_amber_outlined,
      title: 'School Closure',
      description:
          'Due to heavy rainfall, the school will remain closed on 10th July 2023.',
      date: '2023-07-09',
    ),
    NoticeModel(
      id: 2,
      icon: Icons.event,
      title: 'Annual Sports Day',
      description:
          'Join us for the Annual Sports Day on 15th August. All students must participate.',
      date: '2023-08-01',
    ),
    NoticeModel(
      id: 3,
      icon: Icons.mic,
      title: 'Parent-Teacher Meeting',
      description:
          'Parent-Teacher meeting scheduled for 20th September at 10:00 AM in the school auditorium.',
      date: '2023-09-10',
    ),
    NoticeModel(
      id: 4,
      icon: Icons.book,
      title: 'Library Week',
      description:
          'Celebrate Library Week from 5th to 10th October. Special events and book fairs will be held.',
      date: '2023-10-01',
    ),
    NoticeModel(
      id: 5,
      icon: Icons.campaign,
      title: 'Vaccination Drive',
      description:
          'A vaccination drive for students will be conducted on 25th November. Consent forms required.',
      date: '2023-11-15',
    ),
  ];
}

class NoticePage extends StatelessWidget {
  const NoticePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notices')),
      body: ListView.builder(
        itemCount: NoticeModel.notices.length,
        itemBuilder: (context, index) {
          final notice = NoticeModel.notices[index];
          return ListTile(
            leading: Icon(notice.icon),
            title: Text(notice.title),
            subtitle: Text(notice.description),
            trailing: Text(notice.date),
          );
        },
      ),
    );
  }
}
