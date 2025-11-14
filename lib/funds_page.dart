import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:schools_app/other_expenses_tab.dart';

// ==========================================================
// 1. CONSTANTS & DATA MANAGEMENT
// ==========================================================

// Midabada Guud
const Color primaryGreen = Colors.green; // Waa MaterialColor
const Color primaryBlue = Color(0xFF2196F3);
const Color primaryRed = Colors.red;      // Waa MaterialColor
const Color primaryOrange = Color(0xFFFF9800);

// Xogta Fasallada iyo Ardayda
// U beddelay Map<String, dynamic> si ay ula jaanqaadaan Teacher data iyo Null Safety-ga
final Map<String, List<Map<String, dynamic>>> classData = {
  'G1A': [
    {'id': 'S101', 'name': 'Axmed Cali', 'fee_type': 'walking', 'fee_amount': 20.0},
    {'id': 'S102', 'name': 'Fadumo Cabdi', 'fee_type': 'bus', 'fee_amount': 30.0},
    {'id': 'S103', 'name': 'Cali Maxamuud', 'fee_type': 'walking', 'fee_amount': 20.0},
  ],
  'G2B': [
    {'id': 'S201', 'name': 'Cabdalla Maxamed', 'fee_type': 'bus', 'fee_amount': 30.0},
    {'id': 'S202', 'name': 'Sahra Yuusuf', 'fee_type': 'walking', 'fee_amount': 20.0},
    {'id': 'S203', 'name': 'Hassan Nuur', 'fee_type': 'walking', 'fee_amount': 20.0},
  ],
};

// Qiimaha Lacagta Aasaasiga ah (Double)
const double busRiderFee = 30.0;
const double walkingStudentFee = 20.0;

// Xogta Tusaalaha ah ee Fee Report (Transaction-yada la bixiyay/la diiwaangeliyay)
final List<Map<String, dynamic>> feeTransactionsExample = [
  // Arday 1: Fully Paid (Debt 0) - Nov 2025
  {'date': '2025-11-05', 'student_id': 'S102', 'name': 'Fadumo Cabdi', 'class': 'G1A', 'month': 'Nov 2025', 'amount_paid': 30, 'full_fee': 30, 'currency': 'USD', 'debt_owed': 0},
  // Arday 2: Fully Paid (Debt 0) - Oct 2025
  {'date': '2025-10-28', 'student_id': 'S202', 'name': 'Sahra Yuusuf', 'class': 'G2B', 'month': 'Oct 2025', 'amount_paid': 20, 'full_fee': 20, 'currency': 'USD', 'debt_owed': 0},
  // Arday 3: Debt/Amaah (Lagu leeyahay 5) - Nov 2025
  {'date': '2025-11-01', 'student_id': 'S203', 'name': 'Hassan Nuur', 'class': 'G2B', 'month': 'Nov 2025', 'amount_paid': 15, 'full_fee': 20, 'currency': 'USD', 'debt_owed': 5}, 
  // Arday 4: Debt/Amaah (Lagu leeyahay 10) - Nov 2025
  {'date': '2025-11-07', 'student_id': 'S101', 'name': 'Axmed Cali', 'class': 'G1A', 'month': 'Nov 2025', 'amount_paid': 10, 'full_fee': 20, 'currency': 'USD', 'debt_owed': 10},
  // Arday 5: Debt/Amaah (Lagu leeyahay 30) - Oct 2025
  {'date': '2025-10-01', 'student_id': 'S201', 'name': 'Cabdalla Maxamed', 'class': 'G2B', 'month': 'Oct 2025', 'amount_paid': 0, 'full_fee': 30, 'currency': 'USD', 'debt_owed': 30},
];

// Xogta Macallimiinta (base_salary waa String si loogu fududeeyo qaabka data aasaasiga ah)
final List<Map<String, dynamic>> allTeachers = [
  {'id': 'T001', 'name': 'Mr. Cabdirisaaq', 'base_salary': '1200', 'default_currency': 'USD'},
  {'id': 'T002', 'name': 'Ms. Safiya', 'base_salary': '1100', 'default_currency': 'USD'},
  {'id': 'T003', 'name': 'Mr. Maxamed', 'base_salary': '1350', 'default_currency': 'USD'},
  {'id': 'T004', 'name': 'Ms. Layla', 'base_salary': '1050', 'default_currency': 'USD'},
];

// Xogta Mushaharka la Bixiyay Bishaan
Map<String, bool> currentMonthPaymentStatus = {
  'T001': false, 'T002': true, 'T003': false, 'T004': false,
};

// Xogta Tusaalaha ah ee Taariikhda Mushaharka (Salary History)
List<Map<String, dynamic>> salaryHistoryExample = [
  // Halkan gross_salary, deductions, iyo net_salary waa num (int or double)
  {'date': '2025-11-01', 'teacher_id': 'T002', 'name': 'Ms. Safiya', 'month': 'Oct 2025', 'gross_salary': 1100, 'deductions': 0, 'net_salary': 1100, 'currency': 'USD'},
  {'date': '2025-10-01', 'teacher_id': 'T001', 'name': 'Mr. Cabdirisaaq', 'month': 'Sep 2025', 'gross_salary': 1200, 'deductions': 50, 'net_salary': 1150, 'currency': 'USD'},
  {'date': '2025-10-01', 'teacher_id': 'T002', 'name': 'Ms. Safiya', 'month': 'Sep 2025', 'gross_salary': 1100, 'deductions': 0, 'net_salary': 1100, 'currency': 'USD'},
  {'date': '2025-09-01', 'teacher_id': 'T003', 'name': 'Mr. Maxamed', 'month': 'Aug 2025', 'gross_salary': 1350, 'deductions': 100, 'net_salary': 1250, 'currency': 'USD'},
];

// Xogta Tusaalaha ah ee Goynta Mushaharka (Deductions)
List<Map<String, dynamic>> teacherDeductions = [
  {'id': 'D001', 'teacher_id': 'T001', 'name': 'Mr. Cabdirisaaq', 'type': 'Loan Repayment', 'amount': 50, 'start_date': '2025-10-01', 'status': 'Active'},
  {'id': 'D002', 'teacher_id': 'T003', 'name': 'Mr. Maxamed', 'type': 'Tax', 'amount': 100, 'start_date': '2025-08-01', 'status': 'Active'},
  {'id': 'D003', 'teacher_id': 'T004', 'name': 'Ms. Layla', 'type': 'Uniform Fee', 'amount': 20, 'start_date': '2025-11-01', 'status': 'Inactive'},
];


// ==========================================================
// 2. UI COMPONENTS & HELPERS
// ==========================================================

// Helper Function si loo soo saaro qaabka guud ee bogga
Widget buildPageScaffold({
  required BuildContext context,
  required String title,
  required Widget body,
  Color color = primaryGreen,
}) {
  return Scaffold(
    appBar: AppBar(
      title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      backgroundColor: color,
      iconTheme: const IconThemeData(color: Colors.white),
    ),
    body: body,
  );
}

// Action Tile
Widget buildActionTile(
  BuildContext context, {
  required String title,
  required String subtitle,
  required IconData icon,
  required VoidCallback onTap,
  Color iconColor = primaryGreen,
}) {
  return Card(
    elevation: 3,
    margin: const EdgeInsets.only(bottom: 10),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      leading: CircleAvatar(
        backgroundColor: iconColor.withOpacity(0.1),
        child: Icon(icon, color: iconColor, size: 30),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey),
      onTap: onTap,
    ),
  );
}

// Summary Card 
Widget buildSummaryCard({
  required String title,
  required String amount,
  required IconData icon,
  required Color color,
}) {
  return Card(
    elevation: 8,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
    child: Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withOpacity(0.9), color],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Flexible( 
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title, 
                  style: const TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.w400),
                  maxLines: 2, 
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Text(
                  amount, 
                  style: const TextStyle(fontSize: 28, color: Colors.white, fontWeight: FontWeight.bold)
                ),
              ],
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.only(left: 10.0),
            child: Icon(icon, size: 45, color: Colors.white70),
          ),
        ],
      ),
    ),
  );
}

// Count Card
Widget buildCountCard({
  required String title,
  required String count,
  required IconData icon,
  required Color color,
}) {
  final Color textColor;
  if (color == primaryGreen) {
    textColor = Colors.green.shade800;
  } else if (color == primaryRed) {
    textColor = Colors.red.shade800;
  } else {
    textColor = Colors.black;
  }

  return Expanded(
    child: Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 5),
            Text(
              count, 
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: textColor),
            ),
            Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
          ],
        ),
      ),
    ),
  );
}

// Helper for Snackbar
void showCustomSnackbar(BuildContext context, String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? primaryRed : primaryGreen,
      ),
    );
}

// ==========================================================
// 3. PAGES (BOGAGGA WAAWEYN)
// ==========================================================

// --- 3.1. MAIN TAB STRUCTURE ---
class FinancePage extends StatelessWidget {
  const FinancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Finance Management 💰",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
          backgroundColor: primaryGreen,
          iconTheme: const IconThemeData(color: Colors.white),
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.school, size: 28), text: "Student Fees"),
              Tab(icon: Icon(Icons.people, size: 28), text: "Teacher Salaries"),
              Tab(icon: Icon(Icons.paid, size: 28), text: "Other Expenses"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            StudentFeesTab(),
            TeacherSalariesTab(),
            OtherExpensesTab(),
          ],
        ),
      ),
    );
  }
}

// --- 3.2. STUDENT FEES TAB ---
class 
StudentFeesTab extends StatelessWidget {
  const StudentFeesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          buildSummaryCard(
            title: "Total Fees Collected This Month",
            amount: "\$15,500.00",
            icon: Icons.attach_money,
            color: primaryGreen,
          ),
          const SizedBox(height: 20),
          Text("Fee Payment Actions", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: primaryGreen)),
          const Divider(),
          
          buildActionTile(
            context,
            title: "Record New Payment",
            subtitle: "Enter payment details for a student.",
            icon: Icons.receipt_long,
            iconColor: primaryGreen,
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const RecordFeePaymentPage(studentToUpdate: null)));
            },
          ),
          
          buildActionTile(
            context,
            title: "View Fee Report",
            subtitle: "Generate a report of all fee transactions.",
            icon: Icons.bar_chart,
            iconColor: primaryBlue,
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const FeeReportPage()));
            },
          ),
          
          buildActionTile(
            context, 
            title: "Pending Payments", 
            subtitle: "View list of students with outstanding fees (Debt > 0).", 
            icon: Icons.list_alt, 
            iconColor: primaryRed,
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const PendingFeesPage()));
            },
          ),
        ],
      ),
    );
  }
}

// --- 3.3. TEACHER SALARIES TAB (ORIGINAL) ---
class TeacherSalariesTab extends StatelessWidget {
  const TeacherSalariesTab({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> displayTeachers = allTeachers.map((teacher) {
      return {
        ...teacher,
        'is_paid': currentMonthPaymentStatus[teacher['id']] ?? false,
      };
    }).toList();

    final paidCount = displayTeachers.where((t) => t['is_paid'] == true).length;
    final pendingCount = displayTeachers.where((t) => t['is_paid'] == false).length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          buildSummaryCard(
            title: "Total Salaries Paid This Month",
            amount: "\$8,200.00",
            icon: Icons.credit_card,
            color: primaryBlue,
          ),
          const SizedBox(height: 20),
          
          Row(
            children: [
              buildCountCard(title: "Paid Teachers", count: paidCount.toString(), icon: Icons.check_circle, color: primaryGreen),
              const SizedBox(width: 10),
              buildCountCard(title: "Pending Teachers", count: pendingCount.toString(), icon: Icons.access_time, color: primaryRed),
            ],
          ),

          const SizedBox(height: 20),
          Text("Salary Actions", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: primaryBlue)),
          const Divider(),
          
          buildActionTile(
            context,
            title: "Process Salary Payment",
            subtitle: "Pay salaries to selected teachers with controls.",
            icon: Icons.payment,
            iconColor: primaryBlue,
            onTap: () {
              // Markii hore sidan ayay ahayd
              Navigator.push(context, MaterialPageRoute(builder: (context) => const ProcessSalaryPage(salaryRecordToUpdate: null)));
            },
          ),
          
          buildActionTile(
            context, 
            title: "Salary History", 
            subtitle: "Review past salary payments and records.", 
            icon: Icons.history, 
            iconColor: primaryBlue, 
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const SalaryHistoryPage()));
            }
          ),
          
          buildActionTile(
            context, 
            title: "Manage Deductions", 
            subtitle: "Configure tax, loans, or other deductions.", 
            icon: Icons.remove_circle_outline, 
            iconColor: primaryBlue, 
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const ManageDeductionsPage()));
            }
          ),
          
          const SizedBox(height: 20),
          Text("Current Month Payment Status", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: primaryGreen)),
          const Divider(),
          
          ...displayTeachers.map((teacher) {
            final isPaid = teacher['is_paid'] as bool;
            // Hubi in base_salary uu yahay string
            final baseSalary = teacher['base_salary'] as String; 
            
            return Card(
              elevation: 1,
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: isPaid ? primaryGreen.withOpacity(0.1) : primaryRed.withOpacity(0.1),
                  child: Icon(isPaid ? Icons.check : Icons.close, color: isPaid ? primaryGreen : primaryRed),
                ),
                title: Text(teacher['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                // base_salary waa String (sida koodhkii hore)
                subtitle: Text('Base Salary: \$${baseSalary}'), 
                trailing: Text(
                  isPaid ? 'PAID' : 'PENDING',
                  style: TextStyle(fontWeight: FontWeight.w600, color: isPaid ? primaryGreen : primaryRed),
                ),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}



// ==========================================================
// 4. RECORD FEE PAYMENT PAGE (Hagaajinta Null Safety)
// ==========================================================

class RecordFeePaymentPage extends StatefulWidget {
  final Map<String, dynamic>? studentToUpdate;

  const RecordFeePaymentPage({super.key, this.studentToUpdate});

  @override
  State<RecordFeePaymentPage> createState() => _RecordFeePaymentPageState();
}

class _RecordFeePaymentPageState extends State<RecordFeePaymentPage> {
  String? selectedClass;
  String? selectedStudentId;
  DateTime selectedMonth = DateTime.now(); 
  
  String? selectedFeeType; 
  String? selectedCurrency; 
  
  final TextEditingController amountController = TextEditingController();
  final TextEditingController debtController = TextEditingController(text: '0'); 

  // U beddelay List<Map<String, dynamic>>
  List<Map<String, dynamic>> get studentsInClass {
      if (selectedClass != null && classData.containsKey(selectedClass)) {
          // Xaqiiji in item kasta uu yahay Map<String, dynamic>
          return classData[selectedClass]!.map((e) => e as Map<String, dynamic>).toList();
      }
      return [];
  }
  
  // Hubi in amountController.text uu yahay double, haddii kale 0.0
  double get fullFeeAmount {
    return double.tryParse(amountController.text) ?? 0.0;
  }
  
  // Hubi in debtController.text uu yahay double, haddii kale 0.0
  double get debtOwed {
    return double.tryParse(debtController.text) ?? 0.0;
  }
  
  double get amountPaidNow => fullFeeAmount - debtOwed;
  
  String get _formattedMonth => DateFormat.yMMM().format(selectedMonth); 
  
  bool get isUpdating => widget.studentToUpdate != null;

  @override
  void initState() {
    super.initState();
    
    if (isUpdating) {
      final student = widget.studentToUpdate!;
      selectedClass = student['class'] as String?;
      selectedStudentId = student['student_id'] as String?;
      
      // Hubi in xogtu ay tahay num ka hor inta aan loo beddelin string
      final debtValue = (student['debt_owed'] as num? ?? 0).toString(); 
      final feeValue = (student['full_fee'] as num? ?? 0).toString();
        
      debtController.text = debtValue;
      amountController.text = feeValue;
        
      try {
        selectedMonth = DateFormat('MMM yyyy').parse(student['month']);
      } catch (e) {
        selectedMonth = DateTime.now(); 
      }
      
      _updateFeeType(selectedStudentId, initialize: true); 
      selectedCurrency = student['currency'] as String? ?? 'USD';
    } else {
        selectedCurrency = 'USD';
    }
    
    amountController.addListener(() {
      setState(() {});
    });
    debtController.addListener(() {
      setState(() {});
    });
  }
  
  @override
  void dispose() {
    amountController.dispose();
    debtController.dispose();
    super.dispose();
  }

  void _updateFeeType(String? studentId, {bool initialize = false}) {
    if (studentId != null && selectedClass != null) {
      final student = studentsInClass.firstWhere(
        (s) => s['id'] == studentId, 
        orElse: () => {'fee_type': 'walking', 'fee_amount': walkingStudentFee},
      );
      
      // Hubi in qiimaha uu yahay String
      final feeType = student['fee_type'] as String? ?? 'walking';
      
      setState(() {
        selectedFeeType = feeType;
        // Hubi in amount-ku yahay double
        final feeAmount = (student['fee_amount'] as num? ?? (feeType == 'bus' ? busRiderFee : walkingStudentFee)).toDouble();
        amountController.text = feeAmount.toStringAsFixed(0);
      });
    }
  }

  Future<void> _selectPaymentMonth(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedMonth,
      firstDate: DateTime(DateTime.now().year - 2), 
      lastDate: DateTime(DateTime.now().year + 2), 
      initialDatePickerMode: DatePickerMode.day,
    );

    if (picked != null && picked != selectedMonth) {
      setState(() {
        selectedMonth = DateTime(picked.year, picked.month); 
      });
    }
  }
  
  // Custom Helper for Dialog Rows 
  Widget _buildInfoRow(String label, String value, {Color valueColor = Colors.black}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: TextStyle(fontWeight: FontWeight.w600, color: valueColor)),
        ],
      ),
    );
  }

  // Custom Helper for In-Page Summary Card 
  Widget _buildSummaryRow(String label, String value, Color labelColor, Color valueColor, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: labelColor, fontSize: isTotal ? 18 : 15)),
          Text(value, style: TextStyle(fontWeight: isTotal ? FontWeight.bold : FontWeight.w600, color: valueColor, fontSize: isTotal ? 20 : 16)),
        ],
      ),
    );
  }
  
  void _recordPayment() {
    if (selectedStudentId == null || selectedClass == null || selectedCurrency == null || fullFeeAmount <= 0.0) {
      showCustomSnackbar(context, "Fadlan hubi in Ardayga la doortay, Fasalka, iyo Lacagta Saxda ah la xareeyay.", isError: true);
      return;
    }
    
    if (debtOwed > fullFeeAmount || debtOwed < 0) {
        showCustomSnackbar(context, "Amaahda (Debt) waa inay u dhaxaysaa \$0 iyo Lacagta Guud (\$${fullFeeAmount.toStringAsFixed(2)}).", isError: true);
        return;
    }
    
    final studentInfo = studentsInClass.firstWhere(
        (s) => s['id'] == selectedStudentId, 
        orElse: () => {'name': widget.studentToUpdate?['name'] ?? 'Unknown Student'}
    );
    
    final studentName = studentInfo['name'] as String? ?? 'Unknown Student';
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: Text(isUpdating ? "Update Fee for $studentName" : "Confirm Fee Payment for $studentName"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                color: Colors.blue.shade50, 
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      _buildInfoRow('Class:', selectedClass!),
                      _buildInfoRow('For Month:', _formattedMonth),
                      const Divider(),
                      _buildInfoRow('Full Fee:', '\$${fullFeeAmount.toStringAsFixed(2)}'),
                      _buildInfoRow('New Debt/Amaah:', '-\$${debtOwed.toStringAsFixed(2)}', valueColor: primaryRed),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              
              Card(
                elevation: 6,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                color: primaryGreen, 
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('AMOUNT PAID NOW:', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
                      Text(
                         '${selectedCurrency == 'USD' ? '\$' : 'SLSH '}${amountPaidNow.toStringAsFixed(2)}',
                         style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel', style: TextStyle(color: primaryRed))),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: primaryGreen, foregroundColor: Colors.white),
              onPressed: () {
                Navigator.of(context).pop();
                _finalizePayment(studentName, isUpdating);
              },
              child: Text(isUpdating ? 'Update Payment' : 'Confirm & Save'),
            ),
          ],
        );
      },
    );
  }

  void _finalizePayment(String studentName, bool isUpdate) {
    // U laabo int si uu u waafaqo qaabka data-da hore
     final updatedTransaction = {
        'date': DateFormat('yyyy-MM-dd').format(DateTime.now()),
        'student_id': selectedStudentId!,
        'name': studentName,
        'class': selectedClass!,
        'month': _formattedMonth,
        'amount_paid': amountPaidNow.toInt(), 
        'full_fee': fullFeeAmount.toInt(),    
        'currency': selectedCurrency,
        'debt_owed': debtOwed.toInt(),         
    };
    
    if (isUpdate) {
        final index = feeTransactionsExample.indexWhere((t) => 
            t['student_id'] == widget.studentToUpdate!['student_id'] && 
            t['month'] == widget.studentToUpdate!['month']
        );
        
        if (index != -1) {
            feeTransactionsExample[index] = updatedTransaction;
        }
    } else {
        feeTransactionsExample.add(updatedTransaction);
    }
    
    final status = isUpdate ? "updated" : "recorded";
    showCustomSnackbar(context, "Payment for $studentName for $_formattedMonth has been $status successfully!", isError: false);
    
    if (isUpdate) {
       Navigator.of(context).pop(); 
    }
  }
  

  @override
  Widget build(BuildContext context) {
    return buildPageScaffold(
      context: context,
      title: isUpdating ? "Update Fee Debt ✏️" : "Record Student Fee 💸",
      color: primaryGreen,
      body: SingleChildScrollView( 
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Payment Details', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: primaryGreen)),
            const Divider(),
            const SizedBox(height: 10),

            // 1. Select Class Name
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Select Class', border: OutlineInputBorder(), prefixIcon: Icon(Icons.class_)),
              value: selectedClass,
              hint: const Text('Choose Class Name'),
              items: classData.keys.map((String className) {
                return DropdownMenuItem<String>(value: className, child: Text(className));
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedClass = newValue;
                  selectedStudentId = null; 
                  selectedFeeType = null;
                  amountController.clear();
                  debtController.text = '0'; 
                });
              },
            ),
            const SizedBox(height: 15),

            // 2. Select Student Name
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Select Student', border: OutlineInputBorder(), prefixIcon: Icon(Icons.person)),
              value: selectedStudentId,
              hint: selectedClass == null ? const Text('First select a Class') : const Text('Choose Student Name'),
              items: studentsInClass.map((Map<String, dynamic> student) {
                // Hubi inuu yahay String
                return DropdownMenuItem<String>(value: student['id'] as String?, child: Text(student['name'] as String));
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                selectedStudentId = newValue;
                _updateFeeType(newValue); 
                debtController.text = '0'; 
                });
              },
              isExpanded: true,
            ),
            const SizedBox(height: 15),
            
            // 3. Select Month
            InkWell(
              onTap: isUpdating ? null : () => _selectPaymentMonth(context),
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText: 'Fee For Month', 
                  border: const OutlineInputBorder(), 
                  prefixIcon: const Icon(Icons.calendar_month),
                  suffixIcon: isUpdating ? null : const Icon(Icons.arrow_drop_down),
                  enabled: !isUpdating, 
                ),
                child: Text(_formattedMonth, style: const TextStyle(fontSize: 16)),
              ),
            ),
            
            const SizedBox(height: 25),
            Text('Fee/Debt Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: primaryBlue)),
            const Divider(),

            // 4. Fee Type Selection
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Fee Type', border: const OutlineInputBorder(), prefixIcon: const Icon(Icons.style)),
              value: selectedFeeType,
              hint: const Text('Choose Fee Structure'),
              items: const [
                DropdownMenuItem(value: 'bus', child: Text('Bus Rider (\$30)')),
                DropdownMenuItem(value: 'walking', child: Text('Walking Student (\$20)')),
              ],
              onChanged: (String? newValue) {
                setState(() {
                  selectedFeeType = newValue;
                  if (newValue == 'bus') {
                    amountController.text = busRiderFee.toStringAsFixed(0);
                  } else if (newValue == 'walking') {
                    amountController.text = walkingStudentFee.toStringAsFixed(0);
                  } 
                });
              },
              disabledHint: selectedFeeType == null ? const Text('Select Student First') : Text(selectedFeeType == 'bus' ? 'Bus Rider (\$30)' : 'Walking Student (\$20)'),
            ),
            const SizedBox(height: 15),

            // 5. Full Fee Amount 
            TextFormField(
              controller: amountController,
              keyboardType: TextInputType.number,
              readOnly: true, 
              decoration: InputDecoration(
                labelText: 'Total Full Fee Amount (Auto Filled)',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.money),
                hintText: selectedStudentId == null ? 'Select student to see full fee' : null, 
              ),
            ),
            const SizedBox(height: 15),

            // 6. Currency Selection
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Payment Currency', border: OutlineInputBorder(), prefixIcon: Icon(Icons.payments)),
              value: selectedCurrency,
              hint: const Text('Choose Currency'),
              items: const [
                DropdownMenuItem(value: 'USD', child: Text('USD (\$)', style: TextStyle(fontWeight: FontWeight.bold))),
                DropdownMenuItem(value: 'SLSH', child: Text('Somaliland Shilling (SLSH)', style: TextStyle(fontWeight: FontWeight.bold))),
              ],
              onChanged: (String? newValue) {
                setState(() {
                  selectedCurrency = newValue;
                });
              },
            ),
            const SizedBox(height: 15),
            
            // 7. Debt Field
            TextFormField(
              controller: debtController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: isUpdating ? 'Update Debt (Amount Still Owed)' : 'Initial Debt (Amount not paid now)',
                hintText: 'Enter amount the student still owes (e.g., 5). Enter 0 for full payment.',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.credit_card_off),
              ),
            ),
            
            const SizedBox(height: 25),
            
            // SUMMARY CARD 
            Card(
              elevation: 8, 
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: amountPaidNow > 0 
                        ? [Colors.green.shade600, primaryGreen]
                        : [Colors.red.shade600, primaryRed],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                padding: const EdgeInsets.all(20.0), 
                child: Column(
                  children: [
                    _buildSummaryRow('Full Fee:', '\$${fullFeeAmount.toStringAsFixed(2)}', Colors.white70, Colors.white),
                    _buildSummaryRow('Debt/Amaah:', '-\$${debtOwed.toStringAsFixed(2)}', Colors.white70, Colors.redAccent.shade100), 
                    const Divider(color: Colors.white, thickness: 1.5), 
                    _buildSummaryRow(
                      'Amount Paid Now:', 
                      '${selectedCurrency == 'USD' ? '\$' : 'SLSH '}${amountPaidNow.toStringAsFixed(2)}',
                      Colors.white, 
                      Colors.white, 
                      isTotal: true, 
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 50), 

            // Save Button 
            ElevatedButton.icon(
              onPressed: _recordPayment,
              icon: isUpdating ? const Icon(Icons.update) : const Icon(Icons.save),
              label: Text(isUpdating ? 'Update Payment' : 'Record Payment', style: const TextStyle(fontSize: 18)),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryBlue,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 60),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            
            const SizedBox(height: 50), 
          ],
        ),
      ),
    );
  }
}

// ==========================================================
// 5. TEACHER SALARY PROCESS PAGE (Hagaajinta Ciladaha Waaweyn)
// ==========================================================

class ProcessSalaryPage extends StatefulWidget {
  final Map<String, dynamic>? salaryRecordToUpdate;

  const ProcessSalaryPage({super.key, this.salaryRecordToUpdate});

  @override
  State<ProcessSalaryPage> createState() => _ProcessSalaryPageState();
}

class _ProcessSalaryPageState extends State<ProcessSalaryPage> {
  String? selectedTeacherId;
  String? selectedPaymentCurrency;
  DateTime selectedPaymentMonth = DateTime.now();
  
  final TextEditingController grossSalaryController = TextEditingController(); 
  final TextEditingController deductionsController = TextEditingController(); 
  final TextEditingController descriptionController = TextEditingController();
  
  final List<String> paymentCurrencies = ['USD (\$)', 'SLSH']; 
  
  bool get isUpdating => widget.salaryRecordToUpdate != null;

  @override
  void initState() {
    super.initState();
    
    // Dejinta Listeners
    grossSalaryController.addListener(() => setState(() {}));
    deductionsController.addListener(() => setState(() {}));

    if (isUpdating) {
      final record = widget.salaryRecordToUpdate!;
      selectedTeacherId = record['teacher_id'] as String?;
      
      final currency = record['currency'] as String? ?? 'USD';
      selectedPaymentCurrency = currency == 'USD' ? 'USD (\$)' : 'SLSH';
      
      // Hubi in xogta ay tahay num ka hor inta aan loo beddelin string (Xallinta ciladda 'null is not a subtype of num')
      final grossSalary = (record['gross_salary'] as num? ?? 0.0).toString(); 
      final deductions = (record['deductions'] as num? ?? 0.0).toString();

      grossSalaryController.text = grossSalary;
      deductionsController.text = deductions;

      try {
        // Waxaan u qaadanaynaa in record['month'] uu yahay qaabka 'Oct 2025'
        selectedPaymentMonth = DateFormat('MMM yyyy').parse(record['month']);
      } catch (e) {
        selectedPaymentMonth = DateTime.now(); 
      }
      
    } else {
        selectedPaymentCurrency = 'USD (\$)' ;
        deductionsController.text = '0'; // Default deduction
    }
    
    // Qaybtaan waa lagama maarmaan si loo soo dejiyo xogta mushaharka marka la doorto macallinka
    if (selectedTeacherId != null) {
      _updateTeacherSalaryInfo(selectedTeacherId);
    }
  }

  @override
  void dispose() {
    grossSalaryController.dispose();
    deductionsController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  // Halkan ayay dhibaatadii Type Error-ka ahayd ka taagnayd. Waa la xalliyay.
  Map<String, dynamic>? get selectedTeacher {
    if (selectedTeacherId == null) return null;
    return allTeachers.firstWhere(
      (t) => t['id'] == selectedTeacherId,
      // Hubi in Map la soo celiyo haddii la waayo
      orElse: () => <String, dynamic>{}, 
    );
  }

  // Hubi in isUpdating uusan ku darsan xisaabta isPaidThisMonth haddii la update-gareynayo record hore.
  bool get isPaidThisMonth {
    if (isUpdating) return false; // Haddii la update-gareynayo, xaaladdu waa "updating" maaha "isPaid"
    return selectedTeacherId != null && (currentMonthPaymentStatus[selectedTeacherId] ?? false);
  }
  
  bool get isTeacherSelected => selectedTeacher != null && selectedTeacher!.isNotEmpty;
  
  // Hubi in la isticmaalayo double.tryParse si loo hubiyo in number-ku sax yahay
  double get grossSalary => double.tryParse(grossSalaryController.text) ?? 0.0;
  double get deductions => double.tryParse(deductionsController.text) ?? 0.0;
  double get netSalary => grossSalary - deductions;

  String get _formattedMonth => DateFormat.yMMM().format(selectedPaymentMonth);

  Future<void> _selectPaymentMonth(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedPaymentMonth,
      firstDate: DateTime(DateTime.now().year - 1),
      lastDate: DateTime(DateTime.now().year + 1, 12),
      initialDatePickerMode: DatePickerMode.year,
    );

    if (picked != null) {
      setState(() {
        selectedPaymentMonth = DateTime(picked.year, picked.month);
      });
    }
  }
  
  // Shaqadaan waa tan meesha ciladdu ka dhacday.
  void _updateTeacherSalaryInfo(String? teacherId) {
    if (teacherId == null) {
      grossSalaryController.clear();
      deductionsController.text = '0';
      return;
    }
    
    final teacher = allTeachers.firstWhere((t) => t['id'] == teacherId);
    
    if (!isUpdating) {
        // Base Salary-ga wuxuu ku kaydsan yahay String laakiin waa number. Waa in loo parse-gareeyo double.
        // Hubi in teacher['base_salary'] uu yahay String oo aysan null ahayn
        final baseSalaryStr = teacher['base_salary'] as String? ?? '0';
        final baseSalaryValue = double.tryParse(baseSalaryStr) ?? 0.0;
        grossSalaryController.text = baseSalaryValue.toStringAsFixed(0); 
    }
    
    // Xisaabinta Deductions-ka dhabta ah ee shaqaynaya
    if (!isUpdating) {
        final totalDeduction = teacherDeductions
            .where((d) => d['teacher_id'] == teacherId && d['status'] == 'Active')
            // Hubi in amount-ku yahay num ka hor inta aan la isticmaalin toDouble
            .fold<double>(0.0, (sum, item) => sum + (item['amount'] as num? ?? 0).toDouble());
            
        deductionsController.text = totalDeduction.toStringAsFixed(0); // U qaado int-ka ugu dhow
    }
  }


  void _processPayment() {
    if (!isTeacherSelected || selectedPaymentCurrency == null || grossSalary <= 0) {
      showCustomSnackbar(context, "Fadlan dooro Macallinka, Lacagta Mushaharka, iyo Habka Lacag Bixinta.", isError: true);
      return;
    }

    if (isPaidThisMonth && !isUpdating) {
      showCustomSnackbar(context, "${selectedTeacher!['name']} mar hore ayaa mushahar la siiyay bishaan!", isError: true);
      return;
    }

    _showConfirmationDialog(context);
  }

  void _finalizePayment() {
    final teacher = selectedTeacher!;
    
    // U laabo int si uu u waafaqo qaabka salaryHistoryExample
    final grossSalInt = grossSalary.toInt();
    final deductionsInt = deductions.toInt();
    final netSalInt = netSalary.toInt();

    final newRecord = {
      'date': DateFormat('yyyy-MM-dd').format(DateTime.now()),
      'teacher_id': selectedTeacherId!,
      'name': teacher['name']!,
      'month': _formattedMonth,
      'gross_salary': grossSalInt, 
      'deductions': deductionsInt, 
      'net_salary': netSalInt,
      'currency': selectedPaymentCurrency!.split(' ')[0], 
    };

    if (isUpdating) {
      final originalRecord = widget.salaryRecordToUpdate!;
      // Traverse-ka xogta si loo helo meesha record-ku ku yaal.
      final index = salaryHistoryExample.indexWhere((r) => 
        r['date'] == originalRecord['date'] && r['teacher_id'] == originalRecord['teacher_id'] && r['month'] == originalRecord['month']
      );
      
      if (index != -1) {
        salaryHistoryExample[index] = newRecord;
        _showSuccessDialog(context, isUpdate: true);
        // Waxaad u baahan tahay inaad dib ugu celiso SalaryHistoryPage si uu u cusboonaysiiyo xogta
        Navigator.of(context).pop(true); 
        return; 
      }
    }
    
    setState(() {
      currentMonthPaymentStatus[selectedTeacherId!] = true;
    });
    salaryHistoryExample.add(newRecord);
    _showSuccessDialog(context);
    
    // Nadiifi form-ka kadib xareyn guulaysatay
    if(!isUpdating) {
      selectedTeacherId = null;
      grossSalaryController.clear();
      deductionsController.text = '0';
      descriptionController.clear();
      selectedPaymentMonth = DateTime.now();
    }
  }

  
  Widget _buildInfoRow(String label, String value, {Color valueColor = Colors.black}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Flexible(
            child: Text(value, 
              style: TextStyle(fontWeight: FontWeight.w600, color: valueColor),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }


  void _showConfirmationDialog(BuildContext context) {
    final teacher = selectedTeacher!; 
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: Row(
            children: [
              Icon(isUpdating ? Icons.update : Icons.payment, color: primaryBlue),
              const SizedBox(width: 10),
              Flexible( 
                child: Text(isUpdating ? "Confirm Salary Update" : "Confirm Salary Payment", 
                   style: const TextStyle(fontSize: 18)
                ), 
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Macallin: ${teacher['name']}", style: const TextStyle(fontWeight: FontWeight.bold)),
              const Divider(),
              _buildInfoRow('Gross Salary:', '\$${grossSalary.toStringAsFixed(2)}'), 
              _buildInfoRow('Deductions:', '-\$${deductions.toStringAsFixed(2)}', valueColor: primaryRed),
              const Divider(),
              _buildInfoRow('Net Salary:', '\$${netSalary.toStringAsFixed(2)}', valueColor: primaryGreen),
              _buildInfoRow('Currency:', selectedPaymentCurrency!), 
              _buildInfoRow('For Month:', _formattedMonth),
              if (descriptionController.text.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 10.0),
                  child: Text("Message: ${descriptionController.text}", style: TextStyle(fontStyle: FontStyle.italic, color: primaryGreen)),
                ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel', style: TextStyle(color: primaryRed)),
              onPressed: () => Navigator.of(context).pop(),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: primaryBlue, foregroundColor: Colors.white),
              onPressed: () {
                Navigator.of(context).pop();
                _finalizePayment();
              },
              child: Text(isUpdating ? 'Confirm & Update' : 'Confirm & Pay'),
            ),
          ],
        );
      },
    );
  }

  void _showSuccessDialog(BuildContext context, {bool isUpdate = false}) {
    final teacher = selectedTeacher!;
    
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(isUpdate ? Icons.check_circle : Icons.celebration, color: isUpdate ? primaryGreen : Colors.amber, size: 60),
                const SizedBox(height: 15),
                Text(isUpdate ? "Record Updated!" : "Payment Successful!", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: primaryGreen)),
                const SizedBox(height: 10),
                Text(isUpdate ? "The salary record for $_formattedMonth has been updated." : "Salary for $_formattedMonth has been paid to ${teacher['name']}.", textAlign: TextAlign.center),
                const SizedBox(height: 25),
                if (descriptionController.text.isNotEmpty)
                   Padding(
                     padding: const EdgeInsets.only(bottom: 20.0),
                     child: Card(
                       color: Colors.lightGreen.shade50,
                       elevation: 0,
                       child: Padding(
                         padding: const EdgeInsets.all(10.0),
                         child: Text(descriptionController.text, style: TextStyle(fontStyle: FontStyle.italic, color: primaryGreen)),
                       ),
                     ),
                   ),
                ElevatedButton(
                  onPressed: () {
                     Navigator.of(context).pop();
                     // Si loo celiyo bogga hore haddii aan la update-gareynin
                     if (!isUpdating) {
                       Navigator.of(context).pop(); 
                     }
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: primaryGreen, foregroundColor: Colors.white),
                  child: const Text("Done"),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Hubi in base_salary uu yahay string oo si sax ah loo soo bandhigo
    final String teacherBaseSalary = isTeacherSelected ? (selectedTeacher!['base_salary'] as String? ?? 'N/A') : 'N/A';
    
    return buildPageScaffold(
      context: context,
      title: isUpdating ? "Update Salary Record ✏️" : "Process Salary 💳",
      color: primaryBlue,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Select Payment Details', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: primaryBlue)),
            const Divider(),
            const SizedBox(height: 10),

            // 1. Select Teacher
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Select Teacher', border: OutlineInputBorder(), prefixIcon: Icon(Icons.person)),
              value: selectedTeacherId,
              hint: const Text('Choose Teacher Name'),
              items: allTeachers.map((Map<String, dynamic> teacher) {
                return DropdownMenuItem<String>(value: teacher['id'] as String?, child: Text(teacher['name']!));
              }).toList(),
              // Jooji isbeddelka haddii la update-gareynayo
              onChanged: isUpdating ? null : (String? newValue) { 
                setState(() {
                  selectedTeacherId = newValue;
                  _updateTeacherSalaryInfo(newValue);
                });
              },
              // Muuji magaca macallinka marka la update-gareynayo
              disabledHint: isUpdating ? Text(selectedTeacher?['name'] ?? 'N/A') : null, 
            ),
            const SizedBox(height: 15),

            // Base Salary Status Display
            if (isTeacherSelected) 
              Card(
                // Hubi in isUpdating la tixgelinayo
                color: isPaidThisMonth ? primaryGreen.withOpacity(0.05) : primaryRed.withOpacity(0.05),
                elevation: 0,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Default Base Salary:', style: TextStyle(color: Colors.grey)),
                          Text('\$${teacherBaseSalary}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text('Status This Month:', style: TextStyle(color: Colors.grey)),
                          Text(
                            isUpdating ? 'UPDATING RECORD' : (isPaidThisMonth ? 'PAID' : 'PENDING'),
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: isUpdating || isPaidThisMonth ? primaryGreen : primaryRed),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            
            const SizedBox(height: 15),
            
            // 2. Gross Salary Amount
            TextFormField(
              controller: grossSalaryController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Gross Salary Amount (\$)', border: OutlineInputBorder(), prefixIcon: Icon(Icons.money)),
              readOnly: false, // Hadda waa editable
            ),
            
            const SizedBox(height: 15),

            // 3. Deductions Amount
            TextFormField(
              controller: deductionsController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Deductions Amount (\$)', border: OutlineInputBorder(), prefixIcon: Icon(Icons.money_off)),
              readOnly: false, // Hadda waa editable
            ),
            
            const SizedBox(height: 15),

            // 4. Date Picker: Select Payment Month
            InkWell(
              // Jooji doorashada bisha marka la update-gareynayo si aysan xogtu isku khaldamin
              onTap: isUpdating ? null : () => _selectPaymentMonth(context), 
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText: 'Salary For Month', 
                  border: const OutlineInputBorder(), 
                  prefixIcon: const Icon(Icons.calendar_month),
                  // Jooji doorashada bisha marka la update-gareynayo
                  enabled: !isUpdating, 
                ),
                child: Text(_formattedMonth, style: const TextStyle(fontSize: 16)),
              ),
            ),
            
            const SizedBox(height: 15),

            // 5. Payment Currency
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Payment Currency', border: OutlineInputBorder(), prefixIcon: Icon(Icons.payments)),
              value: selectedPaymentCurrency,
              hint: const Text('Choose Currency'),
              items: paymentCurrencies.map((String currency) {
                return DropdownMenuItem<String>(value: currency, child: Text(currency));
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedPaymentCurrency = newValue;
                });
              },
            ),
            
            const SizedBox(height: 15),

            // 6. Optional Description Field
            TextFormField(
              controller: descriptionController,
              decoration: const InputDecoration(
                labelText: 'Optional Message to Teacher (e.g., Thank you note)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.message),
              ),
              maxLines: 2,
            ),
            
            const SizedBox(height: 30),

            // Net Salary Summary Card
            Card(
              elevation: 8, 
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [primaryGreen, primaryGreen],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                padding: const EdgeInsets.all(20.0), 
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('NET SALARY TO PAY:', style: TextStyle(color: Colors.white, fontSize: 18)),
                    Text(
                      '${selectedPaymentCurrency == 'USD (\$)' ? '\$' : 'SLSH '}${netSalary.toStringAsFixed(2)}',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 25),

            // Process Button
            ElevatedButton.icon(
              onPressed: _processPayment,
              icon: Icon(isUpdating ? Icons.update : Icons.paid),
              label: Text(isUpdating ? 'Update Salary Record' : 'Process Salary Now', style: const TextStyle(fontSize: 18)),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryBlue,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 60),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================================
// 6. FEE REPORT PAGE (No Change)
// ==========================================================

class FeeReportPage extends StatefulWidget {
  const FeeReportPage({super.key});

  @override
  State<FeeReportPage> createState() => _FeeReportPageState();
}

class _FeeReportPageState extends State<FeeReportPage> {
  String? selectedClassFilter;
 
  List<Map<String, dynamic>> get _filteredTransactions {
    return feeTransactionsExample.where((transaction) {
      final matchesClass = selectedClassFilter == null || transaction['class'] == selectedClassFilter;
      return matchesClass;
    }).toList();
  }

  // Hubi in item-ku yahay num ka hor inta aan la isticmaalin toDouble
  double get totalCollected => _filteredTransactions.fold(0.0, (sum, item) => sum + (item['amount_paid'] as num? ?? 0).toDouble());
  double get totalDebtOwed => _filteredTransactions.fold(0.0, (sum, item) => sum + (item['debt_owed'] as num? ?? 0).toDouble());

  void _navigateToUpdatePage(Map<String, dynamic> transaction) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RecordFeePaymentPage(studentToUpdate: transaction),
      ),
    ).then((_) {
      setState(() {}); 
    });
  }
  
  // Helper for Report Stats
  Widget _buildStatColumn(String title, String value, Color textColor, Color valueColor) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: valueColor)),
        Text(title, style: TextStyle(fontSize: 12, color: textColor.withOpacity(0.8))),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return buildPageScaffold(
      context: context,
      title: "Fee Payment Report 📊",
      color: primaryBlue,
      body: SingleChildScrollView( 
        child: Column(
          children: [
            // Filter Section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(labelText: 'Class Filter', border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)))),
                    value: selectedClassFilter,
                    items: [
                      const DropdownMenuItem(value: null, child: Text('All Classes')),
                      ...classData.keys.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                    ],
                    onChanged: (val) => setState(() => selectedClassFilter = val),
                  ),
                  
                  const SizedBox(height: 10),
                  
                  // Summary/Dashboard Card
                  Card(
                    elevation: 8, 
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    color: primaryBlue.withOpacity(0.95), 
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 15.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildStatColumn('Collected', '\$${totalCollected.toStringAsFixed(2)}', Colors.white, Colors.greenAccent),
                          _buildStatColumn('Debt Owed', '\$${totalDebtOwed.toStringAsFixed(2)}', Colors.white, Colors.redAccent),
                          _buildStatColumn('Total Trans', _filteredTransactions.length.toString(), Colors.white, Colors.white),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Report List 
            _filteredTransactions.isEmpty
                ? const Center(child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: Text("No transactions found for this selection.", style: TextStyle(color: Colors.grey)),
                  ))
                : ListView.builder(
                    shrinkWrap: true, 
                    physics: const NeverScrollableScrollPhysics(), 
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    itemCount: _filteredTransactions.length,
                    itemBuilder: (context, index) {
                      final transaction = _filteredTransactions[index];
                      // Hubi inuu yahay num ka hor inta aan la isticmaalin toDouble
                      final debtOwed = (transaction['debt_owed'] as num? ?? 0).toDouble(); 
                      final fullFee = (transaction['full_fee'] as num? ?? 0).toDouble();
                      final amountPaid = (transaction['amount_paid'] as num? ?? 0).toDouble();
                      
                      final Color statusColor = debtOwed > 0 ? primaryRed : primaryGreen;
                      
                      return Card(
                        elevation: 2,
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          title: Text('${transaction['name']} (${transaction['class']})', style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text('Full Fee: \$${fullFee.toStringAsFixed(2)} | Paid: \$${amountPaid.toStringAsFixed(2)}'),
                          
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  if (debtOwed > 0)
                                    Text('DEBT: \$${debtOwed.toStringAsFixed(2)}', style: TextStyle(fontWeight: FontWeight.bold, color: primaryRed, fontSize: 16))
                                  else
                                    const Text('PAID FULL', style: TextStyle(fontWeight: FontWeight.bold, color: primaryGreen, fontSize: 16)),
                                  
                                  Text('Month: ${transaction['month'] ?? 'N/A'}', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                                ],
                              ),
                              const SizedBox(width: 8),
                              
                              InkWell(
                                onTap: () => _navigateToUpdatePage(transaction),
                                child: CircleAvatar(
                                  radius: 18,
                                  backgroundColor: statusColor.withOpacity(0.15),
                                  child: Icon(
                                    Icons.edit_note, 
                                    color: statusColor, 
                                    size: 20,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          
                          onTap: () => _navigateToUpdatePage(transaction),
                        ),
                      );
                    },
                  ),
            
            const SizedBox(height: 50), 
          ],
        ),
      ),
    );
  }
}

// ==========================================================
// 7. PENDING PAYMENTS PAGE (No Change)
// ==========================================================
class PendingFeesPage extends StatefulWidget {
  const PendingFeesPage({super.key});

  @override
  State<PendingFeesPage> createState() => _PendingFeesPageState();
}

class _PendingFeesPageState extends State<PendingFeesPage> {
  String? selectedClassFilter;
  
  List<Map<String, dynamic>> get _filteredPendingList {
    final debtStudents = feeTransactionsExample.where((transaction) {
      final debtOwed = (transaction['debt_owed'] as num? ?? 0).toDouble();
      final matchesClass = selectedClassFilter == null || transaction['class'] == selectedClassFilter;

      return debtOwed > 0 && matchesClass;
    }).toList();
    
    return debtStudents;
  }

  double get totalPendingAmount => _filteredPendingList.fold(0.0, (sum, item) => sum + ((item['debt_owed'] as num?) ?? 0).toDouble());

  @override
  Widget build(BuildContext context) {
    return buildPageScaffold(
      context: context,
      title: "Pending Fees 🚨",
      color: primaryRed,
      body: SingleChildScrollView( 
        child: Column(
          children: [
            // Filter & Summary Section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(labelText: 'Filter by Class', border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10))), prefixIcon: Icon(Icons.class_, color: primaryRed)),
                    value: selectedClassFilter,
                    items: [
                      const DropdownMenuItem(value: null, child: Text('All Classes')),
                      ...classData.keys.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                    ],
                    onChanged: (val) => setState(() => selectedClassFilter = val),
                  ),
                  const SizedBox(height: 15),
                  // Pending Summary Card
                  Card(
                    elevation: 6,
                    color: primaryRed.withOpacity(0.9),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total Pending Amount:', style: TextStyle(color: Colors.white, fontSize: 16)),
                          Text('\$${totalPendingAmount.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Pending List 
            _filteredPendingList.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(50.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.check_circle_outline, size: 80, color: primaryGreen),
                          const SizedBox(height: 10),
                          const Text('All selected fees are fully paid (Zero debt)!', style: TextStyle(fontSize: 18, color: Colors.grey)),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    itemCount: _filteredPendingList.length,
                    itemBuilder: (context, index) {
                      final student = _filteredPendingList[index];
                      // Hubi inuu yahay num ka hor inta aan la isticmaalin toDouble
                      final debtAmount = (student['debt_owed'] as num).toDouble();
                      
                      return Card(
                        elevation: 2,
                        margin: const EdgeInsets.only(bottom: 10),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: const BorderSide(color: primaryRed, width: 1.5)),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: primaryRed.withOpacity(0.1),
                            child: const Icon(Icons.warning, color: primaryRed),
                          ),
                          title: Text(student['name']),
                          subtitle: Text('Class: ${student['class']} | For: ${student['month']}'),
                          trailing: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('-\$${debtAmount.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold, color: primaryRed, fontSize: 16)),
                              const Text('DEBT REMAINING', style: TextStyle(color: Colors.grey, fontSize: 12)),
                            ],
                          ),
                          onTap: () {
                            _navigateToUpdatePage(student);
                          },
                        ),
                      );
                    },
                  ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
  
  void _navigateToUpdatePage(Map<String, dynamic> transaction) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RecordFeePaymentPage(studentToUpdate: transaction),
      ),
    ).then((_) {
      setState(() {}); 
    });
  }
}

// ==========================================================
// 8. SALARY HISTORY PAGE (Hubinta Toosinta Edit-ka)
// ==========================================================
class SalaryHistoryPage extends StatefulWidget {
  const SalaryHistoryPage({super.key});

  @override
  State<SalaryHistoryPage> createState() => _SalaryHistoryPageState();
}

class _SalaryHistoryPageState extends State<SalaryHistoryPage> {
  String? selectedTeacherId;
  
  List<Map<String, dynamic>> get _filteredHistory {
    if (selectedTeacherId == null) {
      return salaryHistoryExample;
    }
    return salaryHistoryExample.where((h) => h['teacher_id'] == selectedTeacherId).toList();
  }

  void _editSalaryRecord(Map<String, dynamic> record) {
    // Tani waa shaqada hubisa in si sax ah loo aado bogga ProcessSalaryPage oo wadata xogta record-ka.
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProcessSalaryPage(salaryRecordToUpdate: record),
      ),
    ).then((didUpdate) {
      // Dib u soo deji bogga marka la soo laabto si xogta loo cusboonaysiiyo
      if (didUpdate == true) {
        setState(() {}); 
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return buildPageScaffold(
      context: context,
      title: "Salary Payment History 📜",
      color: primaryBlue,
      body: Column(
        children: [
          // Filter Section
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Filter by Teacher', border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10))), prefixIcon: Icon(Icons.person, color: primaryBlue)),
              value: selectedTeacherId,
              items: [
                const DropdownMenuItem(value: null, child: Text('All Teachers')),
                ...allTeachers.map((t) => DropdownMenuItem<String>(value: t['id'] as String?, child: Text(t['name']!))).toList(),
              ],
              onChanged: (val) => setState(() => selectedTeacherId = val),
            ),
          ),
          
          Expanded(
            child: _filteredHistory.isEmpty
                ? const Center(child: Text("No salary records found.", style: TextStyle(color: Colors.grey)))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    itemCount: _filteredHistory.length,
                    itemBuilder: (context, index) {
                      final record = _filteredHistory[index];
                      // Hubi inuu yahay num ka hor inta aan la isticmaalin toDouble
                      final netSalary = (record['net_salary'] as num? ?? 0).toDouble();
                      final deductions = (record['deductions'] as num? ?? 0).toDouble();

                      return Card(
                        elevation: 2,
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: Icon(Icons.history, color: primaryBlue),
                          title: Text(record['name']),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Paid For: ${record['month']} (${record['date']})'),
                              if (deductions > 0)
                                Text('Deducted: -\$${deductions.toStringAsFixed(2)}', style: TextStyle(color: primaryRed, fontSize: 13)),
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text('\$${netSalary.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold, color: primaryGreen, fontSize: 16)),
                                  const Text('NET PAID', style: TextStyle(color: Colors.grey, fontSize: 12)),
                                ],
                              ),
                              // Edit Icon-ka wuxuu toos u geynayaa ProcessSalaryPage (Hagaajin la xaqiijiyay)
                              IconButton(
                                icon: const Icon(Icons.edit, color: primaryBlue),
                                onPressed: () => _editSalaryRecord(record),
                              ),
                            ],
                          ),
                          onTap: () => _editSalaryRecord(record), 
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ==========================================================
// 9. MANAGE DEDUCTIONS PAGE (No Change)
// ==========================================================
class ManageDeductionsPage extends StatefulWidget {
  const ManageDeductionsPage({super.key});

  @override
  State<ManageDeductionsPage> createState() => _ManageDeductionsPageState();
}

class _ManageDeductionsPageState extends State<ManageDeductionsPage> {
  final TextEditingController amountController = TextEditingController();
  final TextEditingController typeController = TextEditingController();
  String? selectedTeacherId;
  String? selectedDeductionStatus = 'Active';

  void _addDeduction() {
    if (selectedTeacherId == null || amountController.text.isEmpty || typeController.text.isEmpty) {
      showCustomSnackbar(context, "Fadlan buuxi Macallinka, Nooca Goynta, iyo Lacagta.", isError: true);
      return;
    }

    final teacher = allTeachers.firstWhere((t) => t['id'] == selectedTeacherId);
    
    // Hubi inuu yahay int ama double ka hor inta aan la galin
    final double? amount = double.tryParse(amountController.text);
    if (amount == null || amount <= 0) {
      showCustomSnackbar(context, "Fadlan gali lacag sax ah.", isError: true);
      return;
    }

    teacherDeductions.add({
      'id': 'D${teacherDeductions.length + 1}',
      'teacher_id': selectedTeacherId,
      'name': teacher['name'],
      // U laabo int haddii xogta hore int ahayd
      'amount': amount.toInt(), 
      'type': typeController.text,
      'start_date': DateFormat('yyyy-MM-dd').format(DateTime.now()),
      'status': selectedDeductionStatus,
    });
    
    showCustomSnackbar(context, "Goynta mushaharka ${teacher['name']} waa la diiwaangeliyay.", isError: false);
    
    setState(() {
      selectedTeacherId = null;
      amountController.clear();
      typeController.clear();
      selectedDeductionStatus = 'Active';
    });
  }
  
  void _toggleDeductionStatus(Map<String, dynamic> deduction) {
    setState(() {
      deduction['status'] = deduction['status'] == 'Active' ? 'Inactive' : 'Active';
    });
    showCustomSnackbar(context, "Goynta ${deduction['type']} ee ${deduction['name']} waa la ${deduction['status'] == 'Active' ? 'firfircoonayay' : 'joojiyay'}.", isError: false);
  }
  
  @override
  Widget build(BuildContext context) {
    final activeDeductions = teacherDeductions.where((d) => d['status'] == 'Active').toList();

    return buildPageScaffold(
      context: context,
      title: "Manage Salary Deductions 📉",
      color: primaryBlue,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. ADD NEW DEDUCTION FORM ---
            Text('Add New Deduction', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: primaryBlue)),
            const Divider(),
            
            // Select Teacher
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Select Teacher', border: OutlineInputBorder(), prefixIcon: Icon(Icons.person)),
              value: selectedTeacherId,
              hint: const Text('Choose Teacher Name'),
              items: allTeachers.map((Map<String, dynamic> teacher) {
                return DropdownMenuItem<String>(value: teacher['id'] as String?, child: Text(teacher['name']!));
              }).toList(),
              onChanged: (String? newValue) {
                setState(() => selectedTeacherId = newValue);
              },
            ),
            const SizedBox(height: 15),
            
            // Deduction Type
            TextFormField(
              controller: typeController,
              decoration: const InputDecoration(labelText: 'Deduction Type (e.g., Loan, Tax, Fine)', border: OutlineInputBorder(), prefixIcon: Icon(Icons.category)),
            ),
            const SizedBox(height: 15),
            
            // Amount
            TextFormField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Amount to Deduct (\$)', border: OutlineInputBorder(), prefixIcon: Icon(Icons.money_off)),
            ),
            const SizedBox(height: 15),

            // Status 
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Status', border: OutlineInputBorder(), prefixIcon: Icon(Icons.toggle_on)),
              value: selectedDeductionStatus,
              items: const [
                DropdownMenuItem(value: 'Active', child: Text('Active (Deduct every month)')),
                DropdownMenuItem(value: 'Inactive', child: Text('Inactive (Stop deducting)')),
              ],
              onChanged: (String? newValue) {
                setState(() => selectedDeductionStatus = newValue);
              },
            ),
            const SizedBox(height: 25),

            ElevatedButton.icon(
              onPressed: _addDeduction,
              icon: const Icon(Icons.add_circle_outline),
              label: const Text('Add Deduction', style: TextStyle(fontSize: 18)),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryRed,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),

            const SizedBox(height: 30),
            
            // --- 2. ACTIVE DEDUCTIONS LIST ---
            Text('Active Monthly Deductions (${activeDeductions.length})', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: primaryBlue)),
            const Divider(),
            
            activeDeductions.isEmpty
                ? const Center(child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: Text("No active deductions found.", style: TextStyle(color: Colors.grey)),
                  ))
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: activeDeductions.length,
                    itemBuilder: (context, index) {
                      final deduction = activeDeductions[index];
                      // Hubi inuu yahay num ka hor inta aan la isticmaalin toDouble
                      final amount = (deduction['amount'] as num? ?? 0).toDouble();
                      
                      return Card(
                        elevation: 1,
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: primaryRed.withOpacity(0.1),
                            child: const Icon(Icons.money_off, color: primaryRed),
                          ),
                          title: Text(deduction['name']),
                          
                          subtitle: Text(
                            'Type: ${deduction['type']} | Since: ${deduction['start_date']}', 
                            maxLines: 1, 
                            overflow: TextOverflow.ellipsis,
                          ),
                          
                          trailing: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '-\$${amount.toStringAsFixed(2)}', 
                                style: const TextStyle(fontWeight: FontWeight.bold, color: primaryRed, fontSize: 16),
                              ),
                              TextButton(
                                onPressed: () => _toggleDeductionStatus(deduction),
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: const Size(50, 20),
                                ),
                                child: const Text('STOP', style: TextStyle(color: primaryRed, fontSize: 12, fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                          
                          tileColor: Colors.red.shade50,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                          visualDensity: VisualDensity.comfortable, 
                          
                        ),
                      );
                    },
                  ),
            
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}

// ==========================================================
// 10. MAIN APP (No changes)
// ==========================================================
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'School Finance App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Hubi in primaryGreen uu yahay MaterialColor
        primarySwatch: primaryGreen as MaterialColor, 
        visualDensity: VisualDensity.adaptivePlatformDensity,
        fontFamily: 'Roboto',
      ),
      home: const FinancePage(),
    );
  }
}