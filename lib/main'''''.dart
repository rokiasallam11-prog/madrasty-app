import 'package:flutter/material.dart';

void main() {
  runApp(const MadrastyApp());
}

const Color navy = Color(0xFF174A7E);
const Color sky = Color(0xFFEAF4FF);
const List<String> schoolDays = [
  'الأحد',
  'الاثنين',
  'الثلاثاء',
  'الأربعاء',
  'الخميس',
];

class MadrastyApp extends StatelessWidget {
  const MadrastyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'مدرستي',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: navy),
        scaffoldBackgroundColor: const Color(0xFFF6F9FD),
        fontFamily: 'Arial',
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
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navy,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text('🏫', style: TextStyle(fontSize: 92)),
            SizedBox(height: 18),
            Text(
              'مدرستي',
              style: TextStyle(
                color: Colors.white,
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'كل يوم دراسي.. خطوة نحو النجاح',
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<_SectionInfo> sections = const [
    _SectionInfo('جدول الحصص', Icons.calendar_month, Color(0xFF2878C8),
        'نظم حصصك ومواعيدك الدراسية'),
    _SectionInfo('الواجبات', Icons.assignment, Color(0xFF16A085),
        'تابع واجباتك ومواعيد تسليمها'),
    _SectionInfo('المكتبة التعليمية', Icons.menu_book, Color(0xFF8E63C7),
        'اجمع دروسك وموادك التعليمية'),
    _SectionInfo('الاختبارات', Icons.quiz, Color(0xFFE69A28),
        'تدرب واختبر معلوماتك'),
    _SectionInfo('جدول الامتحانات', Icons.edit_calendar, Color(0xFFE16B75),
        'تابع مواعيد امتحاناتك'),
    _SectionInfo('حسابي', Icons.person, Color(0xFF607D8B),
        'بياناتك وإعدادات حسابك'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: const Text('🏫 مدرستي'),
        centerTitle: true,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2878C8), Color(0xFF174A7E)],
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Column(
                children: [
                  Text('🏫', style: TextStyle(fontSize: 62)),
                  SizedBox(height: 8),
                  Text(
                    'مدرستي الجميلة',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'تعلم، نظم وقتك، وحقق أحلامك',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 4),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'أقسام مدرستي',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: navy,
                  ),
                ),
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(14),
                itemCount: sections.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.18,
                ),
                itemBuilder: (context, index) {
                  final section = sections[index];
                  return InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () {
                      if (index == 0) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SchedulePage(),
                          ),
                        );
                      } else if (index == 1) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const HomeworkPage(),
                          ),
                        );
                      } else if (index == 2) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const LearningLibraryPage(),
                          ),
                        );
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SectionPage(section: section),
                          ),
                        );
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: section.color.withOpacity(.2)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(.05),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 27,
                            backgroundColor: section.color.withOpacity(.12),
                            child: Icon(section.icon,
                                color: section.color, size: 29),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            section.title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: navy,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Icon(Icons.arrow_forward_ios,
                              size: 13, color: Colors.black38),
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

class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  final List<_Lesson> lessons = [];
  String selectedDay = 'الأحد';

  Future<void> _showLessonDialog({_Lesson? lesson}) async {
    final subjectController =
        TextEditingController(text: lesson?.subject ?? '');
    String day = lesson?.day ?? selectedDay;
    TimeOfDay start = lesson?.start ?? const TimeOfDay(hour: 8, minute: 0);
    TimeOfDay end = lesson?.end ?? const TimeOfDay(hour: 9, minute: 0);
    String? error;

    final result = await showDialog<_Lesson>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Directionality(
              textDirection: TextDirection.rtl,
              child: AlertDialog(
                title: Text(lesson == null ? 'إضافة حصة جديدة' : 'تعديل الحصة'),
                content: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: subjectController,
                        decoration: const InputDecoration(
                          labelText: 'اسم المادة',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.book),
                        ),
                      ),
                      const SizedBox(height: 14),
                      DropdownButtonFormField<String>(
                        value: day,
                        decoration: const InputDecoration(
                          labelText: 'اليوم',
                          border: OutlineInputBorder(),
                        ),
                        items: schoolDays
                            .map((d) =>
                                DropdownMenuItem(value: d, child: Text(d)))
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() => day = value);
                          }
                        },
                      ),
                      const SizedBox(height: 14),
                      _timeButton(
                        label: 'بداية الحصة',
                        time: start,
                        onTap: () async {
                          final picked = await showTimePicker(
                            context: context,
                            initialTime: start,
                            helpText: 'اختاري وقت بداية الحصة',
                          );
                          if (picked != null) {
                            setDialogState(() => start = picked);
                          }
                        },
                      ),
                      const SizedBox(height: 10),
                      _timeButton(
                        label: 'نهاية الحصة',
                        time: end,
                        onTap: () async {
                          final picked = await showTimePicker(
                            context: context,
                            initialTime: end,
                            helpText: 'اختاري وقت نهاية الحصة',
                          );
                          if (picked != null) {
                            setDialogState(() => end = picked);
                          }
                        },
                      ),
                      if (error != null) ...[
                        const SizedBox(height: 10),
                        Text(error!,
                            style: const TextStyle(color: Colors.red)),
                      ],
                      const SizedBox(height: 6),
                      const Text(
                        'آخر موعد مسموح لنهاية الحصص هو الساعة ٢:٠٠ ظهرًا.',
                        style: TextStyle(fontSize: 12, color: Colors.black54),
                      ),
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    child: const Text('إلغاء'),
                  ),
                  FilledButton(
                    onPressed: () {
                      final subject = subjectController.text.trim();
                      final startMinutes = start.hour * 60 + start.minute;
                      final endMinutes = end.hour * 60 + end.minute;
                      if (subject.isEmpty) {
                        setDialogState(() => error = 'اكتبي اسم المادة أولًا');
                        return;
                      }
                      if (startMinutes >= endMinutes) {
                        setDialogState(
                            () => error = 'وقت النهاية لازم يكون بعد البداية');
                        return;
                      }
                      if (endMinutes > 14 * 60) {
                        setDialogState(
                            () => error = 'مينفعش الحصة تنتهي بعد الساعة ٢ ظهرًا');
                        return;
                      }
                      Navigator.pop(
                        dialogContext,
                        _Lesson(
                          subject: subject,
                          day: day,
                          start: start,
                          end: end,
                        ),
                      );
                    },
                    child: const Text('حفظ'),
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    if (result != null) {
      setState(() {
        if (lesson != null) {
          final index = lessons.indexOf(lesson);
          if (index != -1) lessons[index] = result;
        } else {
          lessons.add(result);
        }
        selectedDay = result.day;
        _sortLessons();
      });
    }
  }

  Widget _timeButton({
    required String label,
    required TimeOfDay time,
    required VoidCallback onTap,
  }) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: const Icon(Icons.access_time),
      label: Text('$label: ${time.format(context)}'),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 48),
      ),
    );
  }

  void _sortLessons() {
    lessons.sort((a, b) {
      final dayCompare =
          schoolDays.indexOf(a.day).compareTo(schoolDays.indexOf(b.day));
      if (dayCompare != 0) return dayCompare;
      final aTime = a.start.hour * 60 + a.start.minute;
      final bTime = b.start.hour * 60 + b.start.minute;
      return aTime.compareTo(bTime);
    });
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'صباحًا' : 'مساءً';
    return '$hour:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    final dayLessons = lessons.where((l) => l.day == selectedDay).toList();
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('جدول الحصص'),
          backgroundColor: navy,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _showLessonDialog(),
          backgroundColor: navy,
          foregroundColor: Colors.white,
          icon: const Icon(Icons.add),
          label: const Text('إضافة حصة'),
        ),
        body: Column(
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: sky,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                children: [
                  Icon(Icons.calendar_month, color: navy, size: 38),
                  SizedBox(height: 6),
                  Text(
                    'جدولك الدراسي الأسبوعي',
                    style: TextStyle(
                      fontSize: 20,
                      color: navy,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'من الأحد إلى الخميس • نهاية اليوم الدراسي ٢:٠٠ ظهرًا',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 48,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                children: schoolDays.map((day) {
                  final isSelected = selectedDay == day;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(day),
                      selected: isSelected,
                      onSelected: (_) => setState(() => selectedDay = day),
                      selectedColor: navy,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : navy,
                        fontWeight: FontWeight.bold,
                      ),
                      backgroundColor: sky,
                      side: BorderSide.none,
                    ),
                  );
                }).toList(),
              ),
            ),
            Expanded(
              child: dayLessons.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.event_note,
                              size: 68, color: navy.withOpacity(.35)),
                          const SizedBox(height: 12),
                          Text(
                            'مفيش حصص مضافة ليوم $selectedDay',
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text('اضغطي على «إضافة حصة» لبدء الجدول'),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
                      itemCount: dayLessons.length,
                      itemBuilder: (context, index) {
                        final lesson = dayLessons[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          elevation: 1,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            leading: CircleAvatar(
                              backgroundColor: sky,
                              child: Text(
                                '${index + 1}',
                                style: const TextStyle(
                                  color: navy,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            title: Text(
                              lesson.subject,
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              '${_formatTime(lesson.start)}  -  ${_formatTime(lesson.end)}',
                            ),
                            trailing: PopupMenuButton<String>(
                              onSelected: (value) {
                                if (value == 'edit') {
                                  _showLessonDialog(lesson: lesson);
                                } else if (value == 'delete') {
                                  setState(() => lessons.remove(lesson));
                                }
                              },
                              itemBuilder: (_) => const [
                                PopupMenuItem(
                                  value: 'edit',
                                  child: Text('تعديل'),
                                ),
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Text('حذف'),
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


class HomeworkPage extends StatefulWidget {
  const HomeworkPage({super.key});

  @override
  State<HomeworkPage> createState() => _HomeworkPageState();
}

class _HomeworkPageState extends State<HomeworkPage> {
  final List<_Homework> homeworkList = [];
  final List<String> subjects = [
    'اللغة العربية',
    'اللغة الإنجليزية',
    'الرياضيات',
    'العلوم',
    'الدراسات الاجتماعية',
    'الحاسب الآلي',
    'أخرى',
  ];
  String filter = 'الكل';

  Future<void> _showHomeworkDialog({_Homework? homework}) async {
    final detailsController =
        TextEditingController(text: homework?.details ?? '');
    String subject = homework?.subject ?? subjects.first;
    String status = homework?.status ?? 'لم يبدأ';
    DateTime dueDate = homework?.dueDate ??
        DateTime.now().add(const Duration(days: 1));
    String? error;

    final result = await showDialog<_Homework>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Directionality(
              textDirection: TextDirection.rtl,
              child: AlertDialog(
                title: Text(homework == null ? 'إضافة واجب جديد' : 'تعديل الواجب'),
                content: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DropdownButtonFormField<String>(
                        value: subject,
                        decoration: const InputDecoration(
                          labelText: 'المادة',
                          border: OutlineInputBorder(),
                        ),
                        items: subjects
                            .map((s) => DropdownMenuItem(
                                  value: s,
                                  child: Text(s),
                                ))
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() => subject = value);
                          }
                        },
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: detailsController,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'تفاصيل الواجب',
                          hintText: 'اكتبي المطلوب في الواجب',
                          border: OutlineInputBorder(),
                          alignLabelWithHint: true,
                        ),
                      ),
                      const SizedBox(height: 14),
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 48),
                        ),
                        onPressed: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: dueDate,
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2100),
                            helpText: 'اختاري تاريخ التسليم',
                          );
                          if (picked != null) {
                            setDialogState(() => dueDate = picked);
                          }
                        },
                        icon: const Icon(Icons.calendar_today),
                        label: Text(
                          'تاريخ التسليم: ${dueDate.day}/${dueDate.month}/${dueDate.year}',
                        ),
                      ),
                      const SizedBox(height: 14),
                      DropdownButtonFormField<String>(
                        value: status,
                        decoration: const InputDecoration(
                          labelText: 'حالة الواجب',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(
                              value: 'لم يبدأ', child: Text('لم يبدأ')),
                          DropdownMenuItem(
                              value: 'جاري', child: Text('جاري')),
                          DropdownMenuItem(
                              value: 'تم', child: Text('تم')),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() => status = value);
                          }
                        },
                      ),
                      if (error != null) ...[
                        const SizedBox(height: 10),
                        Text(error!,
                            style: const TextStyle(color: Colors.red)),
                      ],
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    child: const Text('إلغاء'),
                  ),
                  FilledButton(
                    onPressed: () {
                      final details = detailsController.text.trim();
                      if (details.isEmpty) {
                        setDialogState(
                            () => error = 'اكتبي تفاصيل الواجب أولًا');
                        return;
                      }
                      Navigator.pop(
                        dialogContext,
                        _Homework(
                          subject: subject,
                          details: details,
                          dueDate: dueDate,
                          status: status,
                        ),
                      );
                    },
                    child: const Text('حفظ'),
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    if (result != null) {
      setState(() {
        if (homework != null) {
          final index = homeworkList.indexOf(homework);
          if (index != -1) homeworkList[index] = result;
        } else {
          homeworkList.add(result);
        }
        homeworkList.sort((a, b) => a.dueDate.compareTo(b.dueDate));
      });
    }
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'تم':
        return const Color(0xFF16845B);
      case 'جاري':
        return const Color(0xFFD18A1D);
      default:
        return const Color(0xFF2878C8);
    }
  }

  @override
  Widget build(BuildContext context) {
    final visibleHomework = homeworkList.where((item) {
      return filter == 'الكل' || item.status == filter;
    }).toList();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('الواجبات'),
          backgroundColor: navy,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _showHomeworkDialog(),
          backgroundColor: navy,
          foregroundColor: Colors.white,
          icon: const Icon(Icons.add),
          label: const Text('إضافة واجب'),
        ),
        body: Column(
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFE9F6F2),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                children: [
                  Icon(Icons.assignment, size: 38, color: Color(0xFF16845B)),
                  SizedBox(height: 7),
                  Text(
                    'واجباتي المدرسية',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF126B53),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'أضيفي واجباتك وتابعي مواعيد تسليمها',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: ['الكل', 'لم يبدأ', 'جاري', 'تم'].map((value) {
                  final selected = filter == value;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(value),
                      selected: selected,
                      onSelected: (_) => setState(() => filter = value),
                      selectedColor: navy,
                      backgroundColor: sky,
                      side: BorderSide.none,
                      labelStyle: TextStyle(
                        color: selected ? Colors.white : navy,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            Expanded(
              child: visibleHomework.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.assignment_turned_in_outlined,
                              size: 68, color: navy.withOpacity(.35)),
                          const SizedBox(height: 12),
                          const Text(
                            'لا توجد واجبات هنا حتى الآن',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text('اضغطي على «إضافة واجب» لبدء القائمة'),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(14, 12, 14, 90),
                      itemCount: visibleHomework.length,
                      itemBuilder: (context, index) {
                        final item = visibleHomework[index];
                        final color = _statusColor(item.status);
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        item.subject,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 17,
                                          color: navy,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 5),
                                      decoration: BoxDecoration(
                                        color: color.withOpacity(.12),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        item.status,
                                        style: TextStyle(
                                          color: color,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    PopupMenuButton<String>(
                                      onSelected: (value) {
                                        if (value == 'edit') {
                                          _showHomeworkDialog(homework: item);
                                        } else if (value == 'delete') {
                                          setState(
                                              () => homeworkList.remove(item));
                                        }
                                      },
                                      itemBuilder: (_) => const [
                                        PopupMenuItem(
                                          value: 'edit',
                                          child: Text('تعديل'),
                                        ),
                                        PopupMenuItem(
                                          value: 'delete',
                                          child: Text('حذف'),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(item.details),
                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    const Icon(Icons.calendar_today,
                                        size: 16, color: Colors.black54),
                                    const SizedBox(width: 6),
                                    Text(
                                      'التسليم: ${item.dueDate.day}/${item.dueDate.month}/${item.dueDate.year}',
                                      style: const TextStyle(
                                          color: Colors.black54),
                                    ),
                                  ],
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

class _Homework {
  final String subject;
  final String details;
  final DateTime dueDate;
  final String status;

  const _Homework({
    required this.subject,
    required this.details,
    required this.dueDate,
    required this.status,
  });
}



class LearningLibraryPage extends StatelessWidget {
  const LearningLibraryPage({super.key});

  static const List<_LibrarySubject> librarySubjects = [
    _LibrarySubject(
      name: 'اللغة العربية',
      icon: Icons.menu_book,
      color: Color(0xFF2878C8),
      lessons: [
        'الدرس الأول: القراءة',
        'الدرس الثاني: النصوص',
        'الدرس الثالث: القواعد',
      ],
    ),
    _LibrarySubject(
      name: 'اللغة الإنجليزية',
      icon: Icons.language,
      color: Color(0xFF16A085),
      lessons: [
        'Lesson 1: New Words',
        'Lesson 2: Reading',
        'Lesson 3: Grammar',
      ],
    ),
    _LibrarySubject(
      name: 'الرياضيات',
      icon: Icons.calculate,
      color: Color(0xFF8E63C7),
      lessons: [
        'الدرس الأول: الأعداد',
        'الدرس الثاني: العمليات الحسابية',
        'الدرس الثالث: الهندسة',
      ],
    ),
    _LibrarySubject(
      name: 'العلوم',
      icon: Icons.science,
      color: Color(0xFFE69A28),
      lessons: [
        'الدرس الأول: الكائنات الحية',
        'الدرس الثاني: جسم الإنسان',
        'الدرس الثالث: المادة والطاقة',
      ],
    ),
    _LibrarySubject(
      name: 'الدراسات الاجتماعية',
      icon: Icons.public,
      color: Color(0xFFE16B75),
      lessons: [
        'الدرس الأول: وطننا',
        'الدرس الثاني: الخريطة',
        'الدرس الثالث: شخصيات تاريخية',
      ],
    ),
    _LibrarySubject(
      name: 'الحاسب الآلي',
      icon: Icons.computer,
      color: Color(0xFF607D8B),
      lessons: [
        'الدرس الأول: أساسيات الحاسب',
        'الدرس الثاني: استخدام الإنترنت',
        'الدرس الثالث: الأمان الرقمي',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('المكتبة التعليمية'),
          backgroundColor: navy,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        body: Column(
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFF0EAFE),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                children: [
                  Icon(Icons.local_library,
                      size: 42, color: Color(0xFF7652B5)),
                  SizedBox(height: 8),
                  Text(
                    'مكتبتي التعليمية',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF604098),
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'اختاري المادة ثم افتحي الدرس الذي تريدين مراجعته',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 4),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'المواد الدراسية',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: navy,
                  ),
                ),
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(14),
                itemCount: librarySubjects.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.12,
                ),
                itemBuilder: (context, index) {
                  final subject = librarySubjects[index];
                  return InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => LibrarySubjectPage(subject: subject),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: subject.color.withOpacity(.22),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(.04),
                            blurRadius: 7,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 27,
                            backgroundColor: subject.color.withOpacity(.12),
                            child: Icon(subject.icon,
                                color: subject.color, size: 29),
                          ),
                          const SizedBox(height: 10),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: Text(
                              subject.name,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: navy,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            '${subject.lessons.length} دروس',
                            style: const TextStyle(
                              color: Colors.black54,
                              fontSize: 12,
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

class LibrarySubjectPage extends StatelessWidget {
  final _LibrarySubject subject;

  const LibrarySubjectPage({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(subject.name),
          backgroundColor: navy,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: subject.color.withOpacity(.10),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.white,
                    child: Icon(subject.icon, color: subject.color, size: 30),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'دروس ${subject.name}',
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: navy,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'اختاري الدرس',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),
            const SizedBox(height: 10),
            ...List.generate(subject.lessons.length, (index) {
              final lessonTitle = subject.lessons[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: subject.color.withOpacity(.12),
                    child: Text(
                      '${index + 1}',
                      style: TextStyle(
                        color: subject.color,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  title: Text(
                    lessonTitle,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: const Text('شرح الدرس والمواد المرفقة'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LibraryLessonPage(
                          subject: subject.name,
                          lessonTitle: lessonTitle,
                          color: subject.color,
                        ),
                      ),
                    );
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class LibraryLessonPage extends StatelessWidget {
  final String subject;
  final String lessonTitle;
  final Color color;

  const LibraryLessonPage({
    super.key,
    required this.subject,
    required this.lessonTitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('محتوى الدرس'),
          backgroundColor: navy,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: color.withOpacity(.10),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    subject,
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    lessonTitle,
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: navy,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'شرح الدرس',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.black12),
              ),
              child: const Text(
                'سيُضاف شرح الدرس هنا. يمكنكِ تخصيص هذه المساحة لكتابة ملخص '
                'الدرس وأهم الأفكار والتعريفات والأمثلة.',
                style: TextStyle(fontSize: 16, height: 1.7),
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'المواد التعليمية',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: const Icon(Icons.ondemand_video, color: Colors.red),
                title: const Text('فيديو شرح الدرس'),
                subtitle: const Text('يمكن إضافة رابط الفيديو لاحقًا'),
                trailing: const Icon(Icons.add_link),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.picture_as_pdf,
                    color: Color(0xFFE16B75)),
                title: const Text('ملف PDF للدرس'),
                subtitle: const Text('يمكن إرفاق ملف PDF لاحقًا'),
                trailing: const Icon(Icons.attach_file),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'ملاحظة: أسماء المواد والدروس الحالية أمثلة مبدئية، ويمكن تعديلها '
              'لتطابق منهجك الدراسي وإضافة روابط الفيديو وملفات PDF الفعلية.',
              style: TextStyle(color: Colors.black54, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}

class _LibrarySubject {
  final String name;
  final IconData icon;
  final Color color;
  final List<String> lessons;

  const _LibrarySubject({
    required this.name,
    required this.icon,
    required this.color,
    required this.lessons,
  });
}


class SectionPage extends StatelessWidget {
  final _SectionInfo section;
  const SectionPage({super.key, required this.section});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(section.title),
          backgroundColor: navy,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 42,
                  backgroundColor: section.color.withOpacity(.12),
                  child: Icon(section.icon, size: 44, color: section.color),
                ),
                const SizedBox(height: 18),
                Text(
                  section.title,
                  style: const TextStyle(
                    fontSize: 24,
                    color: navy,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  section.description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, color: Colors.black54),
                ),
                const SizedBox(height: 20),
                const Text(
                  'هنضيف محتويات القسم ووظائفه في الخطوة التالية.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Lesson {
  final String subject;
  final String day;
  final TimeOfDay start;
  final TimeOfDay end;

  const _Lesson({
    required this.subject,
    required this.day,
    required this.start,
    required this.end,
  });
}

class _SectionInfo {
  final String title;
  final IconData icon;
  final Color color;
  final String description;

  const _SectionInfo(this.title, this.icon, this.color, this.description);
}
