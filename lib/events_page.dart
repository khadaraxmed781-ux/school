import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// Midabyo caawiya (haddii ay hore uga jireen mashruucaaga)
const Color eventsColor = Colors.green;
const Color primaryGreen = Colors.green;
const Color darkGreen = Color(0xFF006400);
const Color backgroundLight = Color(0xFFF7F7F7);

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

  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  String dateText = '';
  String timeText = '';

  @override
  void initState() {
    super.initState();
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
              primary: widget.eventColor,
              onPrimary: Colors.white,
              onSurface: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: widget.eventColor),
            ),
          ),
          child: child!,
        );
      },
    );
    if (!mounted) return;

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
        dateText = DateFormat('dd/MM/yyyy').format(pickedDate);
      });
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: widget.eventColor,
              onPrimary: Colors.white,
              onSurface: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: widget.eventColor),
            ),
          ),
          child: child!,
        );
      },
    );
    if (!mounted) return;
    
    if (pickedTime != null) {
      setState(() {
        selectedTime = pickedTime;
        timeText = selectedTime!.format(context);
      });
    }
  }

  InputDecoration _customInputDecoration({
    required String labelText,
    required IconData prefixIcon,
    required VoidCallback onTap,
    String? initialText,
  }) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return InputDecoration(
      labelText: labelText,
      hintText: initialText,
      hintStyle: TextStyle(color: isDarkMode ? Colors.grey[500] : Colors.grey[700]),
      contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 15.0),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      filled: true,
      fillColor: isDarkMode ? Colors.grey[850] : Colors.white,
      prefixIcon: Icon(prefixIcon, color: widget.eventColor),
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
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color textColor = isDarkMode ? Colors.white : Colors.black87;
    final Color hintColor = isDarkMode ? Colors.grey[400]! : Colors.grey[600]!;

    final double screenWidth = MediaQuery.of(context).size.width;
    const double mobileBreakpoint = 600.0;
    final bool isMobile = screenWidth < mobileBreakpoint; 

    return Scaffold(
      appBar: AppBar(
        title: Text("Create: ${widget.eventType}"),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(isMobile ? 15.0 : 30.0),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(Icons.edit_calendar, size: 70, color: widget.eventColor),
                const SizedBox(height: 20),
                Text(
                  "Event Creation Form: ${widget.eventType}",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: textColor),
                ),
                const SizedBox(height: 10),
                Text(
                  "Fadlan geli dhammaan faahfaahinta Event-kaaga.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: hintColor),
                ),
                const SizedBox(height: 40),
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
                      Text("Event Title", style: TextStyle(fontWeight: FontWeight.bold, color: textColor.withOpacity(0.8))),
                      const SizedBox(height: 8),
                      TextField(
                        controller: eventNameController,
                        decoration: _customInputDecoration(
                          labelText: "Event Title / Subject",
                          prefixIcon: Icons.title,
                          onTap: () {},
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text("Date & Time Details", style: TextStyle(fontWeight: FontWeight.bold, color: textColor.withOpacity(0.8))),
                      const SizedBox(height: 8),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          const double layoutBreakpoint = 450.0;
                          final bool shouldBeVertical = constraints.maxWidth < layoutBreakpoint || isMobile;

                          if (shouldBeVertical) {
                            return Column(
                              children: [
                                _buildDateTimePicker(context, isDate: true),
                                const SizedBox(height: 15),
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
                      ElevatedButton.icon(
                        onPressed: () {
                          if (eventNameController.text.isEmpty || locationController.text.isEmpty || dateText.isEmpty || timeText.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Fadlan buuxi dhammaan xogta muhiimka ah.'), backgroundColor: Colors.red),
                            );
                            return;
                          }
                          Navigator.pop(context); 
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('${widget.eventType} Event successfully created on $dateText at $timeText!'))
                            );
                          }
                        },
                        icon: const Icon(Icons.send, color: Colors.white),
                        label: const Text("Save & Publish Event", style: TextStyle(color: Colors.white, fontSize: 18)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: widget.eventColor,
                          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 30),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          elevation: 8,
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context); 
                        },
                        child: Text("Cancel and Go Back", style: TextStyle(color: hintColor.withOpacity(0.8), fontWeight: FontWeight.bold)),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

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
  final String initialTitleTemplate;
  final String initialDescriptionTemplate;
  final IconData icon;
  final Color color;

  const EventFeature({
    required this.title, 
    required this.description, 
    required this.icon, 
    required this.color,
    this.initialTitleTemplate = '',
    this.initialDescriptionTemplate = '',
  });
}

Route _createRoute(Widget page) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(1.0, 0.0);
      const end = Offset.zero;
      const curve = Curves.ease;
      final tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
      return SlideTransition(position: animation.drive(tween), child: child);
    },
  );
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
      initialDescriptionTemplate: "Ajendaha: Dib-u-eegista natiijooyinka ardayda...",
    ),
  ];

  Widget _buildFeatureCard(EventFeature feature, bool isDarkMode, BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: isDarkMode ? Colors.grey[850] : Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 15),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: feature.color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(feature.icon, size: 28, color: feature.color),
        ),
        title: Text(feature.title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: isDarkMode ? Colors.white : Colors.black87,
            )),
        subtitle: Text(feature.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 13, color: isDarkMode ? Colors.grey[400] : Colors.grey[600])),
        trailing: Icon(Icons.arrow_forward_ios, size: 18, color: feature.color),
        onTap: () {
          Navigator.push(
            context,
            _createRoute(CustomEventFormPage(
              eventType: feature.title,
              eventColor: feature.color,
              initialTitle: feature.initialTitleTemplate,
              initialDescription: feature.initialDescriptionTemplate,
            )),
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
          children: [
            const Text(
              "Select School Events",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: eventsColor),
            ),
            const SizedBox(height: 30),
            ...features.map((feature) => _buildFeatureCard(feature, isDarkMode, context)).toList(),
          ],
        ),
      ),
    );
  }
}
