import 'package:flutter/material.dart';
import 'courseCard.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, String>> courses = const [
  {
    'title': 'Full Stack Web Development with Python, Django, React & AI',
    'image': 'https://cdn.ostad.app/course/cover/2025-12-08T14-31-25.697Z-Full-Stack-Web-Development-with-Python,-Django-&-React.jpg',
    'batch': 'ব্যাচ ১১',
    'seats': '৬ আসন বাকি',
    'days': '৬ দিন বাকি',
  },
  {
    'title': 'Mastering DevOps: From Fundamentals to Advanced Practices',
    'image': 'https://cdn.ostad.app/course/cover/2025-01-23T12-32-14.452Z-Untitled-1%20(1)%20(1).jpg',
    'batch': 'ব্যাচ ৬',
    'seats': '৮১ আসন বাকি',
    'days': '৪০ দিন বাকি',
  },
  {
    'title': 'Full Stack Web Development with PHP, Laravel, Vue Js & AI',
    'image': 'https://cdn.ostad.app/course/cover/2024-12-23T06-07-44.087Z-Course%20Thumbnail%2016.jpg',
    'batch': 'ব্যাচ ৭',
    'seats': '৬০ আসন বাকি',
    'days': '৩৯ দিন বাকি',
  },
  {
    'title': 'Full Stack Web Development with JavaScript (MERN) & AI',
    'image': 'https://cdn.ostad.app/course/cover/2025-12-08T14-25-01.527Z-Course-Thumbnail-12.jpg',
    'batch': 'ব্যাচ ১৩',
    'seats': '৬৫ আসন বাকি',
    'days': '৪১ দিন বাকি',
  },
];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffF4F6FA),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: GridView.builder(
            itemCount: courses.length,
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 220,
              mainAxisExtent: 300,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),

            itemBuilder: (context, index) {
              return CourseCard(data: courses[index]);
            },
          ),
        ),
      ),
    );
  }
}

