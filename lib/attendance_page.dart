import 'package:flutter/material.dart';

// --- Qaybaha Xogta (Data Models) ---

/// Xaaladaha Xaadiridda (Attendance Statuses)
enum AttendanceStatus {
  xaadir, // Present (Green Tick)
  maqan,  // Absent (Red Cross)
  none,   // Not marked yet (Grey)
}

/// Fasalka Ardayga (Student Class)
class Student {
  final String id;
  final String fullName;

  Student({required this.id, required  this.fullName});
}

/// Fasalka Dugsiga (School Class)
class SchoolClass {
  final String id;
  final String name;
  final String teacherId; // Macallinka loo xilsaaray

  SchoolClass({required this.id, required this.name, required this.teacherId});
}

// --- Magacyada Bilaha & Maalmaha (English Month & Day Names) ---

// Magacyada Bilaha ee Ingiriisiga (English Month Names)
const List<String> monthNames = [
  'January', 'February', 'March', 'April', 'May', 'June',
  'July', 'August', 'September', 'October', 'November', 'December'
];

// Magacyada Maalmaha ee Ingiriisiga (English Weekday Names, Starting with Monday)
// Waxaan u isticmaalay 3 xaraf si loo ilaaliyo qaabka column-ka yar
const List<String> weekdayNames = [
  'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'
];


// --- Xogta Been Abuurka ah (Mock Data) ---

// Macallin hadda galay (Current authenticated teacher)
const String currentTeacherId = 'macalin-A123';

// Liiskaan waxaan ka dhigay `List` banaan oo la buuxinayo si aanu maareeyo kala-horreysiinta si sax ah.
List<SchoolClass> allAvailableClasses = [
  SchoolClass(id: 'c1', name: 'KG1', teacherId: 'macalin-A123'),
  SchoolClass(id: 'c2', name: 'KG2', teacherId: 'macalin-A123'),
  SchoolClass(id: 'c3', name: 'Class 1', teacherId: 'macalin-B456'), // Cusbooneysiin: Fasalka 1 -> Class 1
  SchoolClass(id: 'c4', name: 'Class 2', teacherId: 'macalin-A123'), // Cusbooneysiin: Fasalka 2 -> Class 2
  SchoolClass(id: 'c5', name: 'Class 3', teacherId: 'macalin-A123'), // Cusbooneysiin: Fasalka 3 -> Class 3
  SchoolClass(id: 'c6', name: 'Class 4', teacherId: 'macalin-B456'), // Cusbooneysiin: Fasalka 4 -> Class 4
  SchoolClass(id: 'c7', name: 'Class 5', teacherId: 'macalin-A123'), // Cusbooneysiin: Fasalka 5 -> Class 5
  SchoolClass(id: 'c8', name: 'Class 6', teacherId: 'macalin-C789'), // Cusbooneysiin: Fasalka 6 -> Class 6
  SchoolClass(id: 'c9', name: 'Class 7', teacherId: 'macalin-A123'), // Cusbooneysiin: Fasalka 7 -> Class 7
  SchoolClass(id: 'c10', name: 'Class 8', teacherId: 'macalin-C789'), // Cusbooneysiin: Fasalka 8 -> Class 8
];

final Map<String, List<Student>> studentsByClassId = {
  'c1': [
    Student(id: 's01', fullName: 'Axmed Cali Nuur'),
    Student(id: 's02', fullName: 'Faadumo Xasan Maxamed'),
    Student(id: 's03', fullName: 'Bile Cabdi Cismaan'),
    Student(id: 's04', fullName: 'Layla Sheekh Cabdalle'),
  ],
  'c2': [
    Student(id: 's05', fullName: 'Jamiila Siciid Warsame'),
    Student(id: 's06', fullName: 'Cabdirisaaq Ibraahim'),
    Student(id: 's07', fullName: 'Siraad Maxamuud Keyse'),
  ],
  'c4': [
    Student(id: 's08', fullName: 'Muxiyadiin Axmed'),
    Student(id: 's09', fullName: 'Raxmo Yuusuf'),
    // Ciladdii la soo sheegay waa la saxay si arjiga u shaqeeyo
    Student(id: 's10', fullName: 'Samira Cabdullaahi'), 
  ],
  'c5': [
    Student(id: 's11', fullName: 'Amina Maxamed Cismaan'),
    Student(id: 's12', fullName: 'Yaasiin Cali Faarax'),
    Student(id: 's13', fullName: 'Hodan Axmed Nuux'),
  ],
};

// --- Widget-ka Weyn (Main Widget) ---

class AttendancePage extends StatefulWidget {
  const AttendancePage({super.key});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  // Fasallada Macallinkan loo ogolaaday (Liis La Bedeli Karo)
  List<SchoolClass> _teacherClasses = [];

  // Fasalka hadda la doortay
  SchoolClass? selectedClass;

  // Xogta Xaadiridda Bisha: Key: Student ID, Inner Key: Day (1-31), Value: Status
  Map<String, Map<int, AttendanceStatus>> monthlyAttendance = {};
  
  // Faallo Guud (General Comment) per student
  Map<String, String> generalComments = {}; 

  // Xisaabinta Tirada maalmaha bisha hadda
  late int daysInMonth;
  late int selectedMonth;
  late int selectedYear;
  late String currentMonthName;

  @override
  void initState() {
    super.initState();
    
    // Xisaabinta Bilowga
    final DateTime now = DateTime.now();
    selectedMonth = now.month;
    selectedYear = now.year;
    
    _updateMonthDetails();

    // Ku shub fasallada macallinka
    _loadTeacherClasses();
  }
  
  // Shaqo cusub: Cusboonaysii Xogta Maalmaha iyo Magaca Bisha
  void _updateMonthDetails() {
    daysInMonth = DateUtils.getDaysInMonth(selectedYear, selectedMonth);
    // Isticmaal magacyada bilaha ee Ingiriisiga (Use English month names)
    currentMonthName = monthNames[selectedMonth - 1]; // Bilaha waxaa lagu kaydiyaa index 0-11
  }

  // Shaqo cusub: Isu Beddelka Bilaha iyo Sannadaha (Month/Year Navigation)
  void _changeMonth(int change) {
    int newMonth = selectedMonth + change;
    int newYear = selectedYear;

    if (newMonth > 12) {
      // Automatic rollover: Ka gudub December una gudub January ee sannadka cusub
      newMonth = 1;
      newYear++;
    } else if (newMonth < 1) {
      // Automatic rollover: Ka laabo January una laabo December ee sannadkii hore
      newMonth = 12;
      newYear--;
    }

    setState(() {
      selectedMonth = newMonth;
      selectedYear = newYear;
      _updateMonthDetails();
      
      // Dib u billow xaadiridda fasalka hadda la joogo (simulating data load for the new month)
      if (selectedClass != null) {
        _initializeAttendance(selectedClass!.id);
      }
    });
  }
  
  // Shaqada Kala-horreysiinta Fasallada (Sorting Logic)
  void _sortClasses() {
    // Shaxdaan waxay ka caawinaysaa kala saarista KG-ga iyo Fasallada Dugsiga
    int _getClassOrder(SchoolClass cls) {
      final name = cls.name.toLowerCase();
      
      // 1. Fasallada KG-ga (Waxay helayaan nambar ka yar 100)
      if (name.contains('kg')) {
        // Ka soo saar nambarka, tusaale KG1 -> 1.
        final regex = RegExp(r'\d+');
        final match = regex.firstMatch(name);
        final number = match != null ? int.tryParse(match.group(0)!) ?? 99 : 99;
        return number; // KG1 = 1, KG2 = 2
      } 
      
      // 2. Class 8 (Kani waa kan ugu dambeeya ee dugsiga hoose/dhexe, waxaan u xil saarnaa nambarka ugu sarreeya, tusaale 99)
      if (name.contains('class 8')) { // Cusbooneysiin: Fasalka 8 -> Class 8
          return 99;
      }
      
      // 3. Fasallada Dugsiga Hoose/Dhexe (Class 1 ilaa 7) - Waxay helayaan nambar 10 ilaa 89 ah
      if (name.contains('class')) { // Cusbooneysiin: Fasalka -> Class
        // Ka soo saar nambarka, tusaale Class 1 -> 1.
        final regex = RegExp(r'\d+');
        final match = regex.firstMatch(name);
        final number = match != null ? int.tryParse(match.group(0)!) ?? 90 : 90;
        // Ku dar 10 si loo kala saaro KG-ga oo loo hubiyo in Class 8 (99) uu ka weyn yahay
        return number + 10; // Class 1 = 11, Class 7 = 17
      }

      // 4. Kuwa kale (U dir dhamaadka, nambar ka weyn 100)
      return 100;
    }

    // U kala horree fasallada iyadoo la raacayo shaxda cusub
    _teacherClasses.sort((a, b) => _getClassOrder(a).compareTo(_getClassOrder(b)));
  }

  // Ku shub fasallada macallinka ee xisaabta ku jira
  void _loadTeacherClasses() {
    setState(() {
      // Shaandhaynta fasallada macallinka hadda (Authentication simulation)
      _teacherClasses = allAvailableClasses
          .where((cls) => cls.teacherId == currentTeacherId)
          .toList();
      
      // Calaamadda cusub: Kala-horreysiinta fasallada ka dib marka la soo shubo
      _sortClasses(); 

      // Door fasalka ugu horreeya haddii uusan jirin mid hore loo doortay
      if (_teacherClasses.isNotEmpty && selectedClass == null) {
        selectedClass = _teacherClasses.first;
        _initializeAttendance(selectedClass!.id);
      }
    });
  }

  // U diyaari xaaladda ardayda fasalka la doortay (Initial Setup)
  void _initializeAttendance(String classId) {
    setState(() {
      // Waxaan ku nadiifineynaa xogta bil kasta
      monthlyAttendance.clear();
      generalComments.clear();
      
      // Hubi in liiska ardayda aanu ahayn null ama banaan
      final students = studentsByClassId[classId] ?? [];

      for (var student in students) {
        // Initialize monthly status for each student (dhamaan none)
        monthlyAttendance[student.id] = {};
        for (int day = 1; day <= daysInMonth; day++) {
          monthlyAttendance[student.id]![day] = AttendanceStatus.none;
        }
        generalComments[student.id] = '';
      }
    });
  }

  // Calaamadee Xaadiridda Maalin gaar ah (Mark Attendance for a specific day)
  void _markAttendanceForDay(String studentId, int day, AttendanceStatus status) {
    setState(() {
      // Halkan waxaan ku calaamadeyneynaa kaliya xaadir iyo maqan. Daahay (Late) ma jiro.
      final currentStatus = monthlyAttendance[studentId]![day];
      // Haddi hore loo calaamadiyay, laakiin hadda la riixay isla badhankaas, dib u celi none
      if (currentStatus == status) {
        monthlyAttendance[studentId]![day] = AttendanceStatus.none;
      } else {
        monthlyAttendance[studentId]![day] = status;
      }
    });
  }

  // Fur sanduuqa lagu qoro Faallada Guud (General Comment Dialog)
  void _showCommentDialog(Student student) {
    final TextEditingController commentController = TextEditingController(text: generalComments[student.id]);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Faallada Guud ee Bisha: ${student.fullName}'),
          content: TextField(
            controller: commentController,
            decoration: InputDecoration(
              labelText: 'Sababta Maqnaanshaha / Qoraal Guud',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
            maxLines: 4,
            minLines: 2,
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade600,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text('Save garee'),
              onPressed: () {
                setState(() {
                  generalComments[student.id] = commentController.text;
                });
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  // Muuji sanduuqa lagu darayo Fasalka Cusub (Simulation)
  void _showAddClassDialog() {
    final TextEditingController classController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Class'), // Cusbooneysiin: Ku dar Fasalka Cusub -> Add New Class
        content: TextField(
          controller: classController,
          decoration: InputDecoration(labelText: 'Class Name (e.g., KG3, Class 9)'), // Cusbooneysiin: Magaca Fasalka -> Class Name
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Kansal')),
          ElevatedButton(
            onPressed: () {
              final newClassName = classController.text.trim();
              if (newClassName.isNotEmpty) {
                // Generate ID (mock) - Waxaan ku darayaa allAvailableClasses.length si aanu hubiyo in ID cusub la helayo
                final newClassId = 'c${allAvailableClasses.length + 1}'; 
                
                // Samee fasalka cusub
                final newClass = SchoolClass(
                  id: newClassId, 
                  name: newClassName, 
                  teacherId: currentTeacherId // U xilsaar macallinka hadda
                );
                
                // Ku dar liiska guud ee fasallada la heli karo (sida database)
                allAvailableClasses.add(newClass);

                setState(() {
                  // Ku dar liiska fasallada macallinka
                  _teacherClasses.add(newClass);
                  
                  // Calaamadda cusub: Kala-horreysiinta fasallada ka dib marka la daro
                  _sortClasses(); 
                  
                  // U diyaari xogta ardayda ee mock-ga (hadda waa banaan)
                  studentsByClassId[newClassId] = []; 
                  
                  // Door fasalka cusub
                  selectedClass = newClass;
                  _initializeAttendance(newClassId);
                });

                ScaffoldMessenger.of(context).showSnackBar(
                  // Cusbooneysiin: Fasalka -> Class
                  SnackBar(content: Text('Class $newClassName has been successfully added and sorted!')), 
                );
              }
              Navigator.of(context).pop();
            },
            child: const Text('Ku dar'),
          ),
        ],
      ),
    );
  }

  // Tirtir Fasalka (Delete Class)
  void _deleteClass(SchoolClass cls) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        // Cusbooneysiin: Ma Tirtirtaa Fasalka -> Delete Class
        title: Text('Delete Class ${cls.name}?'), 
        content: Text('Tirtiridda fasalkan waxay tirtiri doontaa dhammaan xogta xaadiridda ee la xiriirta (Mock Simulation).'),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Kansal')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade600, foregroundColor: Colors.white),
            onPressed: () {
              setState(() {
                // Tirtir fasalka liiska macallinka
                _teacherClasses.removeWhere((c) => c.id == cls.id);
                // Tirtir xogta ardayda ee mock-ga
                studentsByClassId.remove(cls.id); 

                // Tirtir liiska guud ee fasallada la heli karo (sida database)
                allAvailableClasses.removeWhere((c) => c.id == cls.id);

                // Haddii fasalkii la tirtiray uu ahaa kii hadda la doortay, u wareeji fasalka ugu horreeya
                if (selectedClass?.id == cls.id) {
                  selectedClass = _teacherClasses.isNotEmpty ? _teacherClasses.first : null;
                  if (selectedClass != null) {
                    _initializeAttendance(selectedClass!.id);
                  }
                }
                
                // Mar labaad kala-horreysiinta si loo hubiyo in nidaamka fasalka uu sax yahay
                _sortClasses(); 
              });
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                // Cusbooneysiin: Fasalka -> Class
                SnackBar(content: Text('Class ${cls.name} has been successfully deleted.')),
              );
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }


  // Xisaabi Tirada Joogista/Maqnaanshaha Ardayga
  Map<String, int> _calculateSummary(Student student) {
    int present = 0;
    int absent = 0;

    final studentData = monthlyAttendance[student.id] ?? {};
    for (int day = 1; day <= daysInMonth; day++) {
      final status = studentData[day];
      if (status == AttendanceStatus.xaadir) {
        present++;
      } else if (status == AttendanceStatus.maqan) {
        absent++;
      }
    }
    return {'present': present, 'absent': absent};
  }


  // --- Dhis Dhismaha Shaxanka (Building the Grid Structure) ---

  // 1. Dhis Column-ka Go'an ee Ardayda iyo Warbixinta (Fixed Student/Summary Column)
  Widget _buildFixedStudentInfoColumn(List<Student> students) {
    // Header for the fixed column
    const headerStyle = TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13);
    
    // Rows
    final List<Widget> rows = students.asMap().entries.map((entry) {
      final index = entry.key;
      final student = entry.value;
      final summary = _calculateSummary(student);
      final hasComment = generalComments[student.id]?.isNotEmpty ?? false;

      return Container(
        height: 60, // Sida rows-ka kale
        decoration: BoxDecoration(
          color: index.isEven ? Colors.blue.shade50 : Colors.white,
          border: Border(bottom: BorderSide(color: Colors.grey.shade300, width: 0.5)),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            children: [
              // No. (Tirada Ardayga)
              SizedBox(
                width: 30,
                child: Center(
                  child: Text('${index + 1}', style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
              // Magaca Ardayga
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: Text(
                    student.fullName,
                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              // Faallo Guud (Comment Button)
              Tooltip(
                message: hasComment ? 'Comment: ${generalComments[student.id]}' : 'Faallo Guud',
                // Cusbooneysiin: Tooltip decoration (midabka cas iyo qoraalka cad)
                decoration: BoxDecoration(
                  color: Colors.red.shade600, // Midabka Cas (Red) ee Tooltip-ka
                  borderRadius: BorderRadius.circular(6),
                ),
                textStyle: const TextStyle(color: Colors.white), // Qoraalka Cad (White)
                child: IconButton(
                  icon: Icon(
                    Icons.message_outlined,
                    size: 18,
                    // Cusbooneysiin: Icon-ka cas ha noqdo marka faallo la qoray, haddii kale cagaar
                    color: hasComment ? Colors.red.shade700 : Colors.green.shade600,
                  ),
                  onPressed: () => _showCommentDialog(student),
                ),
              ),
              // Summary (Joogis/Maqnaansho)
              Container(
                width: 80,
                padding: const EdgeInsets.only(left: 8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Joogis: ${summary['present']}', style: TextStyle(color: Colors.green.shade700, fontSize: 10, fontWeight: FontWeight.bold)),
                    Text('Maqan: ${summary['absent']}', style: TextStyle(color: Colors.red.shade700, fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
              )
            ],
          ),
        ),
      );
    }).toList();

    return Container(
      width: 350, // width-ka go'an (Dib loo celiyay kii asalka ahaa)
      decoration: BoxDecoration(
        color: Colors.white,
        // Halkan waxaan ka bedelay xariijinta buluuga ah oo aan ka dhigay cawl khafiif ah si aan loo dareemin kala qeybsanaan xooggan.
        border: Border(right: BorderSide(color: Colors.grey.shade300, width: 1)),
        // Shadow-gii Hore Waa La Qaaday:
        // boxShadow: [ 
        //   BoxShadow(
        //     color: Colors.black.withOpacity(0.2),
        //     spreadRadius: 2,
        //     blurRadius: 5,
        //     offset: const Offset(3, 0),
        //   ),
        // ],
      ),
      child: Column(
        children: [
          // Fixed Header
          Container(
            height: 60,
            color: Colors.blue.shade800,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                children: [
                  const SizedBox(width: 30, child: Center(child: Text('No.', style: headerStyle))),
                  const Expanded(child: Center(child: Text('Magaca Ardayga', style: headerStyle))),
                  const SizedBox(width: 48, child: Center(child: Text('Faallo', style: headerStyle))),
                  Container(width: 80, padding: const EdgeInsets.only(left: 8), child: const Center(child: Text('Warbixin', style: headerStyle))),
                ],
              ),
            ),
          ),
          // Student Rows
          // Ku dhex dar Expanded iyo ListView si loo helo scroll-ka toosan
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: rows,
            ),
          ),
        ],
      ),
    );
  }

  // 2. Dhis Date Headers (1, 2, 3...)
  Widget _buildDateHeaders() {
    List<Widget> dateHeaders = [];
    final headerStyle = TextStyle(fontWeight: FontWeight.bold, color: Colors.blue.shade900, fontSize: 11);
    final dayOfWeekStyle = TextStyle(color: Colors.blue.shade600, fontSize: 10);
    const double dateCellWidth = 40.0; // Width-ka go'an ee maalin walba


    for (int day = 1; day <= daysInMonth; day++) {
      // Xisaabi Maalinta toddobaadka (Day of the Week)
      final date = DateTime(selectedYear, selectedMonth, day);
      final weekdayIndex = date.weekday - 1; // 0=Monday, 6=Sunday
      // Isticmaal magaca maalinta Ingiriisiga (Use English day name)
      final dayNameAbbreviated = weekdayNames[weekdayIndex]; 

      dateHeaders.add(
        Container(
          width: dateCellWidth, // Width go'an oo maalin walba ah
          height: 60,
          decoration: BoxDecoration(
            color: Colors.blue.shade100,
            border: Border.all(color: Colors.grey.shade300, width: 0.5),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Magaca Maalinta (Day Name)
              Text(
                dayNameAbbreviated, 
                style: dayOfWeekStyle,
              ),
              // Nambarka Maalinta (Day Number)
              Text(
                '$day',
                style: headerStyle,
              ),
            ],
          ),
        ),
      );
    }
    // Ku duub SingleChildScrollView si uu u noqdo mid horizontal ahaan u scroll galaya
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      // Waxaan u baahanahay inaan halkan ku dhex galno scroll controller-ka haddii aan dooneyno inuu isku xirnaado, laakiin hadda waxaan u daynaynaa inuu si madax-banaan u shaqeeyo.
      child: Row(children: dateHeaders),
    );
  }

  // 3. Dhis Row-ga Xaadiridda Arday Kasta
  Widget _buildAttendanceRow(Student student) {
    List<Widget> dailyCells = [];
    final studentId = student.id;
    final studentData = monthlyAttendance[studentId] ?? {};
    const double dateCellWidth = 40.0;

    for (int day = 1; day <= daysInMonth; day++) {
      final status = studentData[day] ?? AttendanceStatus.none;

      IconData icon;
      Color color;

      if (status == AttendanceStatus.xaadir) {
        icon = Icons.check_circle;
        color = Colors.green.shade600;
      } else if (status == AttendanceStatus.maqan) {
        icon = Icons.cancel;
        color = Colors.red.shade600;
      } else {
        icon = Icons.circle_outlined;
        color = Colors.grey.shade400;
      }

      dailyCells.add(
        Container(
          width: dateCellWidth,
          height: 60,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300, width: 0.5),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Badhanka calaamadda xaadiridda
              InkWell(
                onTap: () {
                  // Haddi status-ku uu xaadir yahay, u wareeji maqan. Haddi uu maqan yahay ama none, u wareeji xaadir.
                  if (status == AttendanceStatus.xaadir) {
                    _markAttendanceForDay(studentId, day, AttendanceStatus.maqan);
                  } else {
                    _markAttendanceForDay(studentId, day, AttendanceStatus.xaadir);
                  }
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  child: Icon(
                    icon,
                    size: 24,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Row(children: dailyCells);
  }


  @override
  Widget build(BuildContext context) {
    // Ardayda fasalka la doortay
    final List<Student> students = selectedClass != null
        ? studentsByClassId[selectedClass!.id] ?? []
        : [];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Yearly Attendance Page",style: TextStyle(color: Colors.white),), // Cinwaanka la beddelay
        backgroundColor: Colors.red.shade800,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // Qaybta Xakamaynta Bilaha iyo Sannadka
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
            decoration: const BoxDecoration(
              color: Colors.white,
              // Shadow-gii hore ee halkan ku jiray waa la qaaday
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Badhanka Bilowga: Bil hore
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.blue),
                      onPressed: () => _changeMonth(-1),
                    ),
                    
                    // Magaca Bisha iyo Sannadka (Month and Year Display)
                    Text(
                      '$currentMonthName, $selectedYear',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade900,
                      ),
                    ),
                    
                    // Badhanka Dhamaadka: Bil Dambe
                    IconButton(
                      icon: const Icon(Icons.arrow_forward_ios, size: 20, color: Colors.blue),
                      onPressed: () => _changeMonth(1),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Xulashada Fasallada & Ku Darista
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      selectedClass != null ? 'Current Class: ${selectedClass!.name}' : 'Teacher, Select Class', // Cusbooneysiin: Fasalka Hadda -> Current Class
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Colors.blue.shade800,
                      ),
                    ),
                    // Badhanka Lagu Darayo Fasalka Cusub
                    TextButton.icon(
                      onPressed: _showAddClassDialog,
                      icon: const Icon(Icons.add_circle_outline, size: 18),
                      label: const Text('Add New Class'), // Cusbooneysiin: Ku dar Fasalka Cusub -> Add New Class
                      style: TextButton.styleFrom(foregroundColor: Colors.green.shade700),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                
                // Xulashada Fasallada (Class Selection Chips)
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _teacherClasses.map((cls) {
                      final isSelected = cls.id == selectedClass?.id;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                selectedClass = cls;
                                _initializeAttendance(cls.id);
                              });
                            },
                            borderRadius: BorderRadius.circular(20),
                            child: Chip(
                              label: Text(
                                cls.name,
                                style: TextStyle(
                                  color: isSelected ? Colors.white : Colors.grey.shade700,
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                ),
                              ),
                              backgroundColor: isSelected ? Colors.blue.shade600 : Colors.grey.shade200,
                              // Ku dar badhanka tirtiridda haddii fasalka la doorto
                              deleteIcon: isSelected 
                                  ? const Icon(Icons.close, size: 18, color: Colors.white)
                                  : null,
                              onDeleted: isSelected ? () => _deleteClass(cls) : null,
                              
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),

          // Shaxanka Xaadiridda Bisha (Monthly Attendance Grid)
          Expanded(
            child: selectedClass == null
                ? const Center(child: Text('Fadlan dooro Class si aad u bilowdo xaadiridda.')) // Cusbooneysiin: dooro fasal -> dooro Class
                : students.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Cusbooneysiin: Ma jiraan arday diiwaangashan fasalka -> There are no students enrolled in Class
                            Text(
                              'There are no students enrolled in Class ${selectedClass!.name}.', 
                              style: const TextStyle(fontSize: 16, color: Colors.grey),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 16),
                            // Badhan ku dar ardayda (optional, for future feature)
                            ElevatedButton.icon(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Halkan waxaa lagu dari lahaa Arday cusub (Feature aan weli la dhisin).')),
                                );
                              },
                              icon: const Icon(Icons.person_add),
                              label: const Text('Ku dar Ardayda'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange.shade600,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                            )
                          ],
                        ),
                      )
                    // Halkan ayaan ku daray isbeddelka ugu weyn si shaxanku u wada-socdo
                    : SingleChildScrollView( // Scroll-ka Guud ee dhan (Horizontal + Vertical)
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Columnka Go'an: Number, Magac, Faallo, Summary
                            _buildFixedStudentInfoColumn(students),

                            // Columnka Scrollable-ka ah: Taariikhaha (Dates 1-31)
                            // Waxaan ku dhex galay Vertical Scroll si uu ula socdo Column-ka Go'an
                            SizedBox(
                              width: daysInMonth * 40.0, // Xisaabi width-ka guud
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Cinwaannada Taariikhda (Dates Header)
                                  _buildDateHeaders(),
                                  // Rows-ka Ardayda oo xogta xaadiridda wata
                                  Expanded(
                                    child: ListView( // ListView for Vertical Scroll
                                      padding: EdgeInsets.zero,
                                      children: students.asMap().entries.map((entry) {
                                        final student = entry.value;
                                        // Row kasta waxaan ku dhisayaa Row-ga maalmaha
                                        return _buildAttendanceRow(student);
                                      }).toList(),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
          ),
        ],
      ),

      // Badhanka Kaydinta (Floating Action Button)
      floatingActionButton: selectedClass != null
          ? FloatingActionButton.extended(
              onPressed: () {
                // Halkan waxaa lagu diri lahaa xogta Kaydka (Database/API)
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      // Message-ka oo la cusbooneysiiyay
                      'Attendance for Class ${selectedClass!.name} in $currentMonthName $selectedYear has been saved!',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    backgroundColor: Colors.pink.shade600,
                  ),
                );
              },
              icon: const Icon(Icons.send_to_mobile),
              label: const Text('Keydi & Dir Warbixin'),
              backgroundColor: Colors.pink.shade600,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}