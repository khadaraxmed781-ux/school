// student_registration_app.dart - Full Code with Cleaned Logic and Enhanced UI

import 'package:flutter/material.dart';

// U isticmaal koodhkan sidii main.dart
void main() {
  runApp(const StudentRegistrationApp());
}

class StudentRegistrationApp extends StatelessWidget {
  const StudentRegistrationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Registration System',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        appBarTheme: AppBarTheme(
          color: Colors.indigo.shade700,
          foregroundColor: Colors.white,
        ),
      ),
      home: const StudentDashboard(), 
    );
  }
}

// ====================================================================
// 1. STUDENT MODEL AND DATA STORAGE
// ====================================================================

class Student {
  final String id; 
  final String firstName;
  final String middleName;
  final String lastName;
  final String primaryParentNumber;
  final String? secondaryParentNumber; 
  final String district;
  final String neighborhood;
  final String selectedClass;
  final DateTime registrationDate;

  Student({
    required this.firstName,
    required this.middleName,
    required this.lastName,
    required this.primaryParentNumber,
    this.secondaryParentNumber,
    required this.district,
    required this.neighborhood,
    required this.selectedClass,
    String? id, 
    DateTime? registrationDate,
  })  : id = id ?? DateTime.now().millisecondsSinceEpoch.toString(), 
        registrationDate = registrationDate ?? DateTime.now();

  String get fullName => '$firstName $middleName $lastName';

  Student copyWith({
    String? firstName,
    String? middleName,
    String? lastName,
    String? primaryParentNumber,
    String? secondaryParentNumber,
    String? district,
    String? neighborhood,
    String? selectedClass,
  }) {
    return Student(
      id: id,
      firstName: firstName ?? this.firstName,
      middleName: middleName ?? this.middleName,
      lastName: lastName ?? this.lastName,
      primaryParentNumber: primaryParentNumber ?? this.primaryParentNumber,
      // Hubi in secondaryParentNumber uu noqdo null haddii meel maran la diro
      secondaryParentNumber: secondaryParentNumber, 
      district: district ?? this.district,
      neighborhood: neighborhood ?? this.neighborhood,
      selectedClass: selectedClass ?? this.selectedClass,
      registrationDate: registrationDate, 
    );
  }
}

class StudentData {
  static final List<String> classOrder = [
    'KG 1', 'KG 2', 'KG 3',
    'Class 1', 'Class 2', 'Class 3',
    'Class 4', 'Class 5', 'Class 6',
    'Class 7', 'Class 8',
  ];
  
  static final List<Student> _students = [];
  static List<Student> get students => _students;

  static void addStudent(Student student) {
    _students.add(student);
  }

  static void updateStudent(Student updatedStudent) {
    final index = _students.indexWhere((s) => s.id == updatedStudent.id);
    if (index != -1) {
      _students[index] = updatedStudent;
    }
  }

  static void deleteStudent(String studentId) {
    _students.removeWhere((s) => s.id == studentId);
  }
}


// ====================================================================
// 2. STUDENT DASHBOARD (Shaashadda Hore)
// ====================================================================

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Department"),
        centerTitle: true,
      ),
      body: Container(
        padding: const EdgeInsets.all(25.0),
        color: Colors.indigo.shade50, 
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const SizedBox(height: 30),
            Center(
              child: Icon(
                Icons.school, 
                size: 90,
                color: Colors.indigo.shade700,
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              "Student Registration Dashboard",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 10),
            
            const Text(
              "Please select an action below:",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 60),

            _buildFeatureButton(
              context,
              title: "New Student Registration",
              subtitle: "(Diiwaangelin Cusub)",
              icon: Icons.person_add,
              color: Colors.blue.shade600,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ClassSelectionPage()),
                );
              },
            ),
            const SizedBox(height: 20),

            _buildFeatureButton(
              context,
              title: "View Student Directory",
              subtitle: "(Liiska Ardayda)",
              icon: Icons.assignment_ind,
              color: Colors.green.shade600,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const StudentListPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureButton(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ElevatedButton.icon(
      icon: Icon(icon, size: 28),
      label: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            Text(subtitle, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.normal)),
          ],
        ),
      ),
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        elevation: 5,
      ),
      onPressed: onTap,
    );
  }
}

// ====================================================================
// 3. CLASS SELECTION PAGE (Doorashada Fasalka)
// ====================================================================

class ClassSelectionPage extends StatefulWidget {
  const ClassSelectionPage({super.key});

  @override
  State<ClassSelectionPage> createState() => _ClassSelectionPageState();
}

class _ClassSelectionPageState extends State<ClassSelectionPage> {
  String? _selectedClass;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Student Class"),
        backgroundColor: Colors.blue.shade600,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Padding(
              padding: const EdgeInsets.all(25.0),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.class_, size: 60, color: Colors.blue.shade700),
                    const SizedBox(height: 15),
                    const Text(
                      "Choose the class to register the student in:",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 30),
                    
                    DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        labelText: "Select Class",
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        prefixIcon: const Icon(Icons.school, color: Colors.blue),
                      ),
                      value: _selectedClass,
                      items: StudentData.classOrder.map((String className) {
                        return DropdownMenuItem<String>(
                          value: className,
                          child: Text(className),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          _selectedClass = newValue;
                        });
                      },
                      validator: (value) => value == null ? 'Please select a class' : null,
                    ),
                    const SizedBox(height: 40),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.arrow_forward),
                        label: const Text("Proceed to Registration"),
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: Colors.green,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => StudentRegisterPage(
                                        initialClass: _selectedClass!,
                                      )),
                            );
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ====================================================================
// 4. STUDENT REGISTER PAGE (Diiwaangelin)
// ====================================================================

class StudentRegisterPage extends StatefulWidget {
  final String initialClass;
  const StudentRegisterPage({super.key, required this.initialClass});

  @override
  State<StudentRegisterPage> createState() => _StudentRegisterPageState();
}

class _StudentRegisterPageState extends State<StudentRegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _middleNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _primaryParentNumberController = TextEditingController(); 
  final TextEditingController _secondaryParentNumberController = TextEditingController();
  final TextEditingController _districtController = TextEditingController();
  final TextEditingController _neighborhoodController = TextEditingController();

  late String _selectedClass; 

  @override
  void initState() {
    super.initState();
    _selectedClass = widget.initialClass;
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _middleNameController.dispose();
    _lastNameController.dispose();
    _primaryParentNumberController.dispose();
    _secondaryParentNumberController.dispose();
    _districtController.dispose();
    _neighborhoodController.dispose();
    super.dispose();
  }

  void _registerStudent() {
    if (_formKey.currentState!.validate()) {
      final String secondaryPhone = _secondaryParentNumberController.text.trim();
      
      final newStudent = Student(
        firstName: _firstNameController.text.trim(),
        middleName: _middleNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
        primaryParentNumber: _primaryParentNumberController.text.trim(),
        secondaryParentNumber: secondaryPhone.isEmpty ? null : secondaryPhone,
        district: _districtController.text.trim(),
        neighborhood: _neighborhoodController.text.trim(),
        selectedClass: _selectedClass,
      );

      StudentData.addStudent(newStudent);
      _showSuccessDialog(context, newStudent.fullName);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("New Student Registration"),
        backgroundColor: Colors.green.shade700,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 10,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      "Registering for Class: $_selectedClass",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade700,
                      ),
                    ),
                  ),
                  const Divider(height: 30, thickness: 1.5),

                  _buildSectionTitle("Student's Full Name (Magaca Saddexan)"),
                  _buildTextField(_firstNameController, "First Name"),
                  const SizedBox(height: 12),
                  _buildTextField(_middleNameController, "Middle Name"),
                  const SizedBox(height: 12),
                  _buildTextField(_lastNameController, "Last Name"),
                  const SizedBox(height: 30),

                  _buildSectionTitle("Parent Contact Info (Lambarka Waalidka)"),
                  _buildTextField(_primaryParentNumberController, "Primary Parent Phone (Required)",
                      keyboardType: TextInputType.phone, icon: Icons.phone),
                  const SizedBox(height: 12),
                  _buildTextField(_secondaryParentNumberController, "Secondary Parent Phone (Optional)",
                      keyboardType: TextInputType.phone, isRequired: false, icon: Icons.phone_android),
                  const SizedBox(height: 30),

                  _buildSectionTitle("Address Information (Cinwaanka)"),
                  _buildTextField(_districtController, "District (Degmada)", icon: Icons.location_city),
                  const SizedBox(height: 12),
                  _buildTextField(_neighborhoodController, "Neighborhood (Xaafadda)", icon: Icons.location_on),
                  const SizedBox(height: 40),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.save),
                      label: const Text("Register Student",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: Colors.green.shade700,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 5,
                      ),
                      onPressed: _registerStudent,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Text(
        title,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.green.shade900),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label,
      {TextInputType keyboardType = TextInputType.text, bool isRequired = true, IconData icon = Icons.person_outline}) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.green),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.green.shade700, width: 2)),
      ),
      validator: (value) {
        if (isRequired && (value == null || value.isEmpty)) {
          return "Please enter $label";
        }
        return null;
      },
    );
  }

  void _showSuccessDialog(BuildContext context, String studentName) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Registration Successful 🎉", style: TextStyle(color: Colors.green)),
        content: Text(
          "Student $studentName has been successfully registered to class $_selectedClass.",
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.popUntil(context, (route) => route.isFirst); 
            },
            child: const Text("OK", style: TextStyle(color: Colors.green)),
          ),
        ],
      ),
    );
  }
}

// ====================================================================
// 5. STUDENT EDIT PAGE (Shaashadda wax ka beddelka)
// ====================================================================

class StudentEditPage extends StatefulWidget {
  final Student student;
  const StudentEditPage({super.key, required this.student});

  @override
  State<StudentEditPage> createState() => _StudentEditPageState();
}

class _StudentEditPageState extends State<StudentEditPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _firstNameController;
  late TextEditingController _middleNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _primaryParentNumberController; 
  late TextEditingController _secondaryParentNumberController;
  late TextEditingController _districtController;
  late TextEditingController _neighborhoodController;
  late String _selectedClass;

  @override
  void initState() {
    super.initState();
    final s = widget.student;
    _firstNameController = TextEditingController(text: s.firstName);
    _middleNameController = TextEditingController(text: s.middleName);
    _lastNameController = TextEditingController(text: s.lastName);
    _primaryParentNumberController = TextEditingController(text: s.primaryParentNumber);
    _secondaryParentNumberController = TextEditingController(text: s.secondaryParentNumber ?? '');
    _districtController = TextEditingController(text: s.district);
    _neighborhoodController = TextEditingController(text: s.neighborhood);
    _selectedClass = s.selectedClass;
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _middleNameController.dispose();
    _lastNameController.dispose();
    _primaryParentNumberController.dispose();
    _secondaryParentNumberController.dispose();
    _districtController.dispose();
    _neighborhoodController.dispose();
    super.dispose();
  }

  void _updateStudent() {
    if (_formKey.currentState!.validate()) {
      final String secondaryPhone = _secondaryParentNumberController.text.trim();

      final updatedStudent = widget.student.copyWith(
        firstName: _firstNameController.text.trim(),
        middleName: _middleNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
        primaryParentNumber: _primaryParentNumberController.text.trim(),
        secondaryParentNumber: secondaryPhone.isEmpty ? null : secondaryPhone,
        district: _districtController.text.trim(),
        neighborhood: _neighborhoodController.text.trim(),
        selectedClass: _selectedClass,
      );

      StudentData.updateStudent(updatedStudent);
      Navigator.pop(context, true); 
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Edit Student: ${widget.student.fullName}"),
        backgroundColor: Colors.amber.shade700,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 10,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle("Update Class"),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: "Class",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      prefixIcon: const Icon(Icons.school, color: Colors.amber),
                    ),
                    value: _selectedClass,
                    items: StudentData.classOrder.map((String className) {
                      return DropdownMenuItem<String>(
                        value: className,
                        child: Text(className),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        _selectedClass = newValue!;
                      });
                    },
                  ),
                  const SizedBox(height: 30),

                  _buildSectionTitle("Student's Full Name"),
                  _buildTextField(_firstNameController, "First Name", icon: Icons.person, color: Colors.amber),
                  const SizedBox(height: 12),
                  _buildTextField(_middleNameController, "Middle Name", icon: Icons.person, color: Colors.amber),
                  const SizedBox(height: 12),
                  _buildTextField(_lastNameController, "Last Name", icon: Icons.person, color: Colors.amber),
                  const SizedBox(height: 30),

                  _buildSectionTitle("Parent Contact Info"),
                  _buildTextField(_primaryParentNumberController, "Primary Parent Phone (Required)",
                      keyboardType: TextInputType.phone, icon: Icons.phone, color: Colors.amber),
                  const SizedBox(height: 12),
                  _buildTextField(_secondaryParentNumberController, "Secondary Parent Phone (Optional)",
                      keyboardType: TextInputType.phone, isRequired: false, icon: Icons.phone_android, color: Colors.amber),
                  const SizedBox(height: 30),

                  _buildSectionTitle("Address Information"),
                  _buildTextField(_districtController, "District", icon: Icons.location_city, color: Colors.amber),
                  const SizedBox(height: 12),
                  _buildTextField(_neighborhoodController, "Neighborhood", icon: Icons.location_on, color: Colors.amber),
                  const SizedBox(height: 40),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.update),
                      label: const Text("Update Student Info",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: Colors.amber.shade700,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 5,
                      ),
                      onPressed: _updateStudent,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Text(
        title,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.indigo.shade900),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label,
      {TextInputType keyboardType = TextInputType.text, bool isRequired = true, IconData icon = Icons.person_outline, Color color = Colors.green}) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: color),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: color, width: 2)),
      ),
      validator: (value) {
        if (isRequired && (value == null || value.isEmpty)) {
          return "Please enter $label";
        }
        return null;
      },
    );
  }
}


// ====================================================================
// 6. STUDENT LIST PAGE (Liiska Ardayda leh Animations/Qurxinta Cusub)
// ====================================================================

class StudentListPage extends StatefulWidget {
  const StudentListPage({super.key});

  @override
  State<StudentListPage> createState() => _StudentListPageState();
}

class _StudentListPageState extends State<StudentListPage> {
  Map<String, List<Student>> _groupedStudents = {};

  final Color kgColor = Colors.pink.shade100;
  final Color classColor = Colors.lightBlue.shade100;

  @override
  void initState() {
    super.initState();
    _groupStudentsByClass();
  }
  
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _groupStudentsByClass();
  }

  void _groupStudentsByClass() {
    final Map<String, List<Student>> grouped = {};
    for (var student in StudentData.students) {
      if (!grouped.containsKey(student.selectedClass)) {
        grouped[student.selectedClass] = [];
      }
      grouped[student.selectedClass]!.add(student);
    }

    final sortedGrouped = <String, List<Student>>{};
    for (var className in StudentData.classOrder) {
      if (grouped.containsKey(className)) {
        sortedGrouped[className] = grouped[className]!;
      }
    }

    // Hubi isbeddelka ka hor intaadan cusboonaysiinin setState
    bool dataChanged = false;
    if (_groupedStudents.length != sortedGrouped.length) {
      dataChanged = true;
    } else {
        // Hubi in liisaska gudahooda ay jiraan isbeddello
        for (var entry in sortedGrouped.entries) {
          if (_groupedStudents[entry.key]?.length != entry.value.length) {
            dataChanged = true;
            break;
          }
        }
    }

    if (dataChanged) {
       setState(() {
         _groupedStudents = sortedGrouped;
       });
    }
  }

  void _navigateToEditPage(Student student) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StudentEditPage(student: student),
      ),
    );

    if (result == true) {
      _groupStudentsByClass(); 
    }
  }

  void _confirmDelete(String studentId, String studentName) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Confirm Delete"),
        content: Text("Are you sure you want to remove $studentName from the school records? This action cannot be undone."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              StudentData.deleteStudent(studentId);
              Navigator.pop(ctx);
              _groupStudentsByClass(); 
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int totalStudents = StudentData.students.length;

    return Scaffold(
      appBar: AppBar(
        title: Text("Student Directory ($totalStudents)"),
        backgroundColor: Colors.orange.shade700,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orange.shade50, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: totalStudents == 0
            ? _buildEmptyListMessage(context)
            : ListView.builder(
                padding: const EdgeInsets.all(15),
                itemCount: _groupedStudents.length,
                itemBuilder: (context, index) {
                  final entry = _groupedStudents.entries.elementAt(index);
                  return _buildClassExpansionTile(entry.key, entry.value);
                },
              ),
      ),
    );
  }
  
  Widget _buildEmptyListMessage(BuildContext context) {
      return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.people_alt_outlined, size: 80, color: Colors.grey.shade400),
              const SizedBox(height: 10),
              const Text(
                "No students registered yet.",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () {
                   Navigator.push(context, MaterialPageRoute(builder: (context) => const ClassSelectionPage()));
                }, 
                icon: const Icon(Icons.person_add), 
                label: const Text("Register a Student"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
              )
            ],
          ),
        );
  }
  
  Color _getClassColor(String className) {
    if (className.startsWith('KG')) return kgColor;
    if (className.startsWith('Class')) return classColor;
    return Colors.grey.shade100;
  }
  
  IconData _getClassIcon(String className) {
    if (className.startsWith('KG')) return Icons.child_care;
    return Icons.menu_book;
  }

  Widget _buildClassExpansionTile(String className, List<Student> students) {
    final baseColor = _getClassColor(className);
    final isKG = className.startsWith('KG');
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Card(
        elevation: 10,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        clipBehavior: Clip.antiAlias, 
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [baseColor, Colors.white],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
              leading: Icon(_getClassIcon(className), color: isKG ? Colors.pink.shade700 : Colors.blue.shade700, size: 30),
              title: Text(
                "View $className", 
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 19,
                  color: Colors.indigo.shade900,
                ),
              ),
              subtitle: Text(
                "${students.length} Students Enrolled",
                style: TextStyle(color: Colors.grey.shade700),
              ),
              trailing: Icon(
                Icons.keyboard_arrow_down,
                color: isKG ? Colors.pink.shade700 : Colors.blue.shade700,
              ),
              children: students.map((student) {
                // Animation fudud (AnimatedOpacity) oo la isticmaalayo liiska
                return AnimatedOpacity(
                  opacity: 1.0, // Had iyo jeer ha muuqdo
                  duration: const Duration(milliseconds: 300), 
                  child: _buildStudentListTile(student, isKG: isKG),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStudentListTile(Student student, {required bool isKG}) {
    final actionColor = isKG ? Colors.pink.shade500 : Colors.blue.shade500;
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.only(left: 20, right: 10, top: 5, bottom: 5),
        leading: CircleAvatar(
          backgroundColor: actionColor.withOpacity(0.15),
          radius: 25,
          child: Text(student.firstName[0].toUpperCase(),
              style: TextStyle(color: actionColor, fontWeight: FontWeight.bold, fontSize: 20)),
        ),
        title: Text(
          student.fullName, 
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          "Parent Phone: ${student.primaryParentNumber}",
          style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(Icons.edit, color: Colors.amber.shade600),
              onPressed: () => _navigateToEditPage(student),
              tooltip: 'Edit Student',
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => _confirmDelete(student.id, student.fullName),
              tooltip: 'Delete Student',
            ),
          ],
        ),
        onTap: () {
          _showStudentDetails(context, student, actionColor);
        },
      ),
    );
  }

  void _showStudentDetails(BuildContext context, Student student, Color actionColor) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                spreadRadius: 5,
              ),
            ],
          ),
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Center(
                child: Text(
                  student.fullName,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    color: Colors.indigo.shade800,
                  ),
                ),
              ),
              Center(
                child: Text(
                  "Student ID: ${student.id}",
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                ),
              ),
              const Divider(thickness: 3, height: 30, color: Colors.black12),
              
              Card(
                color: actionColor.withOpacity(0.1),
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    children: [
                      _buildDetailRow(Icons.class_, "Class Enrolled", student.selectedClass, color: actionColor),
                      _buildDetailRow(Icons.calendar_today, "Registration Date",
                          "${student.registrationDate.day}/${student.registrationDate.month}/${student.registrationDate.year}", color: Colors.green),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 15),

              _buildDetailRow(Icons.call, "Primary Phone", student.primaryParentNumber, color: Colors.orange),
              if (student.secondaryParentNumber != null && student.secondaryParentNumber!.isNotEmpty)
                _buildDetailRow(Icons.call_end, "Secondary Phone", student.secondaryParentNumber!, color: Colors.orange.shade300),
              _buildDetailRow(Icons.location_city, "District", student.district),
              _buildDetailRow(Icons.location_on, "Neighborhood", student.neighborhood),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value, {Color color = Colors.black87}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 10),
          Expanded(
            flex: 2,
            child: Text(
              "$label:",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}