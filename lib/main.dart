import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
void main()=>runApp(const App());
class App extends StatelessWidget{const App({super.key});@override Widget build(BuildContext c)=>MaterialApp(debugShowCheckedModeBanner:false,title:'مدرستي',theme:ThemeData(useMaterial3:true,colorScheme:ColorScheme.fromSeed(seedColor:const Color(0xff2878c8),brightness:Brightness.light),scaffoldBackgroundColor:const Color(0xfffff8ed),appBarTheme:const AppBarTheme(backgroundColor:Color(0xffffd166),foregroundColor:Color(0xff173b67),centerTitle:true,elevation:0),cardTheme:CardThemeData(color:Colors.white,elevation:2,margin:const EdgeInsets.symmetric(vertical:6),shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(20)))),home:const SplashScreen());}
// شريط موحد لكل الصفحات الداخلية: زر رئيسية مباشر وزر اتصل بنا.
PreferredSizeWidget _innerPageAppBar(BuildContext context, String title) {
  return AppBar(
    automaticallyImplyLeading: false,
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
    leading: IconButton(
      tooltip: 'الصفحة الرئيسية',
      onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
      icon: const Icon(Icons.home_rounded),
    ),
    actions: [
      IconButton(
        tooltip: 'اتصل بنا',
        onPressed: () => _showContactDialog(context),
        icon: const Icon(Icons.support_agent_rounded, size: 28),
      ),
    ],
  );
}

void _showContactDialog(BuildContext context) {
  showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('اتصل بنا'),
      content: const Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('رقم التواصل: 01067228630'),
          SizedBox(height: 8),
          Text('الخط الساخن: 15888'),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: const Text('إغلاق'),
        ),
      ],
    ),
  );
}

class SplashScreen extends StatefulWidget { const SplashScreen({super.key}); @override State<SplashScreen> createState()=>_SplashScreenState(); }
class _SplashScreenState extends State<SplashScreen> { @override void initState(){ super.initState(); Future.delayed(const Duration(seconds:5),(){ if(mounted) Navigator.pushReplacement(context,MaterialPageRoute(builder:(_)=>const Home())); }); } @override Widget build(BuildContext context)=>Scaffold(body:Container(width:double.infinity,decoration:const BoxDecoration(gradient:LinearGradient(begin:Alignment.topCenter,end:Alignment.bottomCenter,colors:[Color(0xff2878c8),Color(0xff65c6c2)])),child:const Center(child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Icon(Icons.school_rounded,size:112,color:Color(0xffffdf83)),SizedBox(height:18),Text('مدرستي',style:TextStyle(color:Colors.white,fontSize:38,fontWeight:FontWeight.bold)),SizedBox(height:8),Text('رحلتك التعليمية تبدأ هنا',style:TextStyle(color:Colors.white,fontSize:18)),SizedBox(height:24),Icon(Icons.park_rounded,size:48,color:Color(0xffc8f0bd))])))); }
class Home extends StatelessWidget {
  const Home({super.key});

  static const Color navy = Color(0xff173b67);
  static const Color blue = Color(0xff2878c8);
  static const Color coral = Color(0xffff8066);
  static const Color yellow = Color(0xffffd166);
  static const Color mint = Color(0xff65c6a5);

  @override
  Widget build(BuildContext c) {
    final names = ['جدول الحصص','الواجبات','المكتبة التعليمية','الاختبارات','جدول الامتحانات','حسابي'];
    final icons = [Icons.calendar_month_rounded,Icons.assignment_rounded,Icons.local_library_rounded,Icons.quiz_rounded,Icons.event_note_rounded,Icons.person_rounded];
    final colors = [Color(0xff2878c8),Color(0xffdf654d),Color(0xff268b70),Color(0xff7654b5),Color(0xffb87918),Color(0xff327f91)];
    final pages = [const Schedule(),const Homework(),const Library(),const TestsPage(),const ExamSchedulePage(),const ProfilePage()];
    return Scaffold(
      appBar: AppBar(title: const Text('مدرستي',style:TextStyle(fontWeight:FontWeight.bold)),
        leading: const Padding(padding:EdgeInsets.all(10),child:CircleAvatar(backgroundColor:Colors.white,child:Icon(Icons.school_rounded,color:blue))),
        actions:[IconButton(tooltip:'اتصل بنا',onPressed:()=>_showContactDialog(c),icon:const Icon(Icons.support_agent_rounded,size:28))]),
      body: ListView(padding:const EdgeInsets.fromLTRB(16,12,16,24),children:[
        Container(padding:const EdgeInsets.all(20),decoration:BoxDecoration(gradient:const LinearGradient(begin:Alignment.topRight,end:Alignment.bottomLeft,colors:[Color(0xff2878c8),Color(0xff55b8c9)]),borderRadius:BorderRadius.circular(26),boxShadow:[BoxShadow(color:blue.withOpacity(.18),blurRadius:14,offset:const Offset(0,7))]),
          child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
            const Text('أهلاً بك في مدرستي 👋',textAlign:TextAlign.right,style:TextStyle(color:Colors.white,fontSize:23,fontWeight:FontWeight.bold)),
            const SizedBox(height:6),const Text('كل أدواتك الدراسية في مكان واحد',style:TextStyle(color:Colors.white,fontSize:15)),
            const SizedBox(height:12),
            Container(height:112,decoration:BoxDecoration(color:Colors.white.withOpacity(.16),borderRadius:BorderRadius.circular(20)),child:const Stack(alignment:Alignment.center,children:[
              Positioned(bottom:0,left:12,child:Icon(Icons.park_rounded,size:65,color:Color(0xffb9efbd))),
              Positioned(bottom:0,right:12,child:Icon(Icons.park_rounded,size:65,color:Color(0xffb9efbd))),
              Positioned(bottom:0,child:Icon(Icons.school_rounded,size:105,color:Color(0xffffe29a))),
              Positioned(top:8,right:35,child:Icon(Icons.wb_sunny_rounded,size:30,color:Color(0xffffe08a))),
              Positioned(top:15,left:45,child:Icon(Icons.cloud_rounded,size:38,color:Colors.white)),
            ])),
          ])),
        const SizedBox(height:22),
        const Text('أقسام مدرستي',textAlign:TextAlign.right,style:TextStyle(fontSize:21,fontWeight:FontWeight.bold,color:navy)),
        const SizedBox(height:10),
        GridView.builder(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),itemCount:names.length,
          gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,crossAxisSpacing:12,mainAxisSpacing:12,childAspectRatio:1.08),
          itemBuilder:(ctx,i)=>Material(color:colors[i],borderRadius:BorderRadius.circular(22),elevation:3,child:InkWell(borderRadius:BorderRadius.circular(22),onTap:()=>Navigator.push(ctx,MaterialPageRoute(builder:(_)=>pages[i])),child:Padding(padding:const EdgeInsets.all(12),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[
            Container(width:64,height:64,decoration:BoxDecoration(color:Colors.white.withOpacity(.22),shape:BoxShape.circle),child:Icon(icons[i],size:34,color:Colors.white)),
            const SizedBox(height:10),Text(names[i],textAlign:TextAlign.center,style:const TextStyle(fontWeight:FontWeight.bold,color:Colors.white,fontSize:15)),
          ]))))),
        const SizedBox(height:20),
        _footerCard(c),
      ]),
    );
  }

  Widget _footerCard(BuildContext c)=>Container(padding:const EdgeInsets.all(18),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(22),border:Border.all(color:const Color(0xffffd166),width:1.4)),child:Column(children:[
    const Row(mainAxisAlignment:MainAxisAlignment.center,children:[Icon(Icons.account_balance_rounded,color:blue,size:30),SizedBox(width:8),Text('كلية التربية النوعية',style:TextStyle(fontWeight:FontWeight.bold,fontSize:18,color:navy))]),
    const Text('جامعة المنوفية • قسم تكنولوجيا التعليم',textAlign:TextAlign.center,style:TextStyle(color:Colors.black54)),
    const SizedBox(height:12),const Divider(),
    const Text('إشراف',style:TextStyle(fontWeight:FontWeight.bold,color:blue,fontSize:16)),
    const Text('د. إسلام قنديل',style:TextStyle(fontWeight:FontWeight.w600)),
    const SizedBox(height:8),const Text('إعداد الطلاب',style:TextStyle(fontWeight:FontWeight.bold,color:blue,fontSize:16)),
    const Text('رقية مجدي سلام • آية أيمن سليمان\nفرحة مصطفى • منة علاء',textAlign:TextAlign.center,style:TextStyle(height:1.8)),
    const SizedBox(height:10),
    OutlinedButton.icon(onPressed:()=>_showContactDialog(c),icon:const Icon(Icons.call_rounded),label:const Text('اتصل بنا')),
    const Text('رقم التواصل: 01067228630',style:TextStyle(fontWeight:FontWeight.w600)),
    const Text('الخط الساخن: 15888',style:TextStyle(fontWeight:FontWeight.w600)),
    const SizedBox(height:8),const Text('© 2026 مدرستي - جميع الحقوق محفوظة',style:TextStyle(fontSize:11,color:Colors.black45)),
  ]));

  static void _contact(BuildContext c){showDialog(context:c,builder:(d)=>AlertDialog(title:const Text('اتصل بنا'),content:const Column(mainAxisSize:MainAxisSize.min,crossAxisAlignment:CrossAxisAlignment.start,children:[Text('رقم التواصل: 01067228630'),SizedBox(height:8),Text('الخط الساخن: 15888')]),actions:[TextButton(onPressed:()=>Navigator.pop(d),child:const Text('إغلاق'))]));}
}
class Info extends StatelessWidget{final String name;const Info(this.name,{super.key});@override Widget build(BuildContext c)=>Scaffold(appBar:_innerPageAppBar(c,name),body:Center(child:Text('$name - سيتم إضافة المحتوى هنا')));}
class Slot{String subject,day,start,end;Slot(this.subject,this.day,this.start,this.end);}
class Schedule extends StatefulWidget{const Schedule({super.key});@override State<Schedule> createState()=>_ScheduleState();}
class _ScheduleState extends State<Schedule> {
  final data = <Slot>[];
  final days = ['الأحد', 'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس'];

  Future<void> edit([int? i]) async {
    final old = i == null ? null : data[i];
    final s = TextEditingController(text: old?.subject ?? '');
    final a = TextEditingController(text: old?.start ?? '08:00');
    final b = TextEditingController(text: old?.end ?? '09:00');
    String day = old?.day ?? days[0];

    final ok = await showDialog<bool>(
      context: context,
      builder: (d) => StatefulBuilder(
        builder: (c, setD) => AlertDialog(
          title: Text(old == null ? 'إضافة حصة' : 'تعديل الحصة'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: s, decoration: const InputDecoration(labelText: 'اسم المادة')),
              DropdownButtonFormField<String>(
                value: day,
                items: days.map((x) => DropdownMenuItem(value: x, child: Text(x))).toList(),
                onChanged: (v) => setD(() => day = v ?? days[0]),
              ),
              TextField(controller: a, decoration: const InputDecoration(labelText: 'وقت البداية')),
              TextField(controller: b, decoration: const InputDecoration(labelText: 'وقت النهاية')),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(d, false), child: const Text('إلغاء')),
            FilledButton(onPressed: () => Navigator.pop(d, true), child: const Text('حفظ')),
          ],
        ),
      ),
    );

    if (ok == true && s.text.trim().isNotEmpty && a.text.trim().isNotEmpty && b.text.trim().isNotEmpty) {
      setState(() {
        if (i == null) {
          data.add(Slot(s.text.trim(), day, a.text.trim(), b.text.trim()));
        } else {
          data[i] = Slot(s.text.trim(), day, a.text.trim(), b.text.trim());
        }
      });
    }
    s.dispose();
    a.dispose();
    b.dispose();
  }

  @override
  Widget build(BuildContext c) {
    return Scaffold(
      appBar: _innerPageAppBar(c, 'جدول الحصص'),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => edit(),
        icon: const Icon(Icons.add),
        label: const Text('إضافة حصة'),
      ),
      body: data.isEmpty
          ? const Center(child: Text('لم تتم إضافة حصص بعد'))
          : ListView(
              children: days.map((d) {
                final daySlots = data.where((x) => x.day == d).toList();
                if (daySlots.isEmpty) return const SizedBox.shrink();
                return Column(
                  children: [
                    ListTile(
                      title: Text(d, style: const TextStyle(fontWeight: FontWeight.bold)),
                      tileColor: const Color(0xffe5eefc),
                    ),
                    ...daySlots.map((x) {
                      final index = data.indexOf(x);
                      return Card(
                        child: ListTile(
                          title: Text(x.subject),
                          subtitle: Text('${x.start} - ${x.end}'),
                          trailing: PopupMenuButton<String>(
                            onSelected: (v) {
                              if (v == 'e') edit(index);
                              if (v == 'd') setState(() => data.removeAt(index));
                            },
                            itemBuilder: (_) => const [
                              PopupMenuItem(value: 'e', child: Text('تعديل')),
                              PopupMenuItem(value: 'd', child: Text('حذف')),
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                );
              }).toList(),
            ),
    );
  }
}
class Work{String subject,details,due,status;Work(this.subject,this.details,this.due,this.status);}
class Homework extends StatefulWidget{const Homework({super.key});@override State<Homework> createState()=>_HomeworkState();}
class _HomeworkState extends State<Homework>{final data=<Work>[];String filter='الكل';Future<void> edit([int? i])async{final old=i==null?null:data[i];final s=TextEditingController(text:old?.subject??'');final d=TextEditingController(text:old?.details??'');final due=TextEditingController(text:old?.due??'');String status=old?.status??'لم يبدأ';final ok=await showDialog<bool>(context:context,builder:(ctx)=>StatefulBuilder(builder:(c,setD)=>AlertDialog(title:Text(old==null?'إضافة واجب':'تعديل واجب'),content:Column(mainAxisSize:MainAxisSize.min,children:[TextField(controller:s,decoration:const InputDecoration(labelText:'المادة')),TextField(controller:d,decoration:const InputDecoration(labelText:'تفاصيل الواجب'),maxLines:2),TextField(controller:due,decoration:const InputDecoration(labelText:'موعد التسليم')),DropdownButtonFormField(value:status,items:['لم يبدأ','جاري','تم'].map((x)=>DropdownMenuItem(value:x,child:Text(x))).toList(),onChanged:(v)=>setD(()=>status=v??'لم يبدأ'))]),actions:[TextButton(onPressed:()=>Navigator.pop(ctx,false),child:const Text('إلغاء')),FilledButton(onPressed:()=>Navigator.pop(ctx,true),child:const Text('حفظ'))])));if(ok==true&&s.text.trim().isNotEmpty&&d.text.trim().isNotEmpty&&due.text.trim().isNotEmpty)setState(()=>i==null?data.add(Work(s.text.trim(),d.text.trim(),due.text.trim(),status)):data[i]=Work(s.text.trim(),d.text.trim(),due.text.trim(),status));s.dispose();d.dispose();due.dispose();} @override Widget build(BuildContext c){final shown=data.where((x)=>filter=='الكل'||x.status==filter).toList();return Scaffold(appBar:_innerPageAppBar(c,'الواجبات'),floatingActionButton:FloatingActionButton.extended(onPressed:()=>edit(),icon:const Icon(Icons.add),label:const Text('إضافة واجب')),body:Column(children:[Padding(padding:const EdgeInsets.all(12),child:DropdownButtonFormField(value:filter,items:['الكل','لم يبدأ','جاري','تم'].map((x)=>DropdownMenuItem(value:x,child:Text(x))).toList(),onChanged:(v)=>setState(()=>filter=v??'الكل'))),Expanded(child:shown.isEmpty?const Center(child:Text('لا توجد واجبات')):ListView(children:shown.map((x){final i=data.indexOf(x);return Card(child:ListTile(title:Text(x.subject),subtitle:Text('${x.details}\\nالتسليم: ${x.due}\\nالحالة: ${x.status}'),isThreeLine:true,trailing:PopupMenuButton(onSelected:(v){if(v=='e')edit(i);if(v=='d')setState(()=>data.removeAt(i));},itemBuilder:(_)=>const [PopupMenuItem(value:'e',child:Text('تعديل')),PopupMenuItem(value:'d',child:Text('حذف'))])));}).toList()))]));}}
class Lesson{final String title,explain;final List<String> points,questions;const Lesson(this.title,this.explain,this.points,this.questions);}
class Unit{final String title;final List<Lesson> lessons;const Unit(this.title,this.lessons);}
class Subject{final String title;final IconData icon;final Color color;final List<Unit> units;const Subject(this.title,this.icon,this.color,this.units);}
const subjects=<Subject>[
Subject('اللغة العربية',Icons.menu_book,Color(0xff3978c8),[
Unit('الوحدة الأولى: قيم تحمي شبابنا',[
Lesson('آداب التعامل مع الوالدين','يقوم التعامل مع الوالدين على الاحترام والتقدير وحسن الاستماع؛ فهما صاحبا فضل كبير في الرعاية والتوجيه. يظهر البر في الكلام الطيب والمساعدة وتنفيذ ما يطلبانه في المعروف، وتجنب رفع الصوت أو المقاطعة. ويمكن التعبير عن الرأي المختلف بأدب وهدوء دون إساءة.', ['استخدام ألفاظ مهذبة ونبرة هادئة.','الإنصات وعدم المقاطعة.','المساعدة وتحمل المسؤولية.'],['اذكر سلوكين يدلان على بر الوالدين.','كيف تناقش رأيًا مختلفًا بأدب؟']),
Lesson('أغلى من الذهب','يعرض النص قيمة العلم والأخلاق والعمل الصالح؛ فالأشياء المادية قد تفقد قيمتها، أما المعرفة والخلق الحسن فينفعان الإنسان والمجتمع. ولا تقاس قيمة الإنسان بما يملكه فقط، بل بما يقدمه من خير وما يتحلى به من أمانة وصدق واحترام. عند القراءة نحدد الفكرة العامة ثم نستخرج الأدلة والقيم من العبارات.', ['تحديد الفكرة الرئيسة والأفكار الفرعية.','استخراج القيم من النص.','الاستدلال بعبارات النص.'],['ما القيمة التي يبرزها النص؟','لماذا قد يكون العلم أغلى من المال؟']),
Lesson('اسم الفاعل','اسم الفاعل اسم مشتق يدل على من قام بالفعل أو اتصف به. يصاغ من الفعل الثلاثي غالبًا على وزن فاعل، مثل كتب: كاتب، وجلس: جالس. ومن غير الثلاثي نأتي بالمضارع ثم نبدل حرف المضارعة ميمًا مضمومة ونكسر ما قبل الآخر، مثل أكرم: مُكرِم.', ['من الثلاثي على وزن فاعل.','من غير الثلاثي بميم مضمومة وكسر ما قبل الآخر.','أمثلة: حافظ، معلّم، مستخرج.'],['صغ اسم الفاعل من لعب وانتصر.','استخرج اسم الفاعل من: الطالب مجتهد.']),
Lesson('الألف اللينة','الألف اللينة ألف ساكنة مفتوح ما قبلها، وتأتي في وسط الكلمة أو آخرها. تكتب في وسط الأسماء والأفعال ألفًا قائمة غالبًا، مثل قال ونام. وفي آخر الكلمة قد تكتب قائمة أو على صورة ياء غير منقوطة، مثل عصا وهدى. ويساعد الرجوع إلى أصل الألف أو تثنية الاسم في معرفة الرسم.', ['في آخر الكلمة تكتب ا أو ى.','أمثلة: دعا، رمى، فتى، عصا.','يرجع إلى أصل الكلمة لمعرفة الرسم.'],['حدد صورة الألف في هدى وسما ورمى.','اكتب مثالين لألف لينة في وسط الكلمة.'])]),
Unit('مهارات القراءة والتعبير',[Lesson('فهم النص وتحليل الأفكار','لفهم نص القراءة نحدد موضوعه العام، ثم نستخرج الفكرة الرئيسة في كل فقرة. نحدد معاني الكلمات من سياقها، ونميز بين الحقيقة والرأي، ونستدل على الإجابة من النص. ويمكن تلخيص النص في جمل قليلة تحافظ على معناه دون نقل عباراته كاملة.',['قراءة العنوان.','تحديد الفكرة والدليل.','تلخيص المعنى بأسلوبك.'],['ما الفرق بين الفكرة الرئيسة والتفصيل؟','لماذا نستشهد بالنص؟']),Lesson('كتابة فقرة مترابطة','تتكون الفقرة من جملة افتتاحية توضح الموضوع، وجمل شارحة تقدم أسبابًا أو أمثلة، ثم جملة ختامية تلخص الفكرة. نستخدم أدوات ربط مثل لذلك، بالإضافة إلى ذلك، ومن ناحية أخرى. ويجب مراجعة علامات الترقيم والإملاء وترتيب الأفكار قبل تسليم الكتابة.',['فكرة واحدة واضحة.','ترتيب منطقي للجمل.','مراجعة الإملاء والترقيم.'],['ما وظيفة الجملة الافتتاحية؟','اذكر أداة ربط مناسبة.'])])]),
Subject('اللغة الإنجليزية',Icons.language,Color(0xff159b88),[
Unit('Unit 1: Personal Identity',[Lesson('Talking about personal identity','Personal identity includes details that describe a person, such as interests, skills, values and experiences. When introducing yourself, use clear sentences. “I enjoy reading” describes an interest, while “I am patient” describes a quality. Respect that people may have different backgrounds and interests.',['Use present simple for facts and habits.','Use adjectives to describe qualities.','Ask polite questions.'],['Write two sentences introducing yourself.','What is the difference between a skill and an interest?'])]),
Unit('Unit 2: Staying Connected',[Lesson('Communication in everyday life','Communication means sharing information, ideas and feelings. It can happen face to face or through digital tools. Good communication depends on listening, choosing suitable words and checking that the message is understood. Online messages should be respectful and clear because the reader cannot always hear the speaker’s tone.',['Listen before replying.','Choose a suitable communication method.','Keep messages respectful.'],['Name two ways people communicate.','Why can a written message be misunderstood?'])]),
Unit('Unit 3: Artificial Intelligence',[Lesson('Understanding artificial intelligence','Artificial intelligence (AI) develops computer systems able to perform tasks such as recognizing patterns, understanding language or making predictions. AI systems learn patterns from data, but their answers are not automatically correct. People should check important information and use AI responsibly.',['AI works with data and patterns.','AI can support learning.','Human review is important.'],['What is AI in simple words?','Why should AI information be checked?'])]),
Unit('Unit 4: Screen Time',[Lesson('Using screens wisely','Screen time is time spent using phones, computers, tablets or televisions. Digital devices support learning and communication, but long periods without breaks may affect comfort and routines. A balanced plan includes study, movement, sleep, hobbies and family time.',['Take regular breaks.','Choose useful content.','Balance online and offline activities.'],['Mention two benefits of screens.','Suggest one way to organize screen time.'])]),
Unit('Unit 5: Design Thinking',[Lesson('Solving problems through design thinking','Design thinking solves problems by understanding the people who experience them. The process includes empathizing, defining the problem, generating ideas, making a prototype and testing it. Feedback helps improve the solution. A prototype is an early model, not necessarily the final product.',['Understand users’ needs.','Create possible ideas.','Test and improve the prototype.'],['What is a prototype?','Why is feedback useful?'])]),
Unit('Unit 6: Why Do We Like Stories?',[Lesson('Stories and their elements','Stories help people imagine events, understand feelings and learn from experiences. Most stories include characters, setting, events and a problem. The plot is the sequence of events, while the theme is the deeper idea or message. Readers support interpretations with details from the story.',['Character: who takes part.','Setting: where and when.','Theme: the central message.'],['What is the difference between plot and theme?','Name three story elements.'])])]),
Subject('الرياضيات',Icons.calculate,Color(0xff8a63c7),[
Unit('الأعداد والعمليات عليها',[Lesson('قوى القوى','عند رفع قوة إلى قوة أخرى نضرب الأسين مع الاحتفاظ بالأساس؛ (a^m)^n = a^(m×n). مثال: (2^3)^2 = 2^6. ويجب التمييز بين قوة القوة وضرب قوتين لهما الأساس نفسه؛ ففي الضرب نجمع الأسس، وفي قوة القوة نضربهما.',['قوة القوة: نضرب الأسس.','ضرب قوتين لهما الأساس نفسه: نجمع الأسس.'],['بسّط (3^2)^4.','ما الفرق بين 2^3×2^4 و(2^3)^4؟']),Lesson('المعادلات الأسية','المعادلة الأسية يظهر فيها المتغير في الأس. نكتب الطرفين على أساس واحد، ثم نساوي الأسس إذا كان الأساس نفسه وموجبًا ولا يساوي واحدًا. مثال 2^(x+1)=2^5، إذن x=4. نتحقق بالتعويض في المعادلة الأصلية.',['اكتب الطرفين على أساس واحد.','ساوِ الأسس في الشروط المناسبة.','تحقق من الحل.'],['حل 3^x=3^4.','حل 2^(x+2)=2^7.'])]),
Unit('الجبر',[Lesson('الدالة التربيعية','الدالة التربيعية على الصورة f(x)=ax²+bx+c حيث a لا يساوي صفرًا. تمثيلها البياني قطع مكافئ؛ يفتح لأعلى إذا كان a موجبًا ولأسفل إذا كان سالبًا. يحدد الرأس نقطة القيمة العظمى أو الصغرى، ويساعد محور التماثل في رسم المنحنى.',['الصورة العامة ax²+bx+c.','إشارة a تحدد اتجاه الفتح.','الرأس يمثل قيمة قصوى أو صغرى.'],['ما شكل التمثيل البياني؟','ماذا يحدث إذا كانت a سالبة؟']),Lesson('أصفار دوال كثيرات الحدود','صفر الدالة قيمة x التي تجعل الدالة تساوي صفرًا. لإيجاد الأصفار نحل f(x)=0 باستخدام التحليل أو القانون العام للمعادلة التربيعية. وتمثل الأصفار الحقيقية نقاط تقاطع المنحنى مع محور السينات.',['الصفر يحقق f(x)=0.','التحليل يساعد على إيجاد الجذور.'],['أوجد أصفار x²−9.','ماذا تمثل الأصفار بيانيًا؟']),Lesson('الكسور الجبرية النسبية ومجالها','الكسر الجبري النسبي كسر بسطه ومقامه كثيرتا حدود، ويشترط ألا يساوي المقام صفرًا. لتحديد المجال نستبعد القيم التي تصفر المقام. مثال: في 1/(x−3) تكون x=3 غير مسموح بها، ويظل القيد قائمًا حتى بعد الاختصار.',['المقام لا يساوي صفرًا.','حدد القيم المستبعدة قبل الاختصار.'],['حدد مجال 1/(x+2).','لماذا لا يجوز أن يكون المقام صفرًا؟']),Lesson('العمليات على الكسور الجبرية','في الضرب نضرب البسوط والمقامات ثم نختصر بعد التحليل. في القسمة نضرب في مقلوب الكسر الثاني. أما الجمع والطرح فيتطلبان مقامًا مشتركًا، مع مراعاة القيم الممنوعة من المقامات الأصلية.',['حلل قبل الاختصار.','في القسمة استخدم المقلوب.','في الجمع أوجد مقامًا مشتركًا.'],['ما الخطوة الأولى قبل الاختصار؟','كيف نحول القسمة إلى ضرب؟'])]),
Unit('الهندسة',[Lesson('تشابه المضلعات والمثلثات','يتشابه مضلعان إذا تساوت الزوايا المتناظرة وكانت الأضلاع المتناظرة متناسبة. ويمكن إثبات تشابه مثلثين بتساوي زاويتين متناظرتين أو بتناسب الأضلاع في الحالات المناسبة. معامل التشابه نسبة ضلع إلى الضلع المناظر.',['الزوايا المتناظرة متساوية.','الأضلاع المتناظرة متناسبة.'],['ما شرطان لتشابه مضلعين؟','ماذا يعني معامل تشابه 2؟']),Lesson('التمدد','التمدد تحويل هندسي ينتج صورة مشابهة، ويحدد بمركز ومعامل قياس. إذا كان المعامل أكبر من واحد تكبر الصورة، وإذا كان بين صفر وواحد تصغر. تبقى الزوايا محفوظة وتتغير الأطوال بنسبة ثابتة.',['يحدد بمركز ومعامل قياس.','الزوايا لا تتغير.','الأطوال تتغير بنسبة ثابتة.'],['ماذا يحدث للأطوال إذا كان المعامل 3؟','ما الفرق بين 2 و0.5؟']),Lesson('النسب المثلثية للزاوية الحادة','في المثلث القائم: جيب الزاوية يساوي المقابل على الوتر، وجيب التمام يساوي المجاور على الوتر، والظل يساوي المقابل على المجاور. نحدد موضع الزاوية أولًا ثم نختار النسبة المناسبة.',['جا=المقابل/الوتر.','جتا=المجاور/الوتر.','ظا=المقابل/المجاور.'],['أي نسبة تستخدم المقابل والوتر؟','إذا كان المقابل 3 والمجاور 4 فما الظل؟']),Lesson('النسب المثلثية للزوايا الخاصة','للزوايا 30 و45 و60 درجة قيم ثابتة للنسب المثلثية. يمكن تذكر القيم من المثلثات الخاصة أو جدول النسب، وعند استخدام الآلة الحاسبة يجب التأكد من ضبطها على الدرجات.',['احفظ قيم الزوايا كما بالجدول.','حدد النسبة المطلوبة.','تأكد من وضع DEG.'],['ما الزوايا الخاصة الشائعة؟','لماذا نضبط الآلة على DEG؟']),Lesson('ميلا المستقيمين المتوازيين والمتعامدين','إذا كان مستقيمان متوازيين وغير رأسيين فإن ميليهما متساويان. وإذا كانا متعامدين وكان الميلان معرفين فإن حاصل ضربهما يساوي −1. تساعد هذه القواعد على تحديد التوازي والتعامد دون رسم دقيق.',['المتوازيان لهما الميل نفسه.','ميلا المتعامدين حاصل ضربهما −1.'],['إذا كان ميل مستقيم 2 فما ميل العمودي عليه؟','ما علاقة ميلي المتوازيين؟']),Lesson('معادلة الخط المستقيم','من أشهر صور المعادلة ص=م س+ب؛ م هو الميل وب الجزء المقطوع من محور الصادات. يحسب الميل من التغير الرأسي على التغير الأفقي بين نقطتين. الميل الموجب يجعل المستقيم صاعدًا من اليسار إلى اليمين والسالب يجعله هابطًا.',['الميل=فرق الصادات/فرق السينات.','ب يحدد التقاطع مع محور الصادات.'],['ماذا يمثل الميل؟','اكتب معادلة ميلها 2 وتقطع محور الصادات عند 3.'])]),
Unit('الإحصاء',[Lesson('مقاييس التشتت','توضح مقاييس التشتت مدى انتشار البيانات. المدى هو الفرق بين أكبر قيمة وأصغر قيمة ويعطي فكرة سريعة عن الانتشار. توجد مقاييس أخرى مثل الانحراف المتوسط والانحراف المعياري وفق ما يدرسه المنهج. كلما زاد التشتت كانت القيم أكثر تباعدًا عادة.',['المدى=أكبر قيمة−أصغر قيمة.','التشتت يصف انتشار البيانات.'],['أوجد المدى للقيم 3،5،8،10.','ماذا يعني ارتفاع التشتت؟'])])]),
Subject('العلوم',Icons.science,Color(0xffe49a36),[
Unit('التفاعلات الكيميائية وآثارها البيئية',[Lesson('أنواع التفاعلات الكيميائية','التفاعل الكيميائي تحول مواد متفاعلة إلى مواد جديدة تختلف في خواصها. من أنواعه الاتحاد والتحلل والإحلال البسيط والمزدوج. تكتب التفاعلات في معادلات يجب موازنتها بحيث يتساوى عدد ذرات كل عنصر في الطرفين وفق قانون حفظ الكتلة.',['الاتحاد: مواد تتحد.','التحلل: مادة تتفكك.','المعادلة الموزونة تحقق حفظ الذرات.'],['ما التفاعل الكيميائي؟','لماذا نوازن المعادلات؟']),Lesson('الاحتراق والتلوث البيئي','الاحتراق تفاعل بين مادة والأكسجين وينتج طاقة. في الاحتراق الكامل تتكون غالبًا مواد مثل ثاني أكسيد الكربون وبخار الماء، أما غير الكامل فقد ينتج أول أكسيد الكربون الضار. بعض نواتج الاحتراق تلوث الهواء، وتساعد كفاءة الوقود والطاقة النظيفة على تقليل الأثر البيئي.',['الاحتراق يحتاج وقودًا وأكسجينًا وحرارة.','أول أكسيد الكربون غاز سام.'],['ما الفرق بين الاحتراق الكامل وغير الكامل؟','اذكر إجراء يقلل التلوث.']),Lesson('التدخين ومخاطره','يحتوي دخان التبغ على مواد ضارة تؤثر في الجهاز التنفسي والدورة الدموية، وقد تزيد مخاطر أمراض خطيرة. ولا يقتصر الضرر على المدخن؛ فاستنشاق الدخان المحيط قد يؤذي الآخرين. تقوم الوقاية على المعرفة ورفض ضغط الأقران وطلب دعم الكبار.',['التدخين يضر الرئتين والقلب.','التدخين السلبي يضر المحيطين.'],['ما التدخين السلبي؟','اذكر جهازين يتأثران بالتدخين.'])]),
Unit('الكهربية والمغناطيسية',[Lesson('التيار الكهربي','التيار الكهربي معدل تدفق الشحنة خلال موصل. يقاس بالأمبير، وفرق الجهد بالفولت. يحتاج مرور التيار إلى مسار مغلق ومصدر للطاقة وموصلات مناسبة. تساعد معرفة العلاقة بين الجهد والتيار والمقاومة على تفسير الدوائر.',['وحدة التيار الأمبير.','وحدة فرق الجهد الفولت.','الدائرة المفتوحة لا يمر بها تيار مستمر.'],['ما شرط مرور التيار؟','بأي وحدة يقاس؟']),Lesson('الدوائر الكهربية','تتكون الدائرة من مصدر وأسلاك وعنصر مستهلك ومفتاح. في التوالي يمر التيار في مسار واحد، وفي التوازي توجد فروع متعددة. يؤثر نوع التوصيل في توزيع التيار والجهد وفي عمل الأجهزة عند تعطل أحد الفروع.',['التوالي مسار واحد.','التوازي أكثر من فرع.','المفتاح يفتح ويغلق الدائرة.'],['ما الفرق بين التوالي والتوازي؟','ماذا يحدث عند فتح المفتاح؟']),Lesson('القوى الكهربية والمغناطيسية','الشحنات المتشابهة تتنافر والمختلفة تتجاذب. للمغناطيس قطبان شمالي وجنوبي؛ الأقطاب المتشابهة تتنافر والمختلفة تتجاذب. ويمكن للتيار الكهربي أن ينتج مجالًا مغناطيسيًا حول موصل.',['الشحنات المتشابهة تتنافر.','الأقطاب المختلفة تتجاذب.','للتيار تأثير مغناطيسي.'],['ماذا يحدث بين شحنتين مختلفتين؟','ما قطبا المغناطيس؟'])]),
Unit('تنوع الصفات في الكائنات الحية',[Lesson('الوراثة وتنوع الصفات','الوراثة انتقال بعض الصفات من الآباء إلى الأبناء عن طريق المادة الوراثية. تحمل الجينات معلومات تسهم في تحديد الصفات، وقد تتأثر بعض الصفات بالبيئة أيضًا. يؤدي اختلاف الجينات والخلط الوراثي إلى تنوع أفراد النوع الواحد، وهو تنوع مهم لبقاء الجماعات.',['الجينات تحمل معلومات وراثية.','تنتقل صفات بين الأجيال.','تتأثر صفات بالوراثة والبيئة.'],['ما دور الجينات؟','لماذا يختلف أفراد النوع الواحد؟']),Lesson('الانتخاب الطبيعي والصناعي','الانتخاب الطبيعي يحدث عندما تكون صفات موروثة أكثر ملاءمة للبيئة فيزيد بقاء أصحابها وتكاثرهم. أما الانتخاب الصناعي فيتم باختيار الإنسان أفرادًا تحمل صفات يرغب في إكثارها، مثل زيادة إنتاج محصول. يختلف مصدر الاختيار في الحالتين.',['الطبيعي مرتبط بالبيئة.','الصناعي بتدخل الإنسان.'],['ما الفرق بينهما؟','اذكر مثالًا للانتخاب الصناعي.'])]),
Unit('تاريخ كوكب الأرض',[Lesson('السجل الحفري','الحفريات بقايا أو آثار كائنات عاشت في الماضي الجيولوجي وحفظت في الصخور. تساعد العلماء على معرفة أشكال الحياة والبيئات القديمة ومقارنة أعمار الطبقات الصخرية. وهي دليل علمي يفسر مع أدلة أخرى.',['الحفريات بقايا أو آثار حياة قديمة.','توجد غالبًا في الصخور الرسوبية.'],['ما الحفرية؟','كيف تساعد في دراسة تاريخ الأرض؟']),Lesson('الأزمنة الجيولوجية','يقسم العلماء تاريخ الأرض إلى وحدات زمنية اعتمادًا على تغيرات الصخور والحفريات والأحداث الكبرى. يساعد التقسيم على ترتيب الأحداث وفهم ظهور الكائنات وانقراضها والتغيرات التي مرت بها القارات والمناخ.',['التقسيم ينظم تاريخ الأرض.','يعتمد على الصخور والحفريات.'],['لماذا يقسم العلماء تاريخ الأرض؟','اذكر دليلين يستخدمهما العلماء.'])])]),
Subject('الدراسات الاجتماعية',Icons.public,Color(0xffdb6c78),[
Unit('العالم الجديد',[Lesson('موقع ومظاهر سطح قارات العالم الجديد','يقصد بالعالم الجديد الأمريكتان: أمريكا الشمالية وأمريكا الجنوبية. يختلف موقعهما بالنسبة لدوائر العرض والمحيطات، وينعكس ذلك على المناخ والموارد. وتتنوّع مظاهر السطح بين الجبال والهضاب والسهول والأنهار، مما يؤثر في توزيع السكان والزراعة والنقل.',['العالم الجديد يضم القارتين الأمريكيتين.','التضاريس تؤثر في الأنشطة.'],['ما القارتان؟','كيف تؤثر التضاريس في السكان؟']),Lesson('الحضارات القديمة في الأمريكتين','نشأت في الأمريكتين حضارات قديمة مثل المايا والأزتك والإنكا، وامتلكت نظمًا للزراعة والإدارة والعمارة والمعرفة. تكشف آثارها عن قدرة الإنسان على التكيف مع البيئة وبناء مجتمعات منظمة.',['المايا والأزتك والإنكا حضارات قديمة.','تنوعت إنجازاتها في الزراعة والعمارة.'],['اذكر حضارتين.','ما المجالات التي برزت فيها؟']),Lesson('الكشوف الجغرافية','ارتبطت الكشوف الأوروبية برحلات بحرية بحثًا عن طرق تجارية وموارد جديدة. زادت الرحلات الاتصال بين القارات، لكنها صاحبتها آثار على السكان الأصليين مثل السيطرة على الأراضي وانتشار الأمراض والاستغلال. لذلك تدرس من جوانبها المختلفة.',['الدوافع شملت التجارة والطرق الجديدة.','تأثر السكان الأصليون.'],['اذكر دافعًا للكشوف.','اذكر أثرًا على السكان الأصليين.'])]),
Unit('مصر في عصر محمد علي وخلفائه',[Lesson('تولية محمد علي حكم مصر','تولى محمد علي حكم مصر سنة 1805 بعد فترة من الاضطراب والصراع على السلطة. عمل على تثبيت حكمه وبناء إدارة مركزية، واستعان بإجراءات سياسية وعسكرية واقتصادية لتقوية الدولة.',['تولى الحكم عام 1805.','سعى لتقوية السلطة المركزية.'],['في أي عام تولى الحكم؟','اذكر إجراء لتثبيت حكمه.']),Lesson('محمد علي وبناء الدولة الحديثة','اهتم محمد علي بتحديث الجيش وإنشاء المدارس وإرسال البعثات وتطوير الصناعات والري والزراعة. هدفت الإجراءات إلى بناء دولة قوية، لكنها ارتبطت أيضًا بزيادة سيطرة الدولة على الاقتصاد والمجتمع.',['تحديث الجيش والتعليم والإدارة.','تطوير الزراعة والصناعة والري.'],['اذكر مجالين للتحديث.','ما الهدف من بناء مؤسسات حديثة؟']),Lesson('مصر في عصر خلفاء محمد علي','شهدت مصر في عهد خلفائه تغيرات سياسية واقتصادية، وتأثرت علاقتها بأوروبا بالديون ومشروعات التحديث. تساعد دراسة هذه الفترة على فهم الظروف التي مهدت لتزايد التدخل الأجنبي ثم الاحتلال البريطاني.',['تغيرت الأوضاع السياسية والاقتصادية.','ازداد التدخل الأوروبي مع الديون.'],['كيف أثرت الديون في القرار المصري؟','لماذا نربط الحدث بأسبابه؟'])]),
Unit('النظم البيئية في العالم الجديد',[Lesson('نظم الغابات والحشائش','تختلف النظم البيئية حسب المناخ والتربة والمياه. تنتشر الغابات حيث تلائم الظروف نمو الأشجار، بينما تسود الحشائش في مناطق أقل مطرًا. ويؤدي قطع الأشجار والرعي الجائر إلى اختلال التوازن البيئي.',['المناخ يؤثر في الغطاء النباتي.','الغابات والحشائش موائل للكائنات.'],['ما عوامل توزيع النبات؟','اذكر خطرًا يهدد الغابات.']),Lesson('النظم البيئية الصحراوية والمائية','تتميز الصحارى بندرة المياه وتكيف الكائنات مع الجفاف، مثل الجذور الممتدة أو الأوراق الصغيرة. وتشمل النظم المائية المياه العذبة والمالحة، وتعيش فيها كائنات تتكيف مع خصائص الماء والضوء والأكسجين. ويهدد التلوث هذه البيئات.',['كائنات الصحراء تتكيف مع قلة الماء.','النظم المائية عذبة أو مالحة.'],['اذكر تكيفًا للنبات الصحراوي.','ما الفرق بين الماء العذب والمالح؟']),Lesson('التغير المناخي','التغير المناخي تغير طويل الأمد في درجات الحرارة وأنماط الطقس. تؤدي زيادة غازات الدفيئة إلى احتجاز مزيد من الحرارة. وقد يتغير المطر ويرتفع مستوى البحار وتتأثر المواطن الطبيعية والزراعة. يساعد تقليل الانبعاثات والتكيف على الحد من بعض الآثار.',['غازات الدفيئة تحتجز الحرارة.','تتأثر النظم البيئية والزراعة.'],['ما التغير المناخي؟','اذكر أثرين له.'])]),
Unit('الحركة الوطنية ضد الاحتلال',[Lesson('الثورة العرابية والاحتلال البريطاني','نشأت الثورة العرابية في سياق مطالب سياسية وعسكرية واجتماعية مرتبطة بالعدل والمشاركة ومقاومة النفوذ الأجنبي. انتهت المواجهة بتدخل بريطانيا واحتلال مصر عام 1882. ويساعد تحليل المرحلة على فهم العلاقة بين الأزمات الداخلية والتدخل الخارجي.',['ارتبطت الثورة بمطالب الإصلاح.','بدأ الاحتلال البريطاني عام 1882.'],['في أي عام بدأ الاحتلال؟','اذكر مطلبًا للثورة.']),Lesson('مصطفى كامل ومحمد فريد','عمل مصطفى كامل ومحمد فريد على تنمية الوعي الوطني ومقاومة الاحتلال بوسائل سياسية وصحفية وتعليمية. أسهمت الصحافة والخطابة والتنظيم السياسي في نشر أفكار الاستقلال، وتوضح التجربة أهمية الوعي والعمل المنظم.',['استخدمت الحركة الصحافة والخطابة.','ركزت على الاستقلال والوعي الوطني.'],['اذكر وسيلتين للحركة الوطنية.','كيف تساعد الصحافة في نشر الوعي؟'])])]),
Subject('تكنولوجيا المعلومات والاتصالات',Icons.computer,Color(0xff527c91),[
Unit('الذكاء الاصطناعي ولغات البرمجة',[Lesson('التفكير الحاسوبي','التفكير الحاسوبي أسلوب منظم لتحويل المشكلة إلى خطوات قابلة للتنفيذ. يبدأ بتفكيك المشكلة إلى أجزاء، ثم اكتشاف الأنماط والتجريد والتركيز على المعلومات المهمة، وأخيرًا تصميم خوارزمية واضحة. وهو طريقة تفكير مفيدة حتى دون استخدام الحاسوب.',['التفكيك يقسم المشكلة.','اكتشاف الأنماط والتجريد.','الخوارزمية خطوات مرتبة.'],['ما تفكيك المشكلة؟','ما فائدة الخوارزمية؟']),Lesson('خوارزميات الذكاء الاصطناعي','الخوارزمية خطوات لمعالجة بيانات والوصول إلى نتيجة. تتعلم بعض نماذج الذكاء الاصطناعي أنماطًا من أمثلة، ثم تستخدمها للتصنيف أو التوقع. تعتمد الجودة على البيانات وطريقة بناء النموذج، وقد تحدث أخطاء أو تحيزات لذلك يلزم التقييم البشري.',['الخوارزمية خطوات منظمة.','النموذج يتعلم من البيانات.','جودة البيانات تؤثر في النتيجة.'],['ما الفرق بين الخوارزمية والبيانات؟','لماذا نراجع النتائج؟']),Lesson('السلاسل والقوائم في Python','السلسلة النصية String مجموعة حروف ورموز تكتب بين اقتباسين. القائمة List تجمع عناصر داخل أقواس مربعة، ويمكن الوصول إلى العنصر بفهرس يبدأ من الصفر. append تضيف عنصرًا، وlen تحسب عدد العناصر.',['String تخزن نصًا.','List تخزن عدة عناصر.','الفهرسة تبدأ من صفر.'],['ما ناتج len([4,7,9])؟','ما وظيفة append؟']),Lesson('الدوال ذات المعاملات في Python','الدالة جزء من البرنامج ينفذ مهمة ويمكن إعادة استخدامه. نعرفها باستخدام def وقد تستقبل معاملات. مثال: def add(a,b): ثم return a+b. عند الاستدعاء نمرر قيمًا فعلية للمعاملات، مما ينظم البرنامج ويقلل تكرار التعليمات.',['تعريف الدالة يبدأ بـ def.','المعاملات تستقبل القيم.','return تعيد النتيجة.'],['ما فائدة الدوال؟','ماذا تعيد add(2,3)؟'])]),
Unit('الذكاء الاصطناعي والأمن السيبراني',[Lesson('التنبؤ باستخدام البيانات','يستخدم التنبؤ البيانات السابقة لاكتشاف أنماط تساعد على تقدير نتيجة مستقبلية مثل الطقس أو الطلب. التنبؤ ليس ضمانًا؛ فهو احتمال يعتمد على البيانات والافتراضات. يجب فهم حدود النموذج وعدم الاعتماد على توقع واحد دون مراجعة.',['التنبؤ تقدير وليس حقيقة مؤكدة.','البيانات السابقة تكشف أنماطًا.'],['لماذا لا يكون التنبؤ مؤكدًا؟','اذكر مثالًا للتنبؤ.']),Lesson('الملكية الفكرية والمواطنة الرقمية','تحمي الملكية الفكرية نتاج الإبداع مثل النصوص والصور والبرامج. عند استخدام محتوى الإنترنت نحترم حقوق صاحبه ونذكر المصدر ونتبع الترخيص. وتشمل المواطنة الرقمية احترام الآخرين وحماية الخصوصية وعدم نشر معلومات مضللة أو محتوى دون إذن.',['احترم حقوق المؤلف.','اذكر المصدر.','احمِ خصوصية الآخرين.'],['ما الملكية الفكرية؟','لماذا نذكر مصدر الصورة؟']),Lesson('الأمن السيبراني والتزييف العميق','الأمن السيبراني حماية الأجهزة والشبكات والبيانات من الوصول غير المصرح به. من الممارسات الآمنة استخدام كلمات مرور قوية وتحديث البرامج وعدم فتح روابط مجهولة. التزييف العميق محتوى صوتي أو مرئي مولد أو معدل بالذكاء الاصطناعي؛ لذلك نتحقق من المصدر والسياق قبل تصديقه أو مشاركته.',['لا تشارك كلمات المرور أو رموز التحقق.','تحقق من الروابط والمصادر.','افحص المحتوى قبل نشره.'],['اذكر ممارستين للأمن السيبراني.','كيف تتعامل مع مقطع مشكوك فيه؟'])])])
];

class Library extends StatelessWidget {
  const Library({super.key});

  @override
  Widget build(BuildContext c) {
    return Scaffold(
      appBar: _innerPageAppBar(c, 'المكتبة التعليمية'),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xffe5eefc),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Text(
              'الصف الثالث الإعدادي\\nالفصل الدراسي الأول • شرح ونقاط وأسئلة',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, height: 1.7),
            ),
          ),
          const SizedBox(height: 12),
          ...subjects.map(
            (s) => Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: s.color.withOpacity(.15),
                  child: Icon(s.icon, color: s.color),
                ),
                title: Text(s.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${s.units.length} وحدات'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    c,
                    MaterialPageRoute(builder: (_) => SubjectPage(s)),
                  );
                },
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(10),
            child: Text(
              'الشروح مكتوبة بأسلوب مبسط للمراجعة، ويُرجع إلى كتاب الوزارة للتأكد من الترتيب والتفاصيل الرسمية.',
              style: TextStyle(color: Colors.black54, height: 1.6),
            ),
          ),
        ],
      ),
    );
  }
}
class SubjectPage extends StatelessWidget{final Subject s;const SubjectPage(this.s,{super.key});@override Widget build(BuildContext c)=>Scaffold(appBar:_innerPageAppBar(c,s.title),body:ListView(padding:const EdgeInsets.all(12),children:s.units.map((u)=>Card(child:ExpansionTile(title:Text(u.title,style:const TextStyle(fontWeight:FontWeight.bold)),initiallyExpanded:true,children:u.lessons.map((l)=>ListTile(leading:Icon(Icons.menu_book,color:s.color),title:Text(l.title),subtitle:const Text('شرح ونقاط وأسئلة تدريبية'),onTap:()=>Navigator.push(c,MaterialPageRoute(builder:(_)=>LessonPage(l,s.color))))).toList()))).toList()));}

class LessonResource {
  final String title;
  final String url;
  final bool isVideo;
  LessonResource({required this.title, required this.url, required this.isVideo});
}

// تُحفظ إضافات كل درس أثناء تشغيل التطبيق.
final Map<Lesson, List<LessonResource>> lessonResources = {};

class LessonPage extends StatefulWidget {
  final Lesson l;
  final Color color;
  const LessonPage(this.l, this.color, {super.key});
  @override
  State<LessonPage> createState() => _LessonPageState();
}

class _LessonPageState extends State<LessonPage> {
  Future<void> addResource(bool isVideo) async {
    final titleController = TextEditingController();
    final urlController = TextEditingController();
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(isVideo ? 'إضافة فيديو للدرس' : 'إضافة ملف PDF للدرس'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'اسم ${'المحتوى'}',
                  hintText: 'مثال: شرح الدرس',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: urlController,
                keyboardType: TextInputType.url,
                decoration: const InputDecoration(
                  labelText: 'رابط الفيديو أو ملف PDF',
                  hintText: 'https://...',
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'ضعي رابطًا مباشرًا أو رابط مشاركة متاحًا. يجب أن يكون الرابط متاحًا للفتح.',
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('إضافة'),
          ),
        ],
      ),
    );

    final title = titleController.text.trim();
    final rawUrl = urlController.text.trim();
    titleController.dispose();
    urlController.dispose();

    if (result != true) return;
    final uri = Uri.tryParse(rawUrl);
    if (title.isEmpty ||
        uri == null ||
        (uri.scheme != 'https' && uri.scheme != 'http') ||
        uri.host.isEmpty) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('اكتبي اسمًا ورابطًا صحيحًا يبدأ بـ https:// أو http://')),
      );
      return;
    }

    setState(() {
      lessonResources.putIfAbsent(widget.l, () => <LessonResource>[]).add(
        LessonResource(title: title, url: rawUrl, isVideo: isVideo),
      );
    });
  }

  Future<void> openResource(LessonResource resource) async {
    final uri = Uri.tryParse(resource.url);
    if (uri == null) return;
    try {
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!opened && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تعذر فتح الرابط. تأكدي أنه متاح وصحيح.')),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تعذر فتح الرابط على هذا الجهاز.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext c) {
    final resources = lessonResources[widget.l] ?? <LessonResource>[];
    return Scaffold(
      appBar: _innerPageAppBar(c, 'محتوى الدرس'),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: widget.color.withOpacity(.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              widget.l.title,
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: widget.color),
            ),
          ),
          const SizedBox(height: 15),
          const Text('الشرح', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Text(widget.l.explain, style: const TextStyle(fontSize: 16, height: 1.9)),
            ),
          ),
          const SizedBox(height: 12),
          const Text('أهم النقاط', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          Card(
            child: Column(
              children: widget.l.points
                  .map((p) => ListTile(
                        leading: Icon(Icons.check_circle, color: widget.color),
                        title: Text(p),
                      ))
                  .toList(),
            ),
          ),
          const SizedBox(height: 12),
          const Text('أسئلة للتدريب', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          ...widget.l.questions.asMap().entries.map(
                (e) => Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text('${e.key + 1}')),
                    title: Text(e.value),
                  ),
                ),
              ),
          const SizedBox(height: 18),
          const Divider(),
          const Text(
            'فيديوهات وملفات الدرس',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            textAlign: TextAlign.right,
          ),
          const SizedBox(height: 8),
          const Text(
            'أضيفي روابط الفيديوهات وملفات PDF الخاصة بهذا الدرس فقط.',
            textAlign: TextAlign.right,
            style: TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.end,
            children: [
              FilledButton.icon(
                onPressed: () => addResource(true),
                icon: const Icon(Icons.video_library),
                label: const Text('إضافة فيديو'),
              ),
              OutlinedButton.icon(
                onPressed: () => addResource(false),
                icon: const Icon(Icons.picture_as_pdf),
                label: const Text('إضافة PDF'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (resources.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('لا توجد فيديوهات أو ملفات مضافة لهذا الدرس حتى الآن.',
                    textAlign: TextAlign.center),
              ),
            )
          else
            ...resources.asMap().entries.map((entry) {
              final index = entry.key;
              final resource = entry.value;
              return Card(
                child: ListTile(
                  leading: Icon(
                    resource.isVideo ? Icons.play_circle_fill : Icons.picture_as_pdf,
                    color: resource.isVideo ? Colors.red : Colors.deepOrange,
                    size: 30,
                  ),
                  title: Text(resource.title),
                  subtitle: Text(resource.isVideo ? 'فيديو' : 'ملف PDF'),
                  onTap: () => openResource(resource),
                  trailing: IconButton(
                    tooltip: 'حذف',
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () => setState(() => resources.removeAt(index)),
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}


class TestsPage extends StatefulWidget {
  const TestsPage({super.key});

  @override
  State<TestsPage> createState() => _TestsPageState();
}

class _TestsPageState extends State<TestsPage> {
  final List<Map<String, dynamic>> questions = [
    {'subject': 'اللغة العربية', 'q': 'ما نوع كلمة «العلم»؟', 'a': ['اسم', 'فعل', 'حرف'], 'correct': 0},
    {'subject': 'الرياضيات', 'q': 'ناتج 7 × 8 يساوي؟', 'a': ['54', '56', '64'], 'correct': 1},
    {'subject': 'العلوم', 'q': 'أي مما يلي مصدر للطاقة المتجددة؟', 'a': ['الشمس', 'الفحم', 'البترول'], 'correct': 0},
    {'subject': 'الدراسات', 'q': 'تقع مصر في قارة؟', 'a': ['آسيا فقط', 'أفريقيا', 'أوروبا'], 'correct': 1},
    {'subject': 'تكنولوجيا المعلومات', 'q': 'أي كلمة تستخدم لتعريف دالة في Python؟', 'a': ['func', 'def', 'make'], 'correct': 1},
  ];

  final Map<int, int> answers = {};
  bool submitted = false;

  @override
  Widget build(BuildContext context) {
    final score = questions.asMap().entries
        .where((entry) => answers[entry.key] == entry.value['correct'])
        .length;

    return Scaffold(
      appBar: _innerPageAppBar(context, 'الاختبارات'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xffe8f1ff),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Text(
              'اختبار تدريبي قصير\nاختاري إجابة واحدة لكل سؤال ثم اضغطي تصحيح الاختبار.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 17, height: 1.6, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 12),
          ...questions.asMap().entries.map((entry) {
            final int index = entry.key;
            final Map<String, dynamic> question = entry.value;
            final List<String> choices =
                List<String>.from(question['a'] as List);

            return Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'السؤال ${index + 1} • ${question['subject']}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xff24549a),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(question['q'] as String,
                        style: const TextStyle(fontSize: 16)),
                    ...List.generate(choices.length, (choiceIndex) {
                      return RadioListTile<int>(
                        contentPadding: EdgeInsets.zero,
                        title: Text(choices[choiceIndex]),
                        value: choiceIndex,
                        groupValue: answers[index],
                        onChanged: submitted
                            ? null
                            : (value) {
                                if (value == null) return;
                                setState(() => answers[index] = value);
                              },
                      );
                    }),
                    if (submitted)
                      Text(
                        answers[index] == question['correct']
                            ? 'إجابة صحيحة'
                            : 'الإجابة الصحيحة: ${choices[question['correct'] as int]}',
                        style: TextStyle(
                          color: answers[index] == question['correct']
                              ? Colors.green
                              : Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 8),
          if (!submitted)
            ElevatedButton(
              onPressed: answers.length == questions.length
                  ? () => setState(() => submitted = true)
                  : null,
              child: const Text('تصحيح الاختبار'),
            )
          else ...[
            Text(
              'درجتك: $score من ${questions.length}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xff24549a),
              ),
            ),
            ElevatedButton(
              onPressed: () => setState(() {
                answers.clear();
                submitted = false;
              }),
              child: const Text('إعادة الاختبار'),
            ),
          ],
        ],
      ),
    );
  }
}

class ExamItem { String subject,date,time; ExamItem(this.subject,this.date,this.time); }
class ExamSchedulePage extends StatefulWidget { const ExamSchedulePage({super.key}); @override State<ExamSchedulePage> createState()=>_ExamSchedulePageState(); }
class _ExamSchedulePageState extends State<ExamSchedulePage> {
 final items=<ExamItem>[];
 Future<void> edit([int? index]) async { final old=index==null?null:items[index]; final subject=TextEditingController(text:old?.subject??''); final date=TextEditingController(text:old?.date??''); final time=TextEditingController(text:old?.time??'08:00'); final ok=await showDialog<bool>(context:context,builder:(ctx)=>AlertDialog(title:Text(old==null?'إضافة امتحان':'تعديل الامتحان'),content:SingleChildScrollView(child:Column(mainAxisSize:MainAxisSize.min,children:[TextField(controller:subject,decoration:const InputDecoration(labelText:'المادة')),TextField(controller:date,decoration:const InputDecoration(labelText:'التاريخ (مثال: 2026/12/10)')),TextField(controller:time,decoration:const InputDecoration(labelText:'الوقت'))])),actions:[TextButton(onPressed:()=>Navigator.pop(ctx,false),child:const Text('إلغاء')),ElevatedButton(onPressed:()=>Navigator.pop(ctx,true),child:const Text('حفظ'))])); if(ok==true&&subject.text.trim().isNotEmpty&&date.text.trim().isNotEmpty){setState((){final item=ExamItem(subject.text.trim(),date.text.trim(),time.text.trim());if(index==null)items.add(item);else items[index]=item;});}}
 @override Widget build(BuildContext context)=>Scaffold(appBar:_innerPageAppBar(context,'جدول الامتحانات'),floatingActionButton:FloatingActionButton.extended(onPressed:()=>edit(),icon:const Icon(Icons.add),label:const Text('إضافة امتحان')),body:items.isEmpty?const Center(child:Text('لا توجد امتحانات مضافة حتى الآن')):ListView(padding:const EdgeInsets.all(12),children:items.asMap().entries.map((e)=>Card(child:ListTile(leading:const Icon(Icons.event_note,color:Color(0xff3978c8)),title:Text(e.value.subject,style:const TextStyle(fontWeight:FontWeight.bold)),subtitle:Text('التاريخ: ${e.value.date}  •  الوقت: ${e.value.time}'),onTap:()=>edit(e.key),trailing:IconButton(icon:const Icon(Icons.delete_outline,color:Colors.red),onPressed:()=>setState(()=>items.removeAt(e.key)))))).toList()));
}

class ProfilePage extends StatefulWidget { const ProfilePage({super.key}); @override State<ProfilePage> createState()=>_ProfilePageState(); }
class _ProfilePageState extends State<ProfilePage> { final name=TextEditingController(); final school=TextEditingController(); final grade=TextEditingController(text:'الثالث الإعدادي'); final term=TextEditingController(text:'الترم الأول');
 @override void dispose(){name.dispose();school.dispose();grade.dispose();term.dispose();super.dispose();}
 Widget field(String label,TextEditingController c,{bool readOnly=false})=>Padding(padding:const EdgeInsets.only(bottom:12),child:TextField(controller:c,readOnly:readOnly,decoration:InputDecoration(labelText:label,border:OutlineInputBorder(borderRadius:BorderRadius.circular(12)),filled:true,fillColor:Colors.white)));
 @override Widget build(BuildContext context)=>Scaffold(appBar:_innerPageAppBar(context,'حسابي'),body:ListView(padding:const EdgeInsets.all(18),children:[const CircleAvatar(radius:42,child:Icon(Icons.person,size:48)),const SizedBox(height:18),field('اسم الطالب',name),field('اسم المدرسة',school),field('الصف الدراسي',grade,readOnly:true),field('الفصل الدراسي',term,readOnly:true),ElevatedButton.icon(onPressed:()=>ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('تم تحديث بيانات الحساب على هذه الجلسة'))),icon:const Icon(Icons.save),label:const Text('حفظ البيانات'))]));
}
