import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'dart:math';

// ===========================================================================
// 1. MODELS, ENUMS & CONFIGURATION (Muuqaalka Xogta)
// ===========================================================================

enum ExamType { monthly, midTerm, preFinal, finalExam }

extension ExamTypeExtension on ExamType {
  String get name {
    switch (this) {
      case ExamType.monthly:
        return 'Monthly';
      case ExamType.midTerm:
        return 'Mid-Term';
      case ExamType.preFinal:
        return 'Pre-Final';
      case ExamType.finalExam:
        return 'Final Exam (Total Term)';
    }
  }
}

class ExamConfig {
  int maxMark;
  int passingMark;
  
  ExamConfig({required this.maxMark, required this.passingMark});
}

class SchoolClass {
  final String id;
  String name;
  List<String> subjectIds;

  SchoolClass({required this.id, required this.name, required this.subjectIds});
}

class Subject {
  final String id;
  String name;
  
  Subject({required this.id, required this.name});
}

class Student {
  final String id;
  final String name;
  final String classId; // Xogta fasalka ee ardayga
  
  Student({required this.id, required this.name, required this.classId});
}

class ExamMark {
  final String studentId;
  final String classId;
  final String subjectId;
  final ExamType examType;
  int mark; 
  bool isAttempted; // True = attempted, False = NE (Not Attempted)

  ExamMark({
    required this.studentId,
    required this.classId,
    required this.subjectId,
    required this.examType,
    required this.mark,
    this.isAttempted = true,
  });
}

// ===========================================================================
// 2. DATA SERVICE (Xogta Tusaalaha & Logic-da Xogta)
// Hadda wuxuu maamulayaa maadooyinka KG-ga oo gooni ah
// ===========================================================================

class SchoolDataService {
  
  final List<Subject> _subjects = [
    Subject(id: 'sub_islamic', name: 'Islamic'),
    Subject(id: 'sub_arabi', name: 'Arabic'),
    Subject(id: 'sub_english', name: 'English'),
    Subject(id: 'sub_somali', name: 'Somali'),
    Subject(id: 'sub_math', name: 'Math'),
    Subject(id: 'sub_science', name: 'Science'),
    Subject(id: 'sub_social', name: 'Social'),
    Subject(id: 'sub_geo', name: 'Geography'),
    Subject(id: 'sub_hist', name: 'History'),
  ];
  
  // Maadooyinka aasaasiga ah ee fasallada caadiga ah (Primary/Secondary)
  final List<String> _primarySubjects = ['sub_islamic', 'sub_arabi', 'sub_english', 'sub_somali', 'sub_math', 'sub_science', 'sub_social', 'sub_geo', 'sub_hist'];
  // Maadooyinka aasaasiga ah ee KG-ga (kaliya Math & Arabic)
  final List<String> _kgSubjects = ['sub_math', 'sub_arabi']; 

  final List<SchoolClass> _classes = [
    // Fasallada KG-ga oo leh maadooyin yar
    SchoolClass(id: 'kg1', name: 'KG 1', subjectIds: ['sub_math', 'sub_arabi']),
    SchoolClass(id: 'kg2', name: 'KG 2', subjectIds: ['sub_math', 'sub_arabi']),
    SchoolClass(id: 'kg3', name: 'KG 3', subjectIds: ['sub_math', 'sub_arabi']),
    // Fasallada caadiga ah oo leh maadooyin badan
    SchoolClass(id: 'c1', name: 'Class 1', subjectIds: ['sub_islamic', 'sub_arabi', 'sub_english', 'sub_somali', 'sub_math', 'sub_science', 'sub_social']),
    SchoolClass(id: 'c8', name: 'Class 8', subjectIds: ['sub_islamic', 'sub_arabi', 'sub_english', 'sub_somali', 'sub_math', 'sub_science', 'sub_social', 'sub_geo', 'sub_hist']),
  ];

  final List<Student> _students = [
    Student(id: 's001', name: 'Ali Ahmed', classId: 'c1'),
    Student(id: 's002', name: 'Fadumo Omar', classId: 'kg1'), // Arday KG
    Student(id: 's003', name: 'Mohamed Said', classId: 'c8'),
    Student(id: 's004', name: 'Aisha Abdi', classId: 'c1'),
    Student(id: 's005', name: 'Hassan Abdirahman', classId: 'c8'),
    Student(id: 's006', name: 'Khadra Ali', classId: 'kg3'), // Arday KG
    Student(id: 's008', name: 'Liban Noor', classId: 'c8'),
  ];

  // Using a map for quick access and updates
  final Map<String, ExamMark> _marks = {}; 
  
  final Map<ExamType, ExamConfig> _examConfigs = {
    ExamType.monthly: ExamConfig(maxMark: 10, passingMark: 5), 
    ExamType.midTerm: ExamConfig(maxMark: 40, passingMark: 20), 
    ExamType.preFinal: ExamConfig(maxMark: 10, passingMark: 5), 
    ExamType.finalExam: ExamConfig(maxMark: 40, passingMark: 20), 
  };
  
  // Data initialisation
  SchoolDataService() {
    _generateFakeMarks();
  }

  // Generate some realistic fake data for testing
  void _generateFakeMarks() {
    final rand = Random();
    for (var student in _students) {
      SchoolClass? schoolClass;
      try {
         schoolClass = _classes.firstWhere((c) => c.id == student.classId);
      } catch (e) {
        continue;
      }
      
      for (var subId in schoolClass.subjectIds) {
        for (var examType in ExamType.values) {
          final maxAllowedMark = _examConfigs[examType]!.maxMark;
          
          if (rand.nextDouble() > 0.15) { // 85% chance of attempting
             int mark = rand.nextInt(maxAllowedMark + 1);
             // Isticmaal student.classId - sax
             saveMark(student.id, student.classId, subId, examType, mark, isAttempted: true);
          } else { // 15% chance of 'NE' (Not Attempted)
             // Isticmaal student.classId - sax
             saveMark(student.id, student.classId, subId, examType, 0, isAttempted: false);
          }
        }
      }
    }
     // Manually set some specific marks for testing fail/pass/borderline
     // s003 (Mohamed Said, Class 8) - Dhicis
     saveMark('s003', 'c8', 'sub_math', ExamType.monthly, 4); 
     saveMark('s003', 'c8', 'sub_english', ExamType.finalExam, 15); 
     
     // s005 (Hassan, Class 8) - Baas Sarreeya
     saveMark('s005', 'c8', 'sub_math', ExamType.monthly, 10); 
     saveMark('s005', 'c8', 'sub_english', ExamType.finalExam, 40); 
     
     // Set a student to NE all exams for one subject (s001 - Ali Ahmed, Class 1)
     saveMark('s001', 'c1', 'sub_social', ExamType.monthly, 0, isAttempted: false);
     saveMark('s001', 'c1', 'sub_social', ExamType.midTerm, 0, isAttempted: false);
     saveMark('s001', 'c1', 'sub_social', ExamType.preFinal, 0, isAttempted: false);
     saveMark('s001', 'c1', 'sub_social', ExamType.finalExam, 0, isAttempted: false);
  }
  
  // Getters & Functions
  List<SchoolClass> get classes => _classes;
  
  Subject? getSubjectById(String id) {
    try {
      return _subjects.firstWhere((sub) => sub.id == id);
    } catch (e) {
      return null;
    }
  }
  
  // Shaqada lagu daro maado cusub oo KG ah
  void addSubjectToKgClass(String classId, String subjectId) {
    try {
        final schoolClass = _classes.firstWhere((c) => c.id == classId && c.name.toUpperCase().contains('KG'));
        if (!schoolClass.subjectIds.contains(subjectId)) {
            schoolClass.subjectIds.add(subjectId);
            print('Maaddada $subjectId ayaa lagu daray ${schoolClass.name}.');
        }
    } catch (e) {
        print('Cilad: Class-ka KG ma uusan jirin: $e');
    }
  }
  
  // Hel maadooyinka la heli karo ee aan wali ku jirin fasalka
  List<Subject> getAvailableSubjectsForKg(String classId) {
    try {
        final schoolClass = _classes.firstWhere((c) => c.id == classId);
        return _subjects.where((sub) => !schoolClass.subjectIds.contains(sub.id)).toList();
    } catch (e) {
        return _subjects;
    }
  }

  List<Student> getStudentsByClassId(String classId) {
    return _students.where((student) => student.classId == classId).toList();
  }
  
  ExamConfig getExamConfig(ExamType type) => _examConfigs[type]!;

  void setExamMaxMark(ExamType type, int maxMark) {
    if (_examConfigs.containsKey(type)) {
      _examConfigs[type]!.maxMark = maxMark;
    }
  }

  void setExamPassingMark(ExamType type, int passingMark) {
    if (_examConfigs.containsKey(type)) {
      _examConfigs[type]!.passingMark = passingMark;
    }
  }
  
  // Shaqada ku darista fasalka cusub - HAAJINTA CILADDA LA SOO SHEEGAY
  SchoolClass addNewClass(String name) {
    final newId = 'c_${name.toLowerCase().replaceAll(' ', '_')}_${Random().nextInt(10000)}';
    
    // Hubi haddii uu yahay KG si loo go'aamiyo maadooyinka
    final List<String> subjectsForNewClass;
    if (name.toUpperCase().startsWith('KG')) {
      subjectsForNewClass = List.from(_kgSubjects); // Isticmaal nuqul
    } else {
      subjectsForNewClass = List.from(_primarySubjects); // Isticmaal nuqul
    }
    
    final newClass = SchoolClass(id: newId, name: name, subjectIds: subjectsForNewClass);
    _classes.add(newClass);
    return newClass; // Soo celi fasalka cusub
  }
  
  // Halkan: classId wuxuu ka imaanayaa meesha la wacayo (sida student.classId)
  void saveMark(String studentId, String classId, String subjectId, ExamType examType, int mark, {bool isAttempted = true}) {
    final config = getExamConfig(examType);
    // Hubi in darajadu aysan ka badnaan Max Mark
    if (mark > config.maxMark) {
      mark = config.maxMark;
    }
    
    // Samee furaha gaarka ah ee gelinta
    final key = '${studentId}_${classId}_${subjectId}_${examType.name}';
    _marks[key] = ExamMark(
      studentId: studentId,
      classId: classId,
      subjectId: subjectId,
      examType: examType,
      mark: mark,
      isAttempted: isAttempted,
    );
  }

  // Halkan: classId wuxuu ka imaanayaa meesha la wacayo (sida student.classId)
  ExamMark getExamMark(String studentId, String classId, String subjectId, ExamType examType) {
     final key = '${studentId}_${classId}_${subjectId}_${examType.name}';
     return _marks[key] ?? ExamMark(
        studentId: studentId, 
        classId: classId, 
        subjectId: subjectId, 
        examType: examType, 
        mark: 0, 
        isAttempted: false // Default to Not Attempted if no mark is found
    );
  }
}

// ===========================================================================
// 3. UTILITY FUNCTIONS (Shaqooyinka Caawiya)
// ===========================================================================

// Darajada guud ee loo isticmaalayo (A+, B, F...)
String calculatePercentageGrade(double percentage) {
  if (percentage >= 90) return 'A+';
  if (percentage >= 80) return 'A';
  if (percentage >= 70) return 'B+';
  if (percentage >= 60) return 'B';
  if (percentage >= 50) return 'C';
  if (percentage >= 40) return 'D';
  if (percentage >= 30) return 'E';
  return 'F'; 
}

// Midabka darajada unug gaar ah
Color getMarkColor(int mark, int passingMark, bool isAttempted) {
  if (!isAttempted) return Colors.blueGrey.shade700; // NE - Not Attempted
  if (mark == 0) return Colors.grey;
  if (mark < passingMark) return Colors.red.shade700; // Dhicis
  if (mark < passingMark + (passingMark * 0.4)) return Colors.orange.shade700; // Khatar
  return Colors.green.shade700; // Baas
}

// Midabka Darajada Guud ee Fasalka/Ardayga
Color getOverallStatusColor(double percentage, int failedSubjects, int subjectsWithNoGrade) {
    if (subjectsWithNoGrade > 0) return Colors.blueGrey.shade600; // Haddii uusan jirin wax natiijo ah
    
    if (failedSubjects > 0) {
        return Colors.red.shade700; // Haddii uu dhacay 1 maaddo ama ka badan
    }
    
    if (percentage >= 80) {
        return Colors.green.shade700; // Darajo aad u sareysa
    }
    if (percentage >= 50) {
        return Colors.orange.shade700; // Si fiican ku gudbay
    }
    return Colors.red.shade700; // Ugu yaraan hal maaddo ayuu dhacay ama percentage-kiisa guud ayaa hooseeya
}


// ===========================================================================
// 4. MAIN APP & PAGES
// ===========================================================================

void main() {
  runApp(const ExaminationDashboard());
}

class ExaminationDashboard extends StatelessWidget {
  const ExaminationDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'School Examination System',
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        appBarTheme: AppBarTheme(
          color: Colors.indigo.shade700,
          titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
      ),
      home: const ExaminationPage(), 
    );
  }
}

// ---------------------------------------------------------------------------
// 4.1 EXAMINATION PAGE (Mark Entry)
// ---------------------------------------------------------------------------

class ExaminationPage extends StatefulWidget {
  const ExaminationPage({super.key});

  @override
  State<ExaminationPage> createState() => _ExaminationPageState();
}

class _ExaminationPageState extends State<ExaminationPage> {
  
  // SchoolDataService waa inuu noqdaa meel laga gaari karo si ay isku arkaan data-da
  final SchoolDataService _schoolDataService = SchoolDataService();

  SchoolClass? _selectedClass; 
  ExamType _selectedExamType = ExamType.monthly; 
  String? _selectedSubjectId; 
  // Map to hold controllers for live mark entry
  final Map<String, TextEditingController> _markControllers = {};

  @override
  void initState() {
    super.initState();
    // Bilowgii hore, dooro fasalka ugu horreeya
    _initializeSelectedClass();
  }

  void _initializeSelectedClass() {
      if (_schoolDataService.classes.isNotEmpty) {
          _selectedClass = _schoolDataService.classes.first;
          if (_selectedClass!.subjectIds.isNotEmpty) {
             _selectedSubjectId = _selectedClass!.subjectIds.first;
          }
      } else {
          _selectedClass = null;
          _selectedSubjectId = null;
      }
  }

  void _disposeControllers() {
    // Kaba saar dhammaan controllers-ka
    _markControllers.forEach((_, controller) => controller.dispose());
    _markControllers.clear();
  }

  @override
  void dispose() {
    _disposeControllers();
    super.dispose();
  }
  
  // Function to handle class change and reset subject selection
  void _onClassChanged(SchoolClass? newClass) {
      if (newClass != null) {
          _disposeControllers();
          setState(() {
              _selectedClass = newClass;
              _selectedSubjectId = newClass.subjectIds.isNotEmpty ? newClass.subjectIds.first : null;
          });
      }
  }

  // Function to handle exam type change and reset controllers
  void _onExamTypeChanged(ExamType? newExamType) {
      if (newExamType != null) {
          _disposeControllers();
          setState(() {
              _selectedExamType = newExamType;
          });
      }
  }
  
  // HAGAAGINTA: Shaqada ku darista fasalka cusub ee la soo codsaday
  void _addClassAndSelect(SchoolClass newClass) {
      // Waa in dib loo abuuro liiska fasallada oo dhan 
      // Si loo hubiyo in DropdownButton uu cusboonaado
      
      // Tani waa muhiim si loo kicin karo dib u dhiska (rebuild) ee Fasalka cusub
      setState(() {
          _selectedClass = newClass;
          _selectedSubjectId = newClass.subjectIds.isNotEmpty ? newClass.subjectIds.first : null;
      });
      _disposeControllers();
  }
  
  @override
  Widget build(BuildContext context) {
    // Hubi inuu jiro fasal la doortay, haddii kalena dib u bilow xogta
    if (_selectedClass == null && _schoolDataService.classes.isNotEmpty) {
       _initializeSelectedClass(); 
    }
    
    // Hubi inuu jiro fasal la doortay
    if (_selectedClass == null) {
      return Scaffold(
        appBar: _buildAppBar(context), 
        body: _buildNoClassView(context),
      );
    }
    
    final selectedClass = _selectedClass!;
    
    return Scaffold(
      appBar: _buildAppBar(context),
      drawer: _buildDrawer(context), 
      body: Column(
        children: [
          // 1. Dropdown Selections (Class & Exam Type)
          _buildSelectionDropdowns(selectedClass),
          
          // 2. Subject Chips 
          _buildSubjectChips(selectedClass),
          
          // 3. Mark Entry List (Content based on selected Subject)
          Expanded(
            child: _selectedSubjectId == null
                ? const Center(child: Text('Fadlan Dooro Maaddo'))
                : _buildMarkEntryContent(selectedClass, _selectedSubjectId!),
          ),
        ],
      ),
    );
  }

  // --- UI Components ---
  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.indigo.shade700),
            child: const Text(
              'Menu-ga Natiijooyinka',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.edit_note),
            title: const Text('Gudbinta Natiijooyinka (Macallin)'),
            onTap: () {
              Navigator.pop(context); 
            },
          ),
          ListTile(
            leading: const Icon(Icons.people),
            title: const Text('Eeg Natiijada Ardayda (Students List)'),
            onTap: () {
              Navigator.pop(context); 
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => StudentsListPage(dataService: _schoolDataService),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      // Menu Icon (Leading)
      leading: Builder(
        builder: (context) => IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),
      title: const Text('Gudbinta Natiijooyinka 📝', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      backgroundColor: Colors.indigo.shade700,
      foregroundColor: Colors.white,
      elevation: 4,
      // Settings and Add Class (Actions)
      actions: [
        // Waxaan ku daray badhanka lagu daro maado cusub oo KG ah
        if (_selectedClass != null && _selectedClass!.name.toUpperCase().startsWith('KG'))
          IconButton(
            icon: const Icon(Icons.library_add, color: Colors.white),
            tooltip: 'Ku dar Maado KG ah',
            onPressed: () => _showAddKgSubjectDialog(context),
          ),
        IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            tooltip: 'Deji Max/Passing Marks',
            onPressed: () => _showMarkSettingsDialog(context),
        ),
        IconButton(
            icon: const Icon(Icons.add_box, color: Colors.white),
            tooltip: 'Ku dar Fasalka',
            onPressed: () => _showAddClassDialog(context),
        ),
      ],
    );
  }
  
  Widget _buildSelectionDropdowns(SchoolClass currentClass) {
      return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
              children: [
                  Expanded(child: _buildClassDropdown(currentClass)),
                  const SizedBox(width: 16),
                  Expanded(child: _buildExamTypeDropdown()),
              ],
          ),
      );
  }

  Widget _buildClassDropdown(SchoolClass currentClass) {
        return DropdownButtonFormField<SchoolClass>(
          value: currentClass,
          decoration: InputDecoration(
              labelText: 'Dooro Fasalka',
              prefixIcon: const Icon(Icons.class_, color: Colors.indigo),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          ),
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down),
          style: TextStyle(color: Colors.indigo.shade800, fontSize: 14, fontWeight: FontWeight.w600),
          items: _schoolDataService.classes.map((SchoolClass schoolClass) {
            return DropdownMenuItem<SchoolClass>(
              value: schoolClass,
              child: Text(schoolClass.name),
            );
          }).toList(),
          onChanged: _onClassChanged,
        );
      }
    
  Widget _buildExamTypeDropdown() {
        return DropdownButtonFormField<ExamType>(
            value: _selectedExamType,
            decoration: InputDecoration(
                labelText: 'Nooca Imtixaanka',
                prefixIcon: const Icon(Icons.assessment, color: Colors.indigo),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            ),
            isExpanded: true,
            icon: const Icon(Icons.keyboard_arrow_down),
            style: TextStyle(color: Colors.indigo.shade800, fontSize: 14, fontWeight: FontWeight.w600),
            items: ExamType.values.map((ExamType examType) {
              return DropdownMenuItem<ExamType>(
                value: examType,
                child: Text(examType.name.split('(').first.trim()),
              );
            }).toList(),
            onChanged: _onExamTypeChanged,
        );
      }
  
  Widget _buildSubjectChips(SchoolClass selectedClass) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: selectedClass.subjectIds.map((subId) {
              final subject = _schoolDataService.getSubjectById(subId);
              if (subject == null) return const SizedBox.shrink();
              
              final isSelected = _selectedSubjectId == subId;
              
              return Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: ActionChip(
                  avatar: isSelected 
                      ? const Icon(Icons.check, size: 18, color: Colors.white)
                      : null,
                  label: Text(subject.name),
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : Colors.indigo.shade800,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                  backgroundColor: isSelected ? Colors.indigo.shade700 : Colors.indigo.shade100,
                  side: BorderSide(color: Colors.indigo.shade400, width: 1.5),
                  onPressed: () {
                      if (_selectedSubjectId != subId) {
                         _disposeControllers();
                          setState(() {
                              _selectedSubjectId = subId;
                          });
                      }
                  },
                ),
              );
            }).toList(),
          ),
        ),
      );
  }

  Widget _buildMarkEntryContent(SchoolClass schoolClass, String subjectId) {
    final subject = _schoolDataService.getSubjectById(subjectId);
    if (subject == null) {
        return const Center(child: Text('Maaddada lama helin.'));
    }
    
    final students = _schoolDataService.getStudentsByClassId(schoolClass.id);
    final config = _schoolDataService.getExamConfig(_selectedExamType);

    if (students.isEmpty) {
      return Center(child: Text('Ma jiraan arday ku diiwaangashan ${schoolClass.name}.'));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Container(
             padding: const EdgeInsets.all(10.0),
             decoration: BoxDecoration(
                 color: Colors.indigo.shade50,
                 borderRadius: BorderRadius.circular(10),
                 border: Border.all(color: Colors.indigo.shade200),
             ),
             child: Text(
                 'Maadada: ${subject.name} | Max Mark: ${config.maxMark} | Baasitaanka: ${config.passingMark}', 
                 style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo.shade700, fontSize: 14),
                 textAlign: TextAlign.center,
             ),
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            itemCount: students.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final student = students[index];
              // Key for controller is unique to student/class/subject/exam
              final key = '${student.id}_${student.classId}_${subject.id}_${_selectedExamType.name}'; 
              final existingMark = _schoolDataService.getExamMark(student.id, student.classId, subject.id, _selectedExamType); 
              
              if (!_markControllers.containsKey(key)) {
                // Initialize controller text based on existing mark (NE or Mark)
                final initialMark = existingMark.isAttempted ? existingMark.mark.toString() : 'NE';
                _markControllers[key] = TextEditingController(text: initialMark);
              }
              
              final controller = _markControllers[key];

              if (controller == null) return const SizedBox.shrink();

              return Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.indigo,
                        child: Text('${index + 1}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(student.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      ),
                      const SizedBox(width: 10),
                      SizedBox(
                        width: 80,
                        child: TextFormField(
                          controller: controller,
                          keyboardType: TextInputType.text, // Must be text to allow 'NE'
                          textAlign: TextAlign.center,
                          decoration: InputDecoration(
                            hintText: 'Mark/NE',
                            labelText: 'Darajo',
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                            isDense: true,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.green.shade400,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.save, size: 20, color: Colors.white),
                          tooltip: 'Save Mark',
                          onPressed: () => _saveMarkAction(context, student, subject, _selectedExamType, controller, config.maxMark), 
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
    );
  }
  
  void _saveMarkAction(BuildContext context, Student student, Subject subject, ExamType examType, TextEditingController controller, int maxMark) {
    final markText = controller.text.trim();
    final classId = student.classId; 

    if (markText.toUpperCase() == 'NE') {
        _schoolDataService.saveMark(student.id, classId, subject.id, examType, 0, isAttempted: false);
        controller.text = 'NE';
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text('${student.name} ${subject.name}: NE la diiwaangeliyay.'),
                backgroundColor: Colors.orange,
            ),
        );
    } else {
        final mark = int.tryParse(markText);
        if (mark != null && mark >= 0 && mark <= maxMark) {
          _schoolDataService.saveMark(student.id, classId, subject.id, examType, mark, isAttempted: true);
          controller.text = mark.toString();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${student.name} mark for ${subject.name} saved: $mark/$maxMark'),
              backgroundColor: Colors.green,
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Fadlan geli darajo sax ah (0 - $maxMark) ama NE.'),
              backgroundColor: Colors.red,
            ),
          );
        }
    }
  }

  void _showMarkSettingsDialog(BuildContext context) {
    // Logic for Mark Settings Dialog (Max Mark and Passing Mark)
    final Map<ExamType, TextEditingController> maxControllers = {};
    final Map<ExamType, TextEditingController> passingControllers = {};
    
    for (var type in ExamType.values) {
        final config = _schoolDataService.getExamConfig(type);
        maxControllers[type] = TextEditingController(text: config.maxMark.toString());
        passingControllers[type] = TextEditingController(text: config.passingMark.toString());
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Dejinta Marks-ka Imtixaannada'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView(
              shrinkWrap: true,
              children: ExamType.values.map((type) {
                final maxController = maxControllers[type]!;
                final passingController = passingControllers[type]!;

                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(type.name.split('(').first.trim(), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.indigo.shade800)),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: maxController,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(labelText: 'Max Mark'),
                              onChanged: (value) {
                                final mark = int.tryParse(value);
                                if (mark != null && mark >= 0) {
                                  _schoolDataService.setExamMaxMark(type, mark);
                                }
                              },
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              controller: passingController,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(labelText: 'Passing Mark'),
                              onChanged: (value) {
                                final mark = int.tryParse(value);
                                if (mark != null && mark >= 0) {
                                  _schoolDataService.setExamPassingMark(type, mark);
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          actions: [
         TextButton(
  onPressed: () {
    for (var controller in maxControllers.values) {
      controller.dispose();
    }
    for (var controller in passingControllers.values) {
      controller.dispose();
    }
    Navigator.of(dialogContext).pop();
    setState(() {});
  },
  style: ButtonStyle(
    backgroundColor: MaterialStateProperty.resolveWith<Color?>(
      (Set<MaterialState> states) {
        if (states.contains(MaterialState.hovered)) {
          return Colors.green; // background color when hovered
        }
        return null; // default transparent
      },
    ),
    foregroundColor: MaterialStateProperty.resolveWith<Color?>(
      (Set<MaterialState> states) {
        if (states.contains(MaterialState.hovered)) {
          return Colors.white; // text color when hovered
        }
        return Colors.black; // default text color
      },
    ),
  ),
  child: const Text('Save & Close'),
)

          ],
        );
      },
    );
  }
  
  // Shaqada Lagu Daro Maado Cusub oo KG ah
  void _showAddKgSubjectDialog(BuildContext context) {
      if (_selectedClass == null || !_selectedClass!.name.toUpperCase().startsWith('KG')) return;
      
      // Maadooyinka aan ku jirin KG-ga hadda
      final availableSubjects = _schoolDataService.getAvailableSubjectsForKg(_selectedClass!.id);

      if (availableSubjects.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Dhammaan maadooyinka ayaa horey ugu jira fasalkan KG-ga.'),
              backgroundColor: Colors.blue,
            ),
          );
          return;
      }
      
      String? selectedSubjectId;

      showDialog(
          context: context,
          builder: (dialogContext) {
              return AlertDialog(
                  title: Text('Ku dar Maado Cusub ${_selectedClass!.name}'),
                  content: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(labelText: 'Dooro Maaddada'),
                      items: availableSubjects.map((sub) {
                          return DropdownMenuItem(
                              value: sub.id,
                              child: Text(sub.name),
                          );
                      }).toList(),
                      onChanged: (value) {
                          selectedSubjectId = value;
                      },
                      // Waxaan u baahanahay inaan u bilowno null si aan ugu qasbino doorasho
                      // Haddii DropdownButtonFormField uusan helin qiimo bilow ah, wuxuu noqdaa mid aan la dooran karin.
                      // Halkan waxaan ku kalsoonahay in liisku uusan madhnayn
                  ),
                  actions: [
                      TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Kansal')),
                      ElevatedButton(
                          onPressed: () {
                              if (selectedSubjectId != null) {
                                  _schoolDataService.addSubjectToKgClass(_selectedClass!.id, selectedSubjectId!);
                                  Navigator.pop(dialogContext);
                                  // Dib u dhis si loo cusboonaysiiyo chips-ka
                                  setState(() {}); 
                              }
                          },
                          child: const Text('Ku dar'),
                      ),
                  ],
              );
          }
      );
  }

  void _showAddClassDialog(BuildContext context) {
      final TextEditingController nameController = TextEditingController();
      showDialog(
        context: context, 
        builder: (dialogContext) {
          return AlertDialog(
            title: const Text('Ku dar Fasalka Cusub 🏫'),
            content: TextField(
              controller: nameController, 
              autofocus: true, 
              decoration: const InputDecoration(
                labelText: 'Magaca Fasalka (Tusaale: KG 1 ama Class 9)', 
                border: OutlineInputBorder()
              ),
            ),
            actions: <Widget>[
              TextButton(
                child: const Text('Kansal'), 
                onPressed: () {
                  Navigator.of(dialogContext).pop();
                  nameController.dispose();
                }
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo.shade700, foregroundColor: Colors.white),
                child: const Text('Ku dar Fasalka'),
                onPressed: () {
                  if (nameController.text.trim().isNotEmpty) {
                    final newClass = _schoolDataService.addNewClass(nameController.text.trim());
                    
                    // ISTICMAALKA HAGAAGSAN: Wac shaqada cusboonaysiinta state-ka
                    _addClassAndSelect(newClass); 
                    
                    Navigator.of(dialogContext).pop(); 
                    nameController.dispose();
                  }
                },
              ),
            ],
          );
        },
      );
    }
  
  Widget _buildNoClassView(BuildContext context) {
    return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.school, size: 80, color: Colors.grey),
                const SizedBox(height: 16),
                const Text(
                  'Ma jirto Fasallo diiwaangashan.',
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  icon: const Icon(Icons.add_box),
                  label: const Text('Ku dar Fasalka Koowaad'),
                  onPressed: () => _showAddClassDialog(context),
                ),
              ],
            ),
          );
  }
}

// ---------------------------------------------------------------------------
// 4.2 STUDENTS LIST PAGE
// ---------------------------------------------------------------------------

class StudentsListPage extends StatefulWidget {
  final SchoolDataService dataService;

  const StudentsListPage({super.key, required this.dataService});
  
  @override
  State<StudentsListPage> createState() => _StudentsListPageState();
}

class _StudentsListPageState extends State<StudentsListPage> {
  ExamType _selectedViewExam = ExamType.finalExam; 

  @override
  Widget build(BuildContext context) {
    final allStudents = widget.dataService.classes.expand((c) => widget.dataService.getStudentsByClassId(c.id)).toList();
    
    final Map<String, List<Student>> studentsByClass = {};
    for (var student in allStudents) {
      SchoolClass? schoolClass;
      try {
        schoolClass = widget.dataService.classes.firstWhere((c) => c.id == student.classId);
      } catch (e) {
        continue; 
      }
      studentsByClass.putIfAbsent(schoolClass.name, () => []).add(student);
    }
    
    final sortedClassNames = studentsByClass.keys.toList()..sort();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dooro Ardayga Natiijadiisa', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blueGrey.shade700,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Eeg Natiijada Nooca Exam-ka: ', 
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.blueGrey.shade800)
                  ),
                ),
                DropdownButton<ExamType>(
                  value: _selectedViewExam,
                  icon: const Icon(Icons.keyboard_arrow_down, color: Colors.indigo),
                  elevation: 16,
                  style: TextStyle(color: Colors.indigo.shade800, fontSize: 16, fontWeight: FontWeight.bold),
                  underline: Container(height: 2, color: Colors.indigo),
                  onChanged: (ExamType? newValue) {
                    setState(() {
                      _selectedViewExam = newValue!;
                    });
                  },
                  items: ExamType.values.map<DropdownMenuItem<ExamType>>((ExamType value) {
                    return DropdownMenuItem<ExamType>(
                      value: value,
                      child: Text(value.name),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: ListView.builder(
              itemCount: sortedClassNames.length,
              itemBuilder: (context, index) {
                final className = sortedClassNames[index];
                final studentsInClass = studentsByClass[className]!;
                
                return ExpansionTile(
                  title: Text(className, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  leading: const Icon(Icons.school, color: Colors.blueGrey),
                  children: studentsInClass.map((student) {
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.indigo.shade400,
                        child: Text(student.name.split(' ').map((e) => e.substring(0, 1)).join(), style: const TextStyle(color: Colors.white, fontSize: 12)),
                      ),
                      title: Text(student.name),
                      subtitle: Text('Fasalka: $className'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => StudentResultPage(
                              student: student, 
                              dataService: widget.dataService,
                              viewingExamType: _selectedViewExam,
                            ),
                          ),
                        );
                      },
                    );
                  }).toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}


// ---------------------------------------------------------------------------
// 4.3 STUDENT RESULT PAGE
// ---------------------------------------------------------------------------

class StudentResultPage extends StatefulWidget {
  final Student student;
  final SchoolDataService dataService;
  final ExamType viewingExamType; 

  const StudentResultPage({
    super.key,
    required this.student,
    required this.dataService,
    required this.viewingExamType, 
  });
  
  @override
  State<StudentResultPage> createState() => _StudentResultPageState();
}

class _StudentResultPageState extends State<StudentResultPage> {
  // Controller si loo dhaqaajiyo xaga hoose
  final ScrollController _scrollController = ScrollController();
  
  @override
  void initState() {
    super.initState();
    // Adeegso addPostFrameCallback si loo hubiyo in widget-ku uu dhisanyahay
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // Go'aami Midabka Guud ee Header-ka (statusColor)
  Color _getFinalHeaderColor(double percentage, int failedSubjects, int subjectsWithNoGrade) {
      if (subjectsWithNoGrade > 0) return Colors.blueGrey.shade600;
      
      if (failedSubjects > 0) return Colors.red.shade700;
      
      if (percentage >= 80) return Colors.green.shade700;
      if (percentage >= 50) return Colors.orange.shade700;
      
      // Haddii kale, dhicis (in kasta oo xisaabinta sare ay tan ka hortagayso)
      return Colors.red.shade700; 
  }
  
  // Go'aami qoraalka Header-ka
  String _getFinalHeaderText(double percentage, int failedSubjects, int subjectsWithNoGrade) {
      if (subjectsWithNoGrade > 0) return 'NG (Natiijo La\'aan)';
      
      if (failedSubjects > 0) return 'Dhicis (Failing)';
      
      if (percentage >= 80) return 'Aad U Fiican (Excellent)';
      if (percentage >= 50) return 'Ku Gudbay (Passing)';
      
      return 'Dhicis (Failing)';
  }


  @override
  Widget build(BuildContext context) {
    SchoolClass? schoolClass;
     try {
      // Sax: Isticmaal student.classId
      schoolClass = widget.dataService.classes.firstWhere((c) => c.id == widget.student.classId);
    } catch (e) {
      schoolClass = null;
    }
    
    if (schoolClass == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Natiijada La Waayay', style: TextStyle(color: Colors.white))),
        body: Center(child: Text('Fasalka ${widget.student.classId} Lama Helin')), 
      );
    }

    // --- QAABKA 1: Final Exam View (Total Term + Overall Final Grade) ---
    if (widget.viewingExamType == ExamType.finalExam) {
      
      int finalMarksObtainedSum = 0; 
      int finalMarksPossibleSum = 0; 
      int totalOverallMarks = 0; 
      int totalOverallPossible = 0; 
      int failedSubjects = 0;
      int subjectsWithNoGrade = 0; 
      
      final finalExamConfig = widget.dataService.getExamConfig(ExamType.finalExam);
      final subjectFinalMax = finalExamConfig.maxMark; 
      
      for (var subId in schoolClass.subjectIds) {
        int subjectMaxPossible = 0;
        int subjectObtainedTotal = 0;
        bool subjectFailed = false; // Runta haddii ay jirto hal dhicis
        bool allExamsNotAttempted = true; 
        
        for (var examType in ExamType.values) {
          final config = widget.dataService.getExamConfig(examType);
          // Sax: Isticmaal student.classId
          final mark = widget.dataService.getExamMark(widget.student.id, widget.student.classId, subId, examType);
          
          subjectMaxPossible += config.maxMark;
          
          if (mark.isAttempted) {
             subjectObtainedTotal += mark.mark;
             allExamsNotAttempted = false; 
          }
          
          // Cilad dhicis ah: Hubi haddii imtixaan kasta uu ka hooseeyo baasitaanka
          if (mark.isAttempted && mark.mark < config.passingMark) {
            subjectFailed = true;
          }
          
          if (examType == ExamType.finalExam && mark.isAttempted) {
              finalMarksObtainedSum += mark.mark;
              finalMarksPossibleSum += subjectFinalMax;
          }
        }
        
        totalOverallPossible += subjectMaxPossible;
        totalOverallMarks += subjectObtainedTotal;
        
        if (allExamsNotAttempted) {
            subjectsWithNoGrade++;
        }
        if (subjectFailed) {
           failedSubjects++;
        }
      }
      
      double overallFinalPercentage = finalMarksPossibleSum > 0 
          ? (finalMarksObtainedSum / finalMarksPossibleSum) * 100 
          : 0.0;
          
      final overallGrade = calculatePercentageGrade(overallFinalPercentage);
      // HAGAAGINTA: Midabka Guud ee Header-ka
      final headerColor = _getFinalHeaderColor(overallFinalPercentage, failedSubjects, subjectsWithNoGrade);
      final headerText = _getFinalHeaderText(overallFinalPercentage, failedSubjects, subjectsWithNoGrade);

      // --- MUUQAALKA FINAL EXAM VIEW ---
      return Scaffold(
        appBar: AppBar(
          title: Text('${widget.student.name} Natiijada Guud', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          backgroundColor: headerColor, // HAGAAGINTA: Isticmaal midabka darajada guud
          foregroundColor: Colors.white,
        ),
        body: SingleChildScrollView(
          controller: _scrollController, // Ku dar ScrollController
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSummaryCard(
                widget.student, schoolClass.name, totalOverallMarks, totalOverallPossible, overallGrade, failedSubjects, overallFinalPercentage, subjectsWithNoGrade, headerColor, headerText
              ),
              const SizedBox(height: 20),
              const Text('Faahfaahinta Maaddooyinka (Total Term):', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const Divider(),
              
              // Qaybta Faahfaahinta Maadooyinka
              ListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(), // Tani waxay ka hortagaysaa scroll-ka laba jibbaaran
                children: schoolClass.subjectIds.map((subId) {
                     final subject = widget.dataService.getSubjectById(subId);
                     
                     if (subject == null) return const SizedBox.shrink(); 

                     int totalObtained = 0;
                     int totalMax = 0;
                     bool subjectFailed = false;
                     bool allExamsNotAttempted = true; 
                     
                     for (var examType in ExamType.values) {
                        final config = widget.dataService.getExamConfig(examType);
                        // Sax: Isticmaal student.classId
                        final mark = widget.dataService.getExamMark(widget.student.id, widget.student.classId, subId, examType);
                        
                        totalMax += config.maxMark;
                        
                        if (mark.isAttempted) {
                           totalObtained += mark.mark;
                           allExamsNotAttempted = false;
                        }
                        if (mark.isAttempted && mark.mark < config.passingMark) {
                           subjectFailed = true;
                        }
                     }
                     
                     Color subjectStatusColor;
                     String statusText;
                  
                     if (allExamsNotAttempted) { 
                         subjectStatusColor = Colors.blueGrey.shade700;
                         statusText = 'NG (No Grade)';
                     } else if (subjectFailed) {
                         subjectStatusColor = Colors.red.shade700;
                         statusText = 'Dhicis';
                     } else {
                         subjectStatusColor = Colors.green.shade700;
                         statusText = 'Baas';
                     }
                     
                     return _buildSubjectResultCard(
                       subject, 
                       widget.dataService, 
                       subjectStatusColor, // Midabka La Hagaajiyay
                       statusText, 
                       totalMax, 
                       totalObtained, 
                       subId, 
                       widget.student.classId, // Sax: Isticmaal student.classId
                       allExamsNotAttempted 
                     );
                }).toList(),
              ),
              const SizedBox(height: 50), // Meel u dambaysa si scroll-ku u gaadho dhamaadka
            ],
          ),
        ),
      );
    }
    
    // --- QAABKA 2: Single Exam View (Monthly, Mid-Term, Pre-Final) ---
    else {
      final config = widget.dataService.getExamConfig(widget.viewingExamType);
      
      return Scaffold(
        appBar: AppBar(
          title: Text('${widget.student.name} Natiijada ${widget.viewingExamType.name.split('(').first.trim()} Exam', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          backgroundColor: Colors.blueGrey.shade700,
          foregroundColor: Colors.white,
        ),
        body: SingleChildScrollView(
          controller: _scrollController, // Ku dar ScrollController
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                color: Colors.indigo.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Center(
                    child: Text(
                      '${widget.viewingExamType.name.split('(').first.trim()} Exam - Max Mark: ${config.maxMark} | Baasitaanka: ${config.passingMark}',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo.shade800),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              
              const Text('Natiijada Maaddooyinka:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const Divider(),
              
              // Qaybta Natiijada Maadooyinka
              ListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(), // Tani waxay ka hortagaysaa scroll-ka laba jibbaaran
                children: schoolClass.subjectIds.map((subId) {
                    final subject = widget.dataService.getSubjectById(subId);
                    // Sax: Isticmaal student.classId
                    final examMark = widget.dataService.getExamMark(widget.student.id, widget.student.classId, subId, widget.viewingExamType); 
                    
                    if (subject == null) return const SizedBox.shrink();

                    final markColor = getMarkColor(examMark.mark, config.passingMark, examMark.isAttempted);
                    
                    String displayMark;
                    String statusText;
                    
                    if (!examMark.isAttempted) {
                        displayMark = 'NE';
                        statusText = 'NE (No Exam)';
                    } else if (examMark.mark < config.passingMark) {
                        displayMark = examMark.mark.toString();
                        statusText = 'Dhicis';
                    } else {
                        displayMark = examMark.mark.toString();
                        statusText = 'Baas';
                    }
                    
                    return Card(
                      elevation: 1,
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(color: markColor.withOpacity(0.5), width: 1),
                      ),
                      child: ListTile(
                        leading: Icon(Icons.menu_book, color: markColor),
                        title: Text(subject.name, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey.shade800)),
                        subtitle: Text('Status: $statusText', style: TextStyle(color: markColor, fontWeight: FontWeight.w600)),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: markColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '$displayMark / ${config.maxMark}',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: markColor),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 50), // Meel u dambaysa si scroll-ku u gaadho dhamaadka
            ],
          ),
        ),
      );
    }
  }
  
  // --- UI Components for Result Page ---

  Widget _buildSummaryItem(String title, String value, Color color, IconData icon) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        const SizedBox(height: 8),
        Text(title, textAlign: TextAlign.center, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
        Text(value, textAlign: TextAlign.center, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 18)),
      ],
    );
  }

  Widget _buildSummaryCard(Student student, String className, int totalObtained, int totalPossible, String overallGrade, int failedSubjects, double percentage, int ngSubjects, Color headerColor, String headerText) {
     return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '👋 ${student.name} - ${className}',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blueGrey.shade800),
            ),
            Container(
              margin: const EdgeInsets.only(top: 10, bottom: 10),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: headerColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: headerColor),
              ),
              child: Center(
                child: Text(
                  'Darajada Guud: $headerText',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: headerColor),
                ),
              ),
            ),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildSummaryItem(
                  'Grade-ka', 
                  ngSubjects > 0 ? 'NG' : overallGrade, 
                  ngSubjects > 0 ? Colors.blueGrey.shade700 : (percentage < 50 ? Colors.red.shade700 : Colors.indigo), 
                  Icons.star
                ),
                _buildSummaryItem(
                  'Dhicis', 
                  '$failedSubjects Subject', 
                  failedSubjects > 0 ? Colors.red.shade700 : Colors.green.shade700, 
                  Icons.cancel
                ),
                _buildSummaryItem(
                  'NG (No Grade)', 
                  '$ngSubjects Subject', 
                  ngSubjects > 0 ? Colors.blueGrey.shade700 : Colors.green.shade700, 
                  Icons.info
                ),
              ],
            ),
            const Divider(height: 25),
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                    _buildSummaryItem(
                        'Total Score (Isku Darka)', 
                        '$totalObtained/$totalPossible', 
                        Colors.blue.shade700, 
                        Icons.score
                    ),
                    _buildSummaryItem(
                        'Final Exam %', 
                        '${percentage.toStringAsFixed(1)}%', 
                        Colors.purple.shade700, 
                        Icons.percent
                    ),
                ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSubjectResultCard(Subject subject, SchoolDataService dataService, Color statusColor, String statusText, int subjectMax, int subjectObtained, String subId, String classId, bool allExamsNotAttempted) {
    
    String totalDisplay = allExamsNotAttempted ? 'NE/NG' : '$subjectObtained/$subjectMax';

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: statusColor.withOpacity(0.5), width: 2),
      ),
      child: ExpansionTile(
        leading: Icon(Icons.menu_book, color: statusColor),
        title: Text(
          subject.name,
          style: TextStyle(fontWeight: FontWeight.bold, color: statusColor),
        ),
        subtitle: Text(
          'Total: $totalDisplay | Status: $statusText', 
          style: TextStyle(color: statusColor, fontWeight: FontWeight.w600)
        ),
        
        children: [
          ...ExamType.values.map((examType) {
            // Sax: Isticmaal classId-ga saxda ah ee ardayga ka yimid
            final mark = dataService.getExamMark(widget.student.id, classId, subId, examType);
            final config = dataService.getExamConfig(examType);
            final markColor = getMarkColor(mark.mark, config.passingMark, mark.isAttempted);
            
            String markDisplay = mark.isAttempted ? mark.mark.toString() : 'NE';

            return ListTile(
              leading: Icon(examType == ExamType.finalExam ? Icons.school : Icons.check_circle_outline, color: markColor),
              title: Text('${examType.name.split('(').first.trim()} Exam'),
              trailing: Text(
                '$markDisplay/${config.maxMark} (Baasitaanka: ${config.passingMark})',
                style: TextStyle(fontWeight: FontWeight.bold, color: markColor),
              ),
            );
          }).toList(),
          
          ListTile(
            tileColor: statusColor.withOpacity(0.1),
            leading: Icon(Icons.star, color: statusColor),
            title: const Text('Subject Total (Isku Darka 4 Exam)'),
            trailing: Text(
              totalDisplay,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: statusColor),
            ),
          ),
        ],
      ),
    );
  }
}
