import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:schools_app/ExaminationPage.dart';
import 'package:schools_app/ReportsPage.dart';
import 'package:schools_app/StudentRegister.dart';
import 'package:schools_app/attendance_page.dart';
import 'package:schools_app/buses_page.dart';
import 'package:schools_app/communications_page.dart';
import 'package:schools_app/funds_page.dart';
import 'package:schools_app/teachers_page.dart'; // Waa in la isticmaalaa si loo maareeyo taariikhda iyo waqtiga

// ====================================================================
// A. THEME AND COLORS (Midabada aasaasiga ah ee App-ka)
// ====================================================================

// Midabada App-kaaga
const Color primaryGreen = Color(0xFF135c34); // Standard Green (App Bar, Primary Buttons)
const Color darkGreen = Color(0xFF135c34); // Midabka mugdiga ah ee Sign In button iyo icons-ka
const Color studentsColor = Color(0xFF1E88E5); 
const Color eventsColor = Color(0xFFFB8C00); 
const Color staffColor = Color(0xFFD81B60); 
const Color fundsColor = Color(0xFF135c34); 
const Color backgroundLight = Color(0xFFF5F5F5); 

void main() {
  runApp(const SomalilandPrimaryApp());
}

class SomalilandPrimaryApp extends StatefulWidget {
  const SomalilandPrimaryApp({super.key});

  @override
  State<SomalilandPrimaryApp> createState() => _SomalilandPrimaryAppState();
}

class _SomalilandPrimaryAppState extends State<SomalilandPrimaryApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    }
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Somaliland Primary Schools',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      
      // LIGHT THEME CONFIGURATION 
      theme: ThemeData(
        primarySwatch: Colors.green,
        brightness: Brightness.light,
        scaffoldBackgroundColor: backgroundLight,
        // Nadiifinta AppBar Theme: Isticmaal midabyo si deggan loogu talagalay (consistent)
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          iconTheme: IconThemeData(color: darkGreen),
          titleTextStyle: TextStyle(
            color: darkGreen,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          elevation: 1, 
        ),
      ),
      
      // DARK THEME CONFIGURATION
      darkTheme: ThemeData(
        primarySwatch: Colors.green,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.grey[900],
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.grey[850],
          iconTheme: const IconThemeData(color: primaryGreen),
          titleTextStyle: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          elevation: 1,
        ),
        cardColor: Colors.grey[800],
        textTheme: Typography.whiteMountainView.copyWith(
          bodyMedium: const TextStyle(color: Colors.white),
          bodyLarge: const TextStyle(color: Colors.white),
        ),
      ),

      home: HomeScreen(toggleTheme: _toggleTheme, currentTheme: _themeMode),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final VoidCallback toggleTheme;
  final ThemeMode currentTheme;

  const HomeScreen({super.key, required this.toggleTheme, required this.currentTheme});

  @override
  Widget build(BuildContext context) {
    return HomePage(toggleTheme: toggleTheme, currentTheme: currentTheme);
  }
}

// -----------------------------------------------------
// CUSTOM TRANSITION FUNCTION
// -----------------------------------------------------

// Si bogagga ay si qurux badan isku dhaafeen
PageRouteBuilder _createRoute(Widget page) {
  return PageRouteBuilder(
    transitionDuration: const Duration(milliseconds: 600), 
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: animation,
        child: child,
      );
    },
  );
}

// ====================================================================
// B. HOME PAGE (CONTENT & ANIMATIONS) - Lama Beddelin
// ====================================================================

class HomePage extends StatefulWidget {
  final VoidCallback toggleTheme;
  final ThemeMode currentTheme;

  const HomePage({super.key, required this.toggleTheme, required this.currentTheme});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // WAXAA LASOO SAARAY: detailColor - Maadaama aan la isticmaalayn.
  Widget _buildDataCard(
    String statistic,
    String description,
    IconData icon,
    Color bgColor,
  ) {
    return ScaleTransition(
      scale: _animation,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 6,
        color: bgColor,
        child: InkWell(
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(icon, size: 35, color: Colors.white),
                    Text(
                      statistic,
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  description,
                  style: const TextStyle(fontSize: 14, color: Colors.white70),
                ),
                const SizedBox(height: 10),
                // Badhanka View Details
                Center( 
                  child: TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.white, 
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      minimumSize: Size.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      "View Details",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.none, 
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomSection(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return FadeTransition(
      opacity: _animation,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Center(
              child: Text(
                "School Management ",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: isDarkMode ? Colors.white : Colors.black87,
                ),
              ),
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 20.0, left: 8.0, right: 8.0),
            child: Text(
              "Easily create new school events, organize registration, and view key academic reports.",
              style: TextStyle(
                fontSize: 16,
                color: isDarkMode ? Colors.grey[400] : Colors.grey,
              ),
            ),
          ),

          // Laba Buttons oo Waaweyn
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ElevatedButton.icon(
                    onPressed: () { 
                       // Halkan ayuu ku xiran yahay bogga cusub ee Event-ka
                       Navigator.of(context).push(_createRoute(const CreateEventPage()));
                    },
                    icon: const Icon(Icons.add_circle, color: Colors.white),
                    label: const Text("Create New Event", style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: studentsColor,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: ElevatedButton.icon(
                    onPressed: () { 
                      Navigator.of(context).push(_createRoute(const LiveReportPage()));
                    },
                    icon: const Icon(Icons.bar_chart, color: Colors.white),
                    label: const Text("View Live Report", style: TextStyle(color: Colors.white), textAlign: TextAlign.center), 
                    style: ElevatedButton.styleFrom(
                      backgroundColor: eventsColor,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 40),
          const SingleChildScrollView(
            child: Center(
              child: Text(
                "© 2025 Somaliland  Schools. All Rights Reserved.",
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = widget.currentTheme == ThemeMode.dark;
    
    final IconData themeIcon = isDarkMode ? Icons.dark_mode : Icons.wb_sunny;
    final Color iconColor = isDarkMode ? Colors.white : darkGreen; 
    
    return Scaffold(
      appBar: AppBar(
        title: const Text("S/land  Schools "),
        actions: [
          // Theme Mode Toggle Button
          IconButton(
            icon: Icon(themeIcon),
            color: iconColor,
            onPressed: widget.toggleTheme,
          ),
          
          // LOGIN BUTTON
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
            child: TextButton(
              onPressed: () {
                Navigator.push(
                    context, _createRoute(const LoginPage())); // U gudub LoginPage
              },
              style: TextButton.styleFrom(
                backgroundColor: primaryGreen, 
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                minimumSize: Size.zero,
              ),
              child: const Text(
                "Login",
                style: TextStyle(
                  color: Colors.white, 
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          )
        ],
      ),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 8.0),
                child: Center(
                  child: Text(
                    "School Dashboard ",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: darkGreen,
                    ),
                  ),
                ),
              ),

              // 4 Cards ee Xogta Aasaasiga ah
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.9,
                children: [
                  // WAXAA LASOO SAARAY: Colors.lightBlueAccent, iwm.
                  _buildDataCard("1,450", "Total Students Enrolled", Icons.people, studentsColor),
                  _buildDataCard("12", "Upcoming School Events", Icons.event, eventsColor),
                  _buildDataCard("85", "Total Teachers & Staff", Icons.person_pin_circle, staffColor),
                  _buildDataCard("\$ 52K", "Current School Finance", Icons.account_balance_wallet, fundsColor),
                ],
              ),
              
              const SizedBox(height: 20),

              // Card Weyn oo hooseeya (Educational Excellence Initiative)
              FadeTransition(
                opacity: _animation,
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(color: isDarkMode ? Colors.grey.shade600 : const Color.fromARGB(255, 2, 70, 5), width: 1),
                  ),
                  elevation: 0,
                  color: isDarkMode ? Colors.grey[900] : Colors.green[50],
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.menu_book, size: 30, color: primaryGreen),
                            SizedBox(width: 10),
                            Center(
                              child: Center(
                                child: Text(
                                  "Educational Excellence ",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: primaryGreen,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),
                        
                        Text(
                          "Waa ku soo dhawaataan Somaliland Primary Schools App. Hadafkeenu waa inaan kor u qaadno tayada waxbarashada caruurteena. Mustaqbalku wuxuu ku jiraa maareynta saxda ah ee xogta ardayda.",
                          style: TextStyle(fontSize: 16, height: 1.4, color: isDarkMode ? Colors.white70 : Colors.black87),
                        ),
                        const SizedBox(height: 15),

                        // Ku xirida ManagementGuidePage (Sidi hore)
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () { 
                              Navigator.push(context, _createRoute(const ManagementGuidePage()));
                            },
                            icon: const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.white),
                            label: const Text(
                              "Sidee loo isticmaaclaa Appka  ",
                              style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w600),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: darkGreen,
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              _buildBottomSection(context),
            ],
          ),
        ),
      ),
    );
  }
}

// -----------------------------------------------------
// CUSTOM TRANSITION FUNCTION
// -----------------------------------------------------

// Si bogagga ay si qurux badan isku dhaafeen
// Waxaa looga qaaday qeybta D, waxaana lagu celiyay qeybta sare (A) si ay u fududaato in la helo

// ====================================================================
// C. NEW PAGE: CREATE EVENT PAGE - Halkan ayay wax ka beddelmeen
// ====================================================================

// Waxaa lagu daray initialTitle iyo initialDescription si loo buuxiyo foomka
class CustomEventFormPage extends StatefulWidget {
  final String eventType;
  final Color eventColor;
  final String initialTitle; // Qoraalka bilowga ah ee cinwaanka
  final String initialDescription; // Qoraalka bilowga ah ee faahfaahinta
  
  const CustomEventFormPage({
    super.key, 
    required this.eventType, 
    required this.eventColor,
    this.initialTitle = '', // Default-ka waa maran
    this.initialDescription = '', // Default-ka waa maran
  });

  @override
  State<CustomEventFormPage> createState() => _CustomEventFormPageState();
}

class _CustomEventFormPageState extends State<CustomEventFormPage> {
  late TextEditingController eventNameController;
  late TextEditingController locationController;
  late TextEditingController descriptionController;
  // Waxaa laga saaray dateTimeController maadaama Date iyo Time la kala saaray

  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  // Qoraallada lagu soo bandhigayo Text Field-yada
  String dateText = '';
  String timeText = '';


  @override
  void initState() {
    super.initState();
    // Buuxi controllers-ka oo isticmaal qoraallada bilowga ah ee la soo dhiibay
    eventNameController = TextEditingController(text: widget.initialTitle);
    locationController = TextEditingController();
    descriptionController = TextEditingController(text: widget.initialDescription);
  }

  @override
  void dispose() {
    eventNameController.dispose();
    locationController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  // Shaqada lagu dooranayo Taariikhda
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: widget.eventColor, // Midabka event-ka ayaa ah primary
              onPrimary: Colors.white,
              // WARNING-KA HORE WAXAA KA DHIGAYNAA IN UU ISTICMAALO Theme.of(context).brightness
              onSurface: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: widget.eventColor, // Midabka text-ka ee badhamada
              ),
            ),
          ),
          child: child!,
        );
      },
    );
    // Hubi haddii widget-ka uu weli firfircoon yahay
    if (!mounted) return;

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
        // Formaat-ka dd/MM/yyyy
        dateText = DateFormat('dd/MM/yyyy').format(pickedDate);
      });
    }
  }

  // Shaqada lagu dooranayo Waqtiga
  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: widget.eventColor, // Midabka event-ka ayaa ah primary
              onPrimary: Colors.white,
              // WARNING-KA HORE WAXAA KA DHIGAYNAA IN UU ISTICMAALO Theme.of(context).brightness
              onSurface: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: widget.eventColor, // Midabka text-ka ee badhamada
              ),
            ),
          ),
          child: child!,
        );
      },
    );
    // Hubi haddii widget-ka uu weli firfircoon yahay
    if (!mounted) return;
    
    if (pickedTime != null) {
      setState(() {
        selectedTime = pickedTime;
        // Waqtiga loo beddelayo formatka
        timeText = selectedTime!.format(context); 
      });
    }
  }

  // Custom TextField Decoration
  InputDecoration _customInputDecoration({
    required String labelText,
    required IconData prefixIcon,
    required VoidCallback onTap,
    String? initialText,
    // Warning-kan wuxuu tilmaamay in readOnly iyo isDateTime aysan u baahnayn in loo dhaafo halkaan
    // Maadaama aanan u baahnayn inaan gudaha Decoration-ka ka isticmaalo. Waxaa lagu daayay haddii loo baahdo
  }) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return InputDecoration(
      labelText: labelText,
      hintText: initialText, // initialText waxaa loo isticmaalay Hint Text
      hintStyle: TextStyle(color: isDarkMode ? Colors.grey[500] : Colors.grey[700]),
      contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 15.0),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      filled: true,
      fillColor: isDarkMode ? Colors.grey[850] : Colors.white,
      prefixIcon: Icon(prefixIcon, color: widget.eventColor),
      // suffixIcon hadda waxaa loo qaaday Widget gooni ah (DatePicker) oo ka fiican
      // Waxaa laga saaray halkan si loo nadiifiyo code-ka
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: isDarkMode ? Colors.grey[700]! : Colors.grey.shade300, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: widget.eventColor, width: 2),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    // Si loo helo midabka ka soo horjeeda (Dark/Light Mode)
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color textColor = isDarkMode ? Colors.white : Colors.black87;
    final Color hintColor = isDarkMode ? Colors.grey[400]! : Colors.grey[600]!;
    
    // Si loo hubiyo in haddii shaashadu ay yar tahay (mobile) ay Date/Time noqdaan vertical
    final double screenWidth = MediaQuery.of(context).size.width;
    // Tusaale, haddii shaashadu ka yar tahay 600px, ku qasab in ay noqoto vertical (Column)
    const double mobileBreakpoint = 600.0;
    final bool isMobile = screenWidth < mobileBreakpoint; 

    return Scaffold(
      appBar: AppBar(
        title: Text("Create: ${widget.eventType}"), // Cinwaanka wuxuu noqonayaa nooca Event-ka
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          // MARGIN-KA dibadda waa la yareeyay marka uu yahay mobile
          padding: EdgeInsets.all(isMobile ? 15.0 : 30.0), 
          child: Container(
            constraints: const BoxConstraints(maxWidth: 600), // Xajmiga ugu badan
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(Icons.edit_calendar, size: 70, color: widget.eventColor), // Isticmaal midabka la soo dhiibay
                const SizedBox(height: 20),
                Text(
                  "Event Creation Form: ${widget.eventType}",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: textColor),
                ),
                const SizedBox(height: 10),
                Text(
                  "Fadlan geli dhammaan faahfaahinta Event-kaaga. Waxaad abuuraysaa Event-ka nooca **'${widget.eventType}'**.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: hintColor),
                ),
                const SizedBox(height: 40),
                
                // Card ku wareegsan foomka oo ekaanaya sida sawirka
                Container(
                  padding: const EdgeInsets.all(25.0),
                  decoration: BoxDecoration(
                    color: isDarkMode ? Colors.grey[900] : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: isDarkMode ? Colors.black38 : Colors.grey.shade300,
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Field 1: Event Name
                      Text("Event Title", style: TextStyle(fontWeight: FontWeight.bold, color: textColor.withOpacity(0.8))),
                      const SizedBox(height: 8),
                      TextField(
                        controller: eventNameController,
                        decoration: _customInputDecoration(
                          labelText: "Event Title / Subject",
                          prefixIcon: Icons.title,
                          onTap: () {}, // Ma jiro onTap
                        ),
                      ),
                      const SizedBox(height: 20),
                      
                      // Field 2 & 3: Date and Time (Kala Soocida)
                      Text("Date & Time Details", style: TextStyle(fontWeight: FontWeight.bold, color: textColor.withOpacity(0.8))),
                      const SizedBox(height: 8),

                      // Halkan waxaan ku isticmaalaynaa LayoutBuilder si aan u kala beddelno Row/Column
                      LayoutBuilder(
                        builder: (context, constraints) {
                          // Haddii width-ka uu yar yahay 450, ama haddii aan u baahano (tusaale, haddii isMobile ay run tahay),
                          // waxaan isticmaalaynaa Column (Vertical), haddii kale Row (Horizontal)
                          const double layoutBreakpoint = 450.0;
                          final bool shouldBeVertical = constraints.maxWidth < layoutBreakpoint || isMobile;

                          if (shouldBeVertical) {
                            return Column(
                              children: [
                                _buildDateTimePicker(context, isDate: true),
                                const SizedBox(height: 15), // Kala fogaansho
                                _buildDateTimePicker(context, isDate: false),
                              ],
                            );
                          } else {
                            return Row(
                              children: [
                                Expanded(child: _buildDateTimePicker(context, isDate: true)),
                                const SizedBox(width: 15),
                                Expanded(child: _buildDateTimePicker(context, isDate: false)),
                              ],
                            );
                          }
                        },
                      ),
                      
                      const SizedBox(height: 20),

                      // Field 4: Location
                      Text("Location", style: TextStyle(fontWeight: FontWeight.bold, color: textColor.withOpacity(0.8))),
                      const SizedBox(height: 8),
                      TextField(
                        controller: locationController,
                        decoration: _customInputDecoration(
                          labelText: "Location / Venue",
                          prefixIcon: Icons.location_on_outlined,
                          onTap: () {},
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Field 5: Description
                      Text("Description & Agenda", style: TextStyle(fontWeight: FontWeight.bold, color: textColor.withOpacity(0.8))),
                      const SizedBox(height: 8),
                      TextField(
                        controller: descriptionController,
                        maxLines: 5,
                        decoration: _customInputDecoration(
                          labelText: "Full Description and Agenda",
                          prefixIcon: Icons.description_outlined,
                          onTap: () {},
                        ).copyWith(alignLabelWithHint: true),
                      ),
                      
                      const SizedBox(height: 30),
                      
                      // Badhanka Save & Publish oo isticmaalaya midabka Event-ka
                      ElevatedButton.icon(
                        onPressed: () {
                          // Halkan Event-ka ayaa lagu duubayaa
                          // Hubi in labada goobood la buuxiyay ka hor intaadan iska diiwaan gelin.
                          if (eventNameController.text.isEmpty || locationController.text.isEmpty || dateText.isEmpty || timeText.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Fadlan buuxi Cinwaanka, Goobta, Taariikhda, iyo Waqtiga Event-ka.'), backgroundColor: Colors.red),
                            );
                            return;
                          }
                          
                          Navigator.pop(context); 
                          // Hubi in konteestka wali la heli karo ka hor intaadan isticmaalin ScaffoldMessenger
                          if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('${widget.eventType} Event successfully created on $dateText at $timeText!'))
                              );
                          }
                        },
                        icon: const Icon(Icons.send, color: Colors.white),
                        label: const Text("Save & Publish Event", style: TextStyle(color: Colors.white, fontSize: 18)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: widget.eventColor, // MIDABKA CUSUB EE BADHANKA
                          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 30),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          elevation: 8,
                        ),
                      ),
                      const SizedBox(height: 10),
                       SizedBox(
                        width: double.infinity,
                        child: TextButton(
                          onPressed: () {
                            Navigator.pop(context); 
                          },
                          child: Text("Cancel and Go Back", style: TextStyle(color: hintColor.withOpacity(0.8), fontWeight: FontWeight.bold)),
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 30),

              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget la mid ah kuwii hore, laakiin hadda ku jira function gooni ah
  Widget _buildDateTimePicker(BuildContext context, {required bool isDate}) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color textColor = isDarkMode ? Colors.white : Colors.black87;
    final Color hintColor = isDarkMode ? Colors.grey[400]! : Colors.grey[600]!;

    return InkWell(
      onTap: isDate ? () => _selectDate(context) : () => _selectTime(context),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
        decoration: BoxDecoration(
          color: isDarkMode ? Colors.grey[850] : Colors.white,
          borderRadius: BorderRadius.circular(12),
          // Halkan waxaan ku isticmaalaynaa widget.eventColor haddii uu firfircoon yahay
          border: Border.all(
            color: (isDate ? dateText : timeText).isNotEmpty ? widget.eventColor.withOpacity(0.7) : isDarkMode ? Colors.grey[700]! : Colors.grey.shade300, 
            width: 1
          ),
        ),
        child: Row(
          children: [
            Icon(isDate ? Icons.date_range : Icons.access_time, color: widget.eventColor),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                isDate 
                    ? (dateText.isEmpty ? "Select Event Date" : dateText)
                    : (timeText.isEmpty ? "Select Event Time" : timeText),
                style: TextStyle(
                  color: (isDate ? dateText : timeText).isEmpty ? hintColor : textColor,
                  fontSize: 16
                ),
              ),
            ),
            Icon(Icons.arrow_drop_down, color: hintColor),
          ],
        ),
      ),
    );
  }
}

class EventFeature {
  final String title;
  final String description;
  final String initialTitleTemplate; // Qoraal hore oo la isticmaalayo marka la riixo
  final String initialDescriptionTemplate; // Qoraal hore oo la isticmaalayo marka la riixo
  final IconData icon;
  final Color color;

  const EventFeature({
    required this.title, 
    required this.description, 
    required this.icon, 
    required this.color,
    this.initialTitleTemplate = '', // Defaultka waa maran
    this.initialDescriptionTemplate = '', // Defaultka waa maran
  });
}

class CreateEventPage extends StatelessWidget {
  const CreateEventPage({super.key});

  final List<EventFeature> features = const [
    EventFeature(
      title: "Plan Meeting / Consultation",
      description: "Qabanqaabi kulan la yeelanayo waalidiinta, macallimiinta, ama maamulka dugsiga.",
      icon: Icons.people_outline,
      color: Colors.deepOrange,
      initialTitleTemplate: "Kulanka Maamulka Dugsiga (Tusaale)",
      initialDescriptionTemplate: "Ajendaha: Dib-u-eegista natiijooyinka ardayda, qorshaha fasaxa soo socda, iyo miisaaniyadda cusub. Fadlan hubi inaad la socodsiiso dhamaan dadka ku lugta leh. Kulanka waxa la qabanayaa dhamaadka isbuuca.",
    ),
    EventFeature(
      title: "School Trip / Excursion",
      description: "Samee safarro ama dhoof fasal. Maamul rukhsadaha ardayda iyo kharashka.",
      icon: Icons.directions_bus,
      color: Colors.blueAccent,
      initialTitleTemplate: "Safarka Fasalka 6aad ee Maktabadda Qaranka",
      initialDescriptionTemplate: "Ardayda fasalka 6aad waxay booqanayaan Maktabadda Qaranka si ay u kordhiyaan akhriskooda iyo cilmigooda. Kharashka arday kasta waa \$5. Fadlan soo buuxi foomka rukhsadda waalidka.",
    ),
    EventFeature(
      title: "Holiday / Break Schedule",
      description: "Ku dar jadwalka fasaxyada soo socda si dhammaan shaqaalaha iyo ardaydu u ogaadaan.",
      icon: Icons.wb_sunny_outlined,
      color: Colors.teal,
      initialTitleTemplate: "Fasaxa Weyn ee Xagaaga (3 Bilood)",
      initialDescriptionTemplate: "Dugsiga waxaa la xirayaa fasaxa weyn ee xagaaga laga bilaabo [Taariikhda Bilowga] ilaa [Taariikhda Dhammaadka]. Macallimiinta waa in ay dhameeyaan natiijooyinka imtixaanada ka hor [Taariikhda Natiijooyinka].",
    ),
    EventFeature(
      title: "Exam / Assessment Date",
      description: "Qorshee taariikhaha imtixaanada muhiimka ah. U dir xasuusin ardayda iyo macallimiinta.",
      icon: Icons.grading,
      color: Colors.purple,
      initialTitleTemplate: "Imtixaanka Semisterka 1aad ee Dhammaadka",
      initialDescriptionTemplate: "Imtixaanada Semisterka 1aad waxay bilaabanayaan 8:00 subaxnimo. Ardayda waa inay xasuusnaadaan inay soo qaataan aqoonsigooda. Fadlan hubi jadwalka imtixaanada ee lagu soo dhajiyay darbiga dugsiga.",
    ),
    // Event-ka New Student Orientation
    EventFeature(
      title: "New Student Orientation",
      description: "Abuur dhacdo soo dhawayn ah oo loogu talagalay ardayda cusub iyo waalidiintooda.",
      icon: Icons.group_add_outlined,
      color: primaryGreen,
      initialTitleTemplate: "Maalinta Soo Dhawaynta Ardayda Cusub (2025)",
      initialDescriptionTemplate: "Dhamaan ardayda cusub iyo waalidiintooda waxaa lagu soo dhawaynayaa hoolka weyn. Waxaa loo qaban doonaa bandhig ku saabsan nidaamka iyo qawaaniinta dugsiga. Xaflad fudud ayaa jiri doonta.",
    ),
    EventFeature(
      title: "General Announcement",
      description: "Soo saar ogeysiis guud oo ku saabsan isbeddelada siyaasadda dugsiga ama waxqabadka.",
      icon: Icons.announcement_outlined,
      color: Colors.brown,
      initialTitleTemplate: "Ogeysiis: Isbeddelka Siyaasadda Goobta Baabuurta",
      initialDescriptionTemplate: "Laga bilaabo [Taariikhda], isbeddel ayaa lagu sameeyay nidaamka goobta baabuurta. Fadlan eeg lifaaqa waraaqda si aad u hesho macluumaad faahfaahsan. Ujeedada isbeddelku waa fududaynta gaadiidka.",
    ),
  ];

  // FUNTION-KII WAX LAGA BEDDELAY: Waxaa la yareeyay Padding-ka si uu u yaraado dhererka Card-ka
  Widget _buildFeatureCard(EventFeature feature, bool isDarkMode, BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: isDarkMode ? Colors.grey[850] : Colors.white,
      margin: const EdgeInsets.only(bottom: 12), // KALA FOGAANSHAHA WAA LA YAREEYAY
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 15), // PADDING-KA WAA LA YAREEYAY
        leading: Container(
          padding: const EdgeInsets.all(8), // PADDING-KA WAA LA YAREEYAY
          decoration: BoxDecoration(
            color: feature.color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(feature.icon, size: 28, color: feature.color), // ICON SIZE WAA LA YAREEYAY
        ),
        title: Text(
          feature.title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16, // FONT SIZE WAA LA YAREEYAY
            color: isDarkMode ? Colors.white : Colors.black87,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 2.0), // PADDING WAA LA YAREEYAY
          child: Text(
            feature.description,
            maxLines: 2, // Waxaa laga dhigay in uusan aad u dheerayn
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13, // FONT SIZE WAA LA YAREEYAY
              color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
            ),
          ),
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 18, color: feature.color), // ICON WAA LA YAREEYAY
        onTap: () {
          // WAXAA HADDDA LASOO DHAMMEEYAY: U gudubka bogga Foomka Event-ka.
          // Waxaa la siinayaa magaca, midabka, iyo qoraallada bilowga ah ee la rabo in lagu buuxiyo form-ka.
          Navigator.push(
            context, 
            _createRoute(
              CustomEventFormPage(
                eventType: feature.title, 
                eventColor: feature.color,
                initialTitle: feature.initialTitleTemplate, 
                initialDescription: feature.initialDescriptionTemplate, 
              )
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Create New School Event"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: const Text(
                "Select School Events",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  color: eventsColor,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Fadlan dooro nooca dhacdada aad rabto inaad abuurto. Nooc kasta wuxuu kuu fududaynayaa abuurista Event-kaaga.",
              style: TextStyle(
                fontSize: 16,
                color: isDarkMode ? Colors.grey[400] : Colors.grey[700],
              ),
            ),
            const SizedBox(height: 30),

            // List of Event Features (Halkan ayay card-yadu ka yaraadeen dherer ahaan)
            ...features.map((feature) => _buildFeatureCard(feature, isDarkMode, context)).toList(),
            
            const SizedBox(height: 30),
            
            // BADHANKA Custom Event
            Container(
              decoration: BoxDecoration(
                color: isDarkMode ? Colors.grey[800] : backgroundLight,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: eventsColor.withOpacity(0.5)),
              ),
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: const Text(
                      "Create Custom Event ",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: eventsColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Haddii noocyada Events-ku aysan ku jirin liiska sare, isticmaal badhankan si aad u abuurto mid cusub oo u baahantahay.",
                    style: TextStyle(
                      fontSize: 15,
                      color: isDarkMode ? Colors.grey[300] : Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // U gudubta bogga form-ka ee Event-ka Cusub (Custom Event)
                        Navigator.push(
                          context, 
                          _createRoute(
                            const CustomEventFormPage(
                              eventType: "Generic/Custom Event", 
                              eventColor: eventsColor,
                              initialTitle: "Event Magaca Guud (Tusaale)", // Qoraalka default-ka ah
                              initialDescription: "Fadlan buuxi faahfaahinta Event-kaaga, oo ay ku jiraan ujeedada, cida ka soo qayb galaysa, iyo waxa laga filayo.", // Qoraalka default-ka ah
                            )
                          ), // U gudbi midabka eventsColor
                        );
                      },
                      icon: const Icon(Icons.add_box_outlined, color: Colors.white),
                      label: const Text(
                        "Start New Custom Event Form",
                        style: TextStyle(fontSize: 17, color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: eventsColor,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
            
            // Back Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.pop(context); // Ku celi bogga hore
                },
                icon: const Icon(Icons.arrow_back, color: darkGreen),
                label: const Text(
                  "Back to Dashboard",
                  style: TextStyle(fontSize: 18, color: darkGreen, fontWeight: FontWeight.bold),
                ),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  side: const BorderSide(color: darkGreen, width: 2),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

// ====================================================================
// D. NEW PAGE: MANAGEMENT GUIDE (7 Steps) - Lama Beddelin
// ====================================================================

class GuideStep {
  final int stepNumber;
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  const GuideStep({
    required this.stepNumber,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}

class ManagementGuidePage extends StatelessWidget {
  const ManagementGuidePage({super.key});

  // Liiska 7-da Tallaabo
  final List<GuideStep> steps = const [
    GuideStep(
      stepNumber: 1,
      title: "Sign In & Dashboard View",
      description: "Isticmaal 'Login' si aad u gasho dashboard-ka maamulka. Waxaad ka arki kartaa ardayda, macallimiinta, iyo warbixinada guud.",
      icon: Icons.dashboard_customize,
      color: studentsColor,
    ),
    GuideStep(
      stepNumber: 2,
      title: "Student Registration",
      description: "Bogga 'Registration' ku dar macluumaadka ardayda cusub iyo kuwii hore. Hubi in xogtoodu sax tahay.",
      icon: Icons.person_add,
      color: eventsColor,
    ),
    GuideStep(
      stepNumber: 3,
      title: "Track Daily Attendance",
      description: "Isticmaal bogga 'Attendance' si aad ula socoto imaanshaha maalinlaha ah ee ardayda iyo macallimiinta. Waa muhiim in si joogto ah loo sameeyo.",
      icon: Icons.check_circle_outline,
      color: staffColor,
    ),
    GuideStep(
      stepNumber: 4,
      title: "Manage Staff & Teachers",
      description: "Qaybta 'Teachers' ka maamul macallimiinta iyo shaqaalaha. U qoondee fasallada iyo shaqooyinka kale.",
      icon: Icons.people_alt,
      color: fundsColor,
    ),
    GuideStep(
      stepNumber: 5,
      title: "Organize School Events",
      description: "Bogga 'Events' ku soo dar dhacdooyinka dugsiga sida kulamada waalidiinta iyo xafladaha qalin jebinta.",
      icon: Icons.event_note,
      color: Color(0xFF90A4AE), // Greyish Blue
    ),
    GuideStep(
      stepNumber: 6,
      title: "Financial Tracking (Funds)",
      description: "Ku qor lacagaha soo gala (School Fees) iyo kuwa baxa. Bogga 'Funds' ayaa ku caawinaya maareynta miisaaniyadda dugsiga.",
      icon: Icons.monetization_on,
      color: Color(0xFF6D4C41), // Brown
    ),
    GuideStep(
      stepNumber: 7,
      title: "View Live Reports",
      description: "U gudub bogga 'Live Report' si aad u aragto warbixinada waxqabadka ardayda iyo heerka kasoo qeyb galka.",
      icon: Icons.bar_chart,
      color: darkGreen, // Final Dark Green
    ),
  ];

  Widget _buildStepCard(GuideStep step, BuildContext context, bool isDarkMode) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: const EdgeInsets.only(bottom: 20),
      color: isDarkMode ? Colors.grey[850] : Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Circle Step Number
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: step.color,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: step.color.withOpacity(0.4),
                    blurRadius: 8,
                  )
                ],
              ),
              alignment: Alignment.center,
              child: Text(
                '${step.stepNumber}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
            const SizedBox(width: 15),
            
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(step.icon, color: step.color, size: 28),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          step.title,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: isDarkMode ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    step.description,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.4,
                      color: isDarkMode ? Colors.grey[300] : Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("App Management  (7 Steps)"),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: const Text(
                "Hagaha Maareynta Dugsiga",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  color: primaryGreen,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Ku soo dhawow! Raac 7-dan tillaabo si aad si buuxda ugu isticmaasho awoodda App-kaaga Maamulka Dugsiga.",
              style: TextStyle(
                fontSize: 16,
                color: isDarkMode ? Colors.grey[400] : Colors.grey[700],
              ),
            ),
            const SizedBox(height: 30),

            // Loop and build the 7 steps
            ...steps.map((step) => _buildStepCard(step, context, isDarkMode)).toList(),

            const SizedBox(height: 20),
            
            // Completion Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context); // Ku celi bogga hore
                },
                icon: const Icon(Icons.check_circle_outline, color: Colors.white),
                label: const Text(
                  "Read & Understood, Back to Dashboard",
                  style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: darkGreen,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}


// ====================================================================
// E. OTHER PAGES (DRAWER, PLACEHOLDERS, AUTHENTICATION)
// ====================================================================

// --- Drawer ---
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeScreen homeScreen = (context.findAncestorWidgetOfExactType<HomeScreen>() as HomeScreen);
    
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: primaryGreen),
            child: Padding(
              padding: EdgeInsets.only(top: 25.0), 
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.school, size: 50, color: Colors.white),
                  SizedBox(height: 10),
                  Text("Somaliland Schools",
                      style: TextStyle(color: Colors.white, fontSize: 20))
                ],
              ),
            ),
          ),
          
          // Dashboard
          ListTile(
            leading: const Icon(Icons.dashboard, color: primaryGreen),
            title: const Text("Dashboard", style: TextStyle(fontSize: 16)),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushAndRemoveUntil(
                context, 
                _createRoute(homeScreen),
                (Route<dynamic> route) => false,
              );
            },
          ),

          // 9 Tiles-ka la xiriiraya pages
          _drawerTile(context, Icons.app_registration, "Student Register"),
          _drawerTile(context, Icons.check_circle_outline, "Attendance"),
          _drawerTile(context, Icons.check_circle_outline, "Examination page"),
          _drawerTile(context, Icons.people_alt, "Teachers"),
          _drawerTile(context, Icons.directions_bus, "Buses"),
          _drawerTile(context, Icons.monetization_on, "Finance"),
          _drawerTile(context, Icons.chat, "Communications"),
          _drawerTile(context, Icons.event, "Events"),
          _drawerTile(context, Icons.lock, "ReportsPage"),
          _drawerTile(context, Icons.logout, "Logout"),
        ],
      ),
    );
  }

  // Function-ka Navigation-ka
  ListTile _drawerTile(BuildContext context, IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: primaryGreen),
      title: Text(title, style: const TextStyle(fontSize: 16)),
      onTap: () {
        Navigator.pop(context);

        Widget page;

       // Navigation by title
switch (title) {
  case "Student Register":
    page = const StudentDashboard();
    break;
 case "Examination page":
    page = const ExaminationPage();
    break;
  case "Attendance":
    page = const AttendancePage(); // attendance_page.dart
    break;

  case "Teachers":
    page = const TeacherRegistrationApp(); // teachers_page.dart
    break;

  case "Buses":
    page = const BusesPage(); // buses_page.dart
    break;

  case "Finance":
    page = const FinancePage(); // funds_page.dart
    break;

  case "Communications":
    page = const CommunicationsPage(); // communications_page.dart
    break;

  case "Events":
    page = const CreateEventPage(); // event_page.dart
    break;

  case "ReportsPage":
    page = const ReportsPage(); // permissions_page.dart
    break;
  case "Logout":
    page = const LoginPage(); // login_page.dart
    break;

  default:
    page = const PlaceholderPage(title: "Unknown");
}

        Navigator.push(context, _createRoute(page));
      },
    );
  }
}


// --- Placeholder/Report Pages ---
class PlaceholderPage extends StatelessWidget {
  final String title;
  const PlaceholderPage({super.key, required this.title});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text("$title Management Page", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

class LiveReportPage extends StatelessWidget {
  const LiveReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      appBar: AppBar(title: const Text("Live Report Dashboard")),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.show_chart, size: 80, color: isDarkMode ? Colors.greenAccent : primaryGreen),
              const SizedBox(height: 20),
              Text(
                "Real-time Data and Analytics", 
                style: TextStyle(
                  fontSize: 24, 
                  fontWeight: FontWeight.bold, 
                  color: isDarkMode ? Colors.white : Colors.black87,
                )
              ),
              const SizedBox(height: 40),
              
              // Chart Placeholder
              Container(
                height: 250,
                decoration: BoxDecoration(
                  color: isDarkMode ? Colors.grey[800] : Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: isDarkMode ? Colors.black45 : Colors.grey.shade300,
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: Text("Performance Chart Goes Here", style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.grey)),
                ),
              ),

              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.download, color: Colors.white),
                label: const Text("Download Full Report", style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: studentsColor,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


// --- Authentication Pages (Login, Registration, Forgot Password) ---

// 1. LOGIN PAGE
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Account Login"),
        centerTitle: true,
        // Halkan waxaan ka saarnay backgroundColor: Colors.white si uu u raaco Theme-ka guud
        automaticallyImplyLeading: true, 
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30.0),
          child: SizedBox(
            width: 400,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.lock_open, size: 80, color: darkGreen),
                const SizedBox(height: 20),
                const Text(
                  "Account Login", 
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: darkGreen)
                ),
                const SizedBox(height: 10),
                const Text(
                  "Please enter your Email and Password to log in.",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
    
                Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextField(
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            labelText: "Email",
                            prefixIcon: Icon(Icons.email_outlined, color: darkGreen),
                            border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
                            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)), borderSide: BorderSide(color: primaryGreen, width: 2.0)),
                            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)), borderSide: BorderSide(color: Colors.grey)),
                            contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 10)
                          ),
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: passwordController,
                          obscureText: !_isPasswordVisible,
                          decoration: InputDecoration(
                            labelText: "Password",
                            prefixIcon: const Icon(Icons.lock_outline, color: darkGreen),
                            suffixIcon: IconButton(
                              icon: Icon(_isPasswordVisible ? Icons.visibility : Icons.visibility_off, color: Colors.grey),
                              onPressed: () {
                                setState(() {
                                  _isPasswordVisible = !_isPasswordVisible;
                                });
                              },
                            ),
                            border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
                            focusedBorder: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)), borderSide: BorderSide(color: primaryGreen, width: 2.0)),
                            enabledBorder: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)), borderSide: BorderSide(color: Colors.grey)),
                            contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10)
                          ),
                        ),
                        const SizedBox(height: 30),
                        ElevatedButton.icon(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(Icons.arrow_forward_sharp, color: Colors.white, size: 20),
                          label: const Text(
                            "Login",
                            style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: darkGreen,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            elevation: 5,
                            minimumSize: const Size(double.infinity, 50),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () {
                    Navigator.push(context, _createRoute(const ForgotPasswordPage()));
                  },
                  child: const Text(
                    "Forgot Your Password?", 
                    style: TextStyle(color: darkGreen, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(context, _createRoute(const RegistrationPage()));
                  },
                  child: const Text(
                    "Don't have an Account? Sign Up Now!", 
                    style: TextStyle(color: darkGreen, fontSize: 16),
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

// 2. REGISTRATION PAGE
class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Create New Account"),
        centerTitle: true,
        // Halkan waxaan ka saarnay backgroundColor: Colors.white si uu u raaco Theme-ka guud
        automaticallyImplyLeading: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30.0),
          child: SizedBox(
            width: 400,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.lock_open, size: 80, color: darkGreen),
                const SizedBox(height: 20),
                const Text(
                  "Create New Account", 
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: darkGreen)
                ),
                const SizedBox(height: 10),
                const Text(
                  "Fill out this form to register a new system account.",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
    
                Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextField(
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            labelText: "Email",
                            prefixIcon: Icon(Icons.email_outlined, color: darkGreen),
                            border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
                            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)), borderSide: BorderSide(color: primaryGreen, width: 2.0)),
                            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)), borderSide: BorderSide(color: Colors.grey)),
                            contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 10)
                          ),
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: passwordController,
                          obscureText: !_isPasswordVisible,
                          decoration: InputDecoration(
                            labelText: "Password",
                            prefixIcon: const Icon(Icons.lock_outline, color: darkGreen),
                            suffixIcon: IconButton(
                              icon: Icon(_isPasswordVisible ? Icons.visibility : Icons.visibility_off, color: Colors.grey),
                              onPressed: () {
                                setState(() {
                                  _isPasswordVisible = !_isPasswordVisible;
                                });
                              },
                            ),
                            border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
                            focusedBorder: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)), borderSide: BorderSide(color: primaryGreen, width: 2.0)),
                            enabledBorder: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)), borderSide: BorderSide(color: Colors.grey)),
                            contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10)
                          ),
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: confirmPasswordController,
                          obscureText: !_isConfirmPasswordVisible,
                          decoration: InputDecoration(
                            labelText: "Confirm Password",
                            prefixIcon: const Icon(Icons.lock_reset, color: darkGreen),
                            suffixIcon: IconButton(
                              icon: Icon(_isConfirmPasswordVisible ? Icons.visibility : Icons.visibility_off, color: Colors.grey),
                              onPressed: () {
                                setState(() {
                                  _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                                });
                              },
                            ),
                            border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
                            focusedBorder: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)), borderSide: BorderSide(color: primaryGreen, width: 2.0)),
                            enabledBorder: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)), borderSide: BorderSide(color: Colors.grey)),
                            contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10)
                          ),
                        ),
                        const SizedBox(height: 30),
                        ElevatedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Account creation attempt successful!')),
                              );
                            Navigator.pop(context);
                          },
                          icon: const Icon(Icons.person_add, color: Colors.white, size: 20),
                          label: const Text(
                            "Sign Up",
                            style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: darkGreen, 
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            elevation: 5,
                            minimumSize: const Size(double.infinity, 50),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(context, _createRoute(const LoginPage()));
                  },
                  child: const Text(
                    "Already have an Account? Go to Login", 
                    style: TextStyle(color: darkGreen, fontSize: 16),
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

// 3. FORGOT PASSWORD PAGE
class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Forgot Password"),
        centerTitle: true,
        // Halkan waxaan ka saarnay backgroundColor: Colors.white si uu u raaco Theme-ka guud
        automaticallyImplyLeading: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30.0),
          child: SizedBox(
            width: 400,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.lock_open, size: 80, color: darkGreen),
                const SizedBox(height: 20),
                const Text(
                  "Forgot Password", 
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: darkGreen)
                ),
                const SizedBox(height: 10),
                const Text(
                  "Enter your Email to receive a link to reset your password.",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),

                Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const TextField(
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            labelText: "Email",
                            prefixIcon: Icon(Icons.email_outlined, color: darkGreen),
                            border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
                            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)), borderSide: BorderSide(color: primaryGreen, width: 2.0)),
                            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)), borderSide: BorderSide(color: Colors.grey)),
                            contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 10)
                          ),
                        ),
                        const SizedBox(height: 30),

                        ElevatedButton.icon(
                          onPressed: () {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Password reset link has been sent to your email.')),
                            );
                          },
                          icon: const Icon(Icons.send, color: Colors.white, size: 20),
                          label: const Text(
                            "Submit",
                            style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: darkGreen,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            elevation: 5,
                            minimumSize: const Size(double.infinity, 50),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "Back to Login", 
                    style: TextStyle(color: darkGreen, fontSize: 16, fontWeight: FontWeight.bold),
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
