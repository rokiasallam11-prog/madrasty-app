import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const MadrastyApp());
}

class MadrastyApp extends StatelessWidget {
  const MadrastyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'مدرستي',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
        scaffoldBackgroundColor: const Color(0xFFF4F7FC),
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 5), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    });
  }

   @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF245C91),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('🏫', style: TextStyle(fontSize: 110)),
            SizedBox(height: 20),
            Text(
              'مدرستي',
              style: TextStyle(
                color: Colors.white,
                fontSize: 38,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'رحلتك التعليمية تبدأ هنا',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const List<_SectionInfo> sections = [
    _SectionInfo(
      title: 'جدول الحصص',
      icon: Icons.calendar_month_rounded,
      color: Color(0xFFE4F0FF),
      description: 'تابعي مواعيد الحصص والمواد الدراسية خلال الأسبوع.',
    ),
    _SectionInfo(
      title: 'الواجبات',
      icon: Icons.edit_note_rounded,
      color: Color(0xFFFFEEDC),
      description: 'هنا يمكنك متابعة الواجبات المدرسية ومواعيد تسليمها.',
    ),
    _SectionInfo(
      title: 'المكتبة التعليمية',
      icon: Icons.menu_book_rounded,
      color: Color(0xFFE3F5E9),
      description: 'هنا ستجدين الدروس والشروحات والمواد التعليمية.',
    ),
    _SectionInfo(
      title: 'الاختبارات',
      icon: Icons.quiz_rounded,
      color: Color(0xFFF0E8FF),
      description: 'تدربي على الأسئلة وراجعي ما تعلمتِه.',
    ),
     _SectionInfo(
      title: 'جدول الامتحانات',
      icon: Icons.event_note_rounded,
      color: Color(0xFFFFE8EF),
      description: 'تابعي مواعيد الامتحانات والمواد المقررة.',
    ),
    _SectionInfo(
      title: 'حسابي',
      icon: Icons.account_circle_rounded,
      color: Color(0xFFE0F4F3),
      description: 'هنا ستظهر بيانات حسابك ومعلوماتك الدراسية.',
    ),
  ];
@override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(22, 24, 22, 28),
              decoration: const BoxDecoration(
                color: Color(0xFF2878D0),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(30),
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '🏫 مدرستي',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 29,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'أهلاً بك في مدرستك الذكية',
                    style: TextStyle(color: Colors.white, fontSize: 17),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(18, 18, 18, 18),
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Column(
                children: [
                  Text('🏫', style: TextStyle(fontSize: 58)),
                  SizedBox(height: 4),
                  Text(
                    'مدرستي الجميلة',
                    style: TextStyle(
                      color: Color(0xFF2878D0),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 22),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'أقسام مدرستي',
                  style: TextStyle(
                    color: Color(0xFF245C91),
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.fromLTRB(18, 4, 18, 18),
                itemCount: sections.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 13,
                  mainAxisSpacing: 13,
                  childAspectRatio: 1.18,
                ),
                itemBuilder: (context, index) {
                  final section = sections[index];
                  return InkWell(
                    borderRadius: BorderRadius.circular(22),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SectionPage(section: section),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: section.color,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            section.icon,
                            size: 42,
                            color: const Color(0xFF245C91),
                          ),
                          const SizedBox(height: 10),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: Text(
                              section.title,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Color(0xFF24415F),
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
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

class SectionPage extends StatelessWidget {
  final _SectionInfo section;

  const SectionPage({super.key, required this.section});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(section.title),
        backgroundColor: const Color(0xFF2878D0),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(section.icon, size: 65, color: const Color(0xFF2878D0)),
                const SizedBox(height: 18),
                Text(
                  section.title,
                  style: const TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF245C91),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  section.description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 17, height: 1.6),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionInfo {
  final String title;
  final IconData icon;
  final Color color;
  final String description;

  const _SectionInfo({
    required this.title,
    required this.icon,
    required this.color,
    required this.description,
  });
}
