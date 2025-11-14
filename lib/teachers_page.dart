import 'package:flutter/material.dart';
import 'package:schools_app/main.dart';

// The main Flutter application entry point.
void main() {
  runApp(const TeacherRegistrationApp());
}

// ===============================================
// GLOBAL DATA 
// ===============================================

// Tusaale ahaan xogta maamulka iyo macallimiinta (Example management and teacher data)
final List<Map<String, String>> managementStaff = [
  {'title': 'Maamulaha', 'name': 'Ahmed Ali', 'icon': 'supervisor_account'},
  {'title': 'Maamule Kuxigeenka', 'name': 'Fadumo Hassan', 'icon': 'account_circle'},
  {'title': 'Cashierka', 'name': 'Mohamed Jama', 'icon': 'attach_money'},
];

// Xogta macallimiinta oo dhameystiran si loo isticmaalo shaashadda Detail-ka
final List<Map<String, String>> fullTeachersData = [
  {
    'name': 'Naima Abdi Hassan', 
    'phone': '0634123456', 
    'district': 'Axmed Dhagax', 
    'neighborhood': 'New Hargeisa', 
    'education': 'Master', 
    'experience': '4 Years',
    'class': 'Grade 5',
  },
  {
    'name': 'Khalid Ibrahim Said', 
    'phone': '0656789012', 
    'district': 'Maxamed Mooge', 
    'neighborhood': 'Barwaaqo', 
    'education': 'Degree', 
    'experience': '3 Years',
    'class': 'Grade 9',
  },
  {
    'name': 'Aisha Yasin Aden', 
    'phone': '0631987654', 
    'district': '26 June', 
    'neighborhood': 'Geed Deeble', 
    'education': 'Degree', 
    'experience': '2 Years',
    'class': 'Grade 1',
  },
  {
    'name': 'Osman Adan Omar', 
    'phone': '0653456789', 
    'district': 'Ibraahim Koodbuur', 
    'neighborhood': 'Sha`ab', 
    'education': 'Secondary Level', 
    'experience': '1 Year',
    'class': 'Grade 7',
  },
  {
    'name': 'Hodan Nur Jama', 
    'phone': '0639012345', 
    'district': 'Cabdilaahi Xerseed', 
    'neighborhood': 'Daami', 
    'education': 'Master', 
    'experience': '4 Years',
    'class': 'Grade 11',
  },
  {
    'name': 'Jibril Said Ali', 
    'phone': '0651234567', 
    'district': 'Macallin Haaruun', 
    'neighborhood': 'Maslaxa', 
    'education': 'Degree', 
    'experience': '3 Years',
    'class': 'Grade 6',
  },
];

class TeacherRegistrationApp extends StatelessWidget {
  const TeacherRegistrationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Teacher Registration',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Inter', 
        useMaterial3: true,
      ),
      // HAGAAJINTA: Shaashadda App-ka waxay ka bilaabanaysaa HomeScreen.
      home: const HomeScreen(), 
    );
  }
}

// ===============================================
// 1. HOME SCREEN (Now the Root Screen)
// ===============================================

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Teachers Department",style: TextStyle(fontWeight: FontWeight.bold),)),
       leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const SomalilandPrimaryApp()),
                (route) => false,
            );
          },
       ),
      ),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // HAGAAJINTA: Badhanka dib u celinta waa laga saaray maadaama ay tahay shaashadda ugu horreysa.
              
              Icon(Icons.school, size: 80, color: Colors.blue.shade700),
              const SizedBox(height: 20),
              Center(
                child: const Text(
                  'School Admin Dashboard',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Please select an action below:',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 40),
              
              // Button to go to Registration Form
              ElevatedButton.icon(
                icon: const Icon(Icons.person_add),
                label: const Text('New Teacher Registration (Diiwaangelin)'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const TeacherRegistrationForm()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade700,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 5,
                ),
              ),
              const SizedBox(height: 20),
              
              // Button to go to Teacher Directory
              ElevatedButton.icon(
                icon: const Icon(Icons.list_alt),
                label: const Text('View Teacher Directory (Liiska Macallimiinta)'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const TeacherDirectoryScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===============================================
// 2. TEACHER REGISTRATION FORM SCREEN
// ===============================================

class TeacherRegistrationForm extends StatefulWidget {
  const TeacherRegistrationForm({super.key});

  @override
  State<TeacherRegistrationForm> createState() => _TeacherRegistrationFormState();
}

class _TeacherRegistrationFormState extends State<TeacherRegistrationForm> {
  final _formKey = GlobalKey<FormState>();

  String fullName = '';
  String phoneNumber = '';
  String? district;
  String neighborhood = ''; 
  String? educationLevel;
  String? experienceYears;

  final List<String> educationOptions = ['Master', 'Degree', 'Secondary Level'];
  final List<String> experienceOptions = ['1 Year', '2 Years', '3 Years', '4 Years'];
  final List<String> districtOptions = [
    '26 June', 'Gacan Libaax', 'Maxamed Mooge', 'Axmed Dhagax', 'Ibraahim Koodbuur', 
    'Macallin Haaruun', 'Cabdilaahi Xerseed', 'New Hargeisa'
  ];

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      
      debugPrint('--- Form Submitted ---');
      debugPrint('Full Name: $fullName');
      // ... (logging other fields)
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Success! Teacher Registered: $fullName'),
          backgroundColor: Colors.green.shade700,
        ),
      );

      _formKey.currentState!.reset();
      setState(() {
        district = null;
        educationLevel = null;
        experienceYears = null;
      });
    }
  }

  Widget _buildTextField({
    required String label,
    required String hint,
    required FormFieldSetter<String> onSaved,
    required FormFieldValidator<String> validator,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none, 
        ),
        filled: true,
        fillColor: Colors.blue.shade50, 
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        floatingLabelBehavior: FloatingLabelBehavior.never, 
        labelStyle: TextStyle(color: Colors.grey.shade600),
      ),
      validator: validator,
      onSaved: onSaved,
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    required FormFieldValidator<String> validator,
    required FormFieldSetter<String> onSaved,
  }) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none, 
        ),
        filled: true,
        fillColor: Colors.blue.shade50,
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        floatingLabelBehavior: FloatingLabelBehavior.never, 
        labelStyle: TextStyle(color: Colors.grey.shade600),
      ),
      value: value,
      hint: Text(hint),
      isExpanded: true,
      borderRadius: BorderRadius.circular(12),
      items: items.map((String val) {
        return DropdownMenuItem<String>(
          value: val,
          child: Text(val),
        );
      }).toList(),
      onChanged: onChanged,
      validator: validator,
      onSaved: onSaved,
    );
  }

  // Welcome/Success Card Section
  Widget _buildWelcomeCard() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            gradient: LinearGradient(
              colors: [Colors.blue.shade700, Colors.lightBlue.shade300],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          padding: const EdgeInsets.all(16),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.school, color: Colors.white, size: 30), 
                  SizedBox(width: 15),
                  Flexible( 
                    child: Text(
                      "Welcome Future Educator!",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              Divider(color: Colors.white70, height: 20), 
              Text(
                "Your application is the first step toward joining our dynamic team. We accept applications with open arms and value your dedication to teaching.",
                style: TextStyle(fontSize: 14, color: Colors.white), 
              ),
              SizedBox(height: 8),
              Text(
                "✓ Streamlined registration process.",
                style: TextStyle(fontSize: 12, color: Colors.white70), 
              ),
              Text(
                "✓ Commitment to teacher growth.",
                style: TextStyle(fontSize: 12, color: Colors.white70), 
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Teacher Advice/Inspiration Card (in Somali)
  Widget _buildAdviceCard() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30.0),
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            gradient: LinearGradient(
              colors: [Colors.red.shade700, Colors.orange.shade500],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.lightbulb_outline, color: Colors.white, size: 30),
                  SizedBox(width: 15),
                  Flexible( 
                    child: Text(
                      "Talooyin Muhiim Ah",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(color: Colors.white70, height: 20),
              Text(
                "Macallin, waxaad qaadday masuuliyadda ardayda. Waxaan rajaynaynaa inaad si xilkasnimo leh u gudnaan doonto. U bar caruurta sidii aad jeclaan lahayd in adiga yaraantaadi wax lagugu baro.",
                style: TextStyle(fontSize: 14, color: Colors.white, height: 1.5),
              ),
              const SizedBox(height: 8),
              Text(
                "Masuuliyad weyn iyo sharaf weyn!",
                style: TextStyle(fontSize: 12, color: Colors.white70, fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    // --- FIELD DEFINITIONS ---

    Widget nameField = _buildTextField(
      label: 'Full Name (Triple Name)',
      hint: 'Full Name (Triple Name)',
      onSaved: (value) => fullName = value!,
      validator: (value) {
        if (value == null || value.isEmpty || value.trim().split(' ').length < 3) {
          return 'Please enter the full name (at least three words).';
        }
        return null;
      },
    );

    Widget phoneField = _buildTextField(
      label: 'Phone Number',
      hint: 'Phone Number',
      onSaved: (value) => phoneNumber = value!,
      validator: (value) {
        if (value == null || value.isEmpty || value.length < 8) {
          return 'Phone number is required and must be valid.';
        }
        return null;
      },
      keyboardType: TextInputType.phone,
    );
    
    // District Dropdown (Degmo)
    Widget districtDropdown = _buildDropdownField(
      label: 'District (Degmo)',
      hint: 'Select the District in Hargeisa',
      value: district,
      items: districtOptions,
      onChanged: (String? newValue) { setState(() { district = newValue; }); },
      validator: (value) {
        if (value == null || value.isEmpty) { return 'Please select a district.'; }
        return null;
      },
      onSaved: (value) => district = value,
    );
    
    // Neighborhood Field
    Widget neighborhoodField = _buildTextField(
      label: 'Neighborhood',
      hint: 'Neighborhood',
      onSaved: (value) => neighborhood = value!,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Neighborhood is required.';
        }
        return null;
      },
    );
    
    // Education Level Dropdown
    Widget educationDropdown = _buildDropdownField(
      label: 'Education Level (Qualification)',
      hint: 'Degree',
      value: educationLevel,
      items: educationOptions,
      onChanged: (String? newValue) { setState(() { educationLevel = newValue; }); },
      validator: (value) {
        if (value == null || value.isEmpty) { return 'Please select the education level.'; }
        return null;
      },
      onSaved: (value) => educationLevel = value,
    );

    // Experience Dropdown
    Widget experienceDropdown = _buildDropdownField(
      label: 'Experience (Years)',
      hint: 'Select years of experience',
      value: experienceYears,
      items: experienceOptions,
      onChanged: (String? newValue) { setState(() { experienceYears = newValue; }); },
      validator: (value) {
        if (value == null || value.isEmpty) { return 'Please select years of experience.'; }
        return null;
      },
      onSaved: (value) => experienceYears = value,
    );

    // --- FORM LAYOUT ---
    
    // Row 1: Full Name & Phone Number
    Widget row1 = Row(
      children: [
        Expanded(child: nameField),
        const SizedBox(width: 15),
        Expanded(child: phoneField),
      ],
    );
    
    // Row 2: District & Neighborhood
    Widget row2 = Row(
      children: [
        Expanded(child: districtDropdown),
        const SizedBox(width: 15),
        Expanded(child: neighborhoodField),
      ],
    );

    // Row 3: Education & Experience
    Widget row3 = Row(
      children: [
        Expanded(child: educationDropdown),
        const SizedBox(width: 15),
        Expanded(child: experienceDropdown),
      ],
    );


    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          // Custom App Bar (Halkaan ayaa fallaar dib u celisa lagu daray)
          SliverAppBar(
            expandedHeight: 150.0,
            floating: false,
            pinned: true,
            // Badhanka Back wuxuu dib ugu celinayaa HomeScreen
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                // Dib ugu laabo shaashaddii hore (HomeScreen)
                Navigator.pop(context); 
              },
            ),
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: Text(
                "Teacher Registration",
                style: TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20.0,
                  shadows: [Shadow(blurRadius: 5.0, color: Colors.black.withOpacity(0.5))],
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue.shade900, Colors.blue.shade600],
                    begin: Alignment.topCenter, end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),
          ),
          
          // Form Content
          SliverList(
            delegate: SliverChildListDelegate(
              [
                // Main Container for the form
                Center(
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 700),
                    padding: const EdgeInsets.all(32.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Cards (Side by side on wide screens, stacked on small screens)
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final isSmallScreen = constraints.maxWidth < 600;
                            
                            if (!isSmallScreen) {
                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(child: _buildWelcomeCard()),
                                  const SizedBox(width: 20),
                                  Expanded(child: _buildAdviceCard()),
                                ],
                              );
                            } else {
                              return Column(
                                children: [
                                  _buildWelcomeCard(),
                                  _buildAdviceCard(),
                                ],
                              );
                            }
                          },
                        ),
                        
                        // Form Box
                        Container(
                          padding: const EdgeInsets.all(24.0),
                          margin: const EdgeInsets.only(top: 20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.blue.withOpacity(0.1), spreadRadius: 5,
                                blurRadius: 15, offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: <Widget>[
                                // Layout: Full Name & Phone Number (Row 1)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 15.0),
                                  child: row1,
                                ),

                                // Layout: District & Neighborhood (Row 2)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 15.0),
                                  child: row2,
                                ),
                                
                                // Layout: Education Level & Experience (Row 3)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 25.0), // Extra spacing before button
                                  child: row3,
                                ),

                                // Registration Button
                                ElevatedButton(
                                  onPressed: _submitForm,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green.shade600, foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(vertical: 18),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                    elevation: 5,
                                  ),
                                  child: const Text(
                                    'Register Now',
                                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                  ),
                                ),
                                
                                const SizedBox(height: 15),

                                // // Teachers List Button
                                // Center(
                                //   child: TextButton.icon(
                                //     icon: const Icon(Icons.people_alt, color: Colors.blue),
                                //     label: const Text(
                                //       'Teachers List (Liiska Macallimiinta)',
                                //       style: TextStyle(color: Colors.blue, fontWeight: FontWeight.w600),
                                //     ),
                                //     onPressed: () {
                                //       Navigator.push(
                                //         context,
                                //         MaterialPageRoute(builder: (context) => const TeacherDirectoryScreen()),
                                //       );
                                //     },
                                //     style: TextButton.styleFrom(
                                //       padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                                //     ),
                                //   ),
                                // ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 50), 
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ===============================================
// 3. TEACHER DIRECTORY SCREEN
// ===============================================

class TeacherDirectoryScreen extends StatelessWidget {
  const TeacherDirectoryScreen({super.key});

  // Helper function to get the correct icon based on the string name
  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'supervisor_account': return Icons.supervisor_account;
      case 'account_circle': return Icons.account_circle;
      case 'attach_money': return Icons.attach_money;
      default: return Icons.person;
    }
  }

  // Widget to build the individual management board cards with enhanced styling
  Widget _buildManagementCard(Map<String, String> staff, BuildContext context) {
    Color primaryColor;
    Color secondaryColor;
    IconData icon = _getIconData(staff['icon']!);
    
    if (staff['title'] == 'Maamulaha') {
      primaryColor = Colors.indigo.shade800;
      secondaryColor = Colors.indigo.shade400;
    } else if (staff['title'] == 'Maamule Kuxigeenka') {
      primaryColor = Colors.teal.shade800;
      secondaryColor = Colors.teal.shade400;
    } else {
      primaryColor = Colors.amber.shade800;
      secondaryColor = Colors.amber.shade400;
    }

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
        gradient: LinearGradient(
          colors: [primaryColor, secondaryColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Card(
        color: Colors.transparent, 
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 40,
                color: Colors.white, 
              ),
              const SizedBox(height: 10),
              Text(
                staff['title']!, 
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                staff['name']!,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Colors.white70, fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Teachers & Management Directory",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.blue.shade800,
        iconTheme: const IconThemeData(color: Colors.white),
        // Badhanka Back ee Directory-ga wuxuu u celinayaa Home Screen-ka
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context); 
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Management Board Title
                Padding(
                  padding: const EdgeInsets.only(bottom: 15.0),
                  child: Center(
                    child: Text(
                      "School Board Deparment",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                        color: Colors.blue.shade900,
                      ),
                    ),
                  ),
                ),

                // 2. Management Board Cards 
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isSmallScreen = constraints.maxWidth < 600;
                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(), 
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: isSmallScreen ? 1 : 3, 
                        crossAxisSpacing: 15,
                        mainAxisSpacing: 15,
                        childAspectRatio: isSmallScreen ? 1.8 : 1.2, 
                      ),
                      itemCount: managementStaff.length,
                      itemBuilder: (context, index) {
                        return _buildManagementCard(managementStaff[index], context);
                      },
                    );
                  },
                ),
                
                const SizedBox(height: 30),

                // 3. Teachers List Title
                Padding(
                  padding: const EdgeInsets.only(bottom: 15.0),
                  child: Center(
                    child: Text(
                      "Active Teachers",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                        color: Colors.blue.shade900,
                      ),
                    ),
                  ),
                ),

                // 4. Teachers List (Listka hoose) - Added onTap for navigation
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 3,
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: fullTeachersData.length,
                    itemBuilder: (context, index) {
                      final teacher = fullTeachersData[index];
                      return Column(
                        children: [
                          ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.green.shade100,
                              child: Text(
                                teacher['name']![0], // First letter of name
                                style: TextStyle(color: Colors.green.shade800, fontWeight: FontWeight.bold),
                              ),
                            ),
                            title: Text(
                              teacher['name']!,
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                            subtitle: Text("Teacher, ${teacher['class']}"),
                            trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.blue),
                            // IMPORTANT: Added onTap to navigate to the detail screen
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => TeacherDetailScreen(teacherData: teacher),
                                ),
                              );
                            },
                          ),
                          // Add a divider except after the last item
                          if (index < fullTeachersData.length - 1) 
                            const Divider(height: 0, indent: 20, endIndent: 20), 
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ===============================================
// 4. TEACHER DETAIL SCREEN 
// ===============================================

class TeacherDetailScreen extends StatelessWidget {
  final Map<String, String> teacherData;

  const TeacherDetailScreen({super.key, required this.teacherData});
  
  // Helper widget for a styled detail row
  Widget _buildDetailRow(String label, String value, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                Divider(color: Colors.grey.shade200, height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Determine gradient for the profile background
    final Color avatarColor = Colors.blue.shade800;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Teacher Profile",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.blue.shade800,
        iconTheme: const IconThemeData(color: Colors.white),
        // Badhanka Back ee Detail Screen-ka wuxuu u celinayaa Directory-ga.
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context); 
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 700),
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Profile Header Card (Magaca Sadexan)
                Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      colors: [avatarColor, Colors.blue.shade400],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: avatarColor.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.white,
                        child: Text(
                          teacherData['name']![0],
                          style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900, color: avatarColor),
                        ),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        teacherData['name']!, // Full Name (Magaca Sadexan)
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Active Teacher | ${teacherData['class']}',
                        style: TextStyle(fontSize: 16, color: Colors.white70, fontStyle: FontStyle.italic),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 30),

                // Details Card (Xogta Dhamaystiran)
                Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.15),
                        spreadRadius: 2,
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Registration Details (Xogta Diiwaangelinta)",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: Colors.black87,
                        ),
                      ),
                      const Divider(height: 30, thickness: 1.5, color: Colors.blueAccent),
                      
                      // Telephone (Taleefanka)
                      _buildDetailRow(
                        'Phone Number (Taleefanka)',
                        teacherData['phone']!,
                        Icons.phone,
                        Colors.green.shade700,
                      ),

                      // Education Level (Heerka Waxbarasho)
                      _buildDetailRow(
                        'Education Level (Heerka Waxbarasho)',
                        teacherData['education']!,
                        Icons.school,
                        Colors.orange.shade700,
                      ),
                      
                      // Experience (Khibrada)
                      _buildDetailRow(
                        'Experience (Khibrada)',
                        teacherData['experience']!,
                        Icons.work,
                        Colors.purple.shade700,
                      ),

                      // District (Degmada)
                      _buildDetailRow(
                        'District (Degmada)',
                        teacherData['district']!,
                        Icons.location_city,
                        Colors.red.shade700,
                      ),

                      // Neighborhood (Xaafada)
                      _buildDetailRow(
                        'Neighborhood (Xaafada)',
                        teacherData['neighborhood']!,
                        Icons.home,
                        Colors.teal.shade700,
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
