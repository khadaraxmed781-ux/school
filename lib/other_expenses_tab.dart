import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// --------------------------------------------------------------------------
// MOCK DATA (XOGTA QAYBAHA KALA DUWAN)
// --------------------------------------------------------------------------
List<Map<String, dynamic>> expenseHistory = [
  {'id': 'E1', 'category': 'Transport', 'amount': 120.0, 'date': '2025-11-02', 'currency': 'USD', 'description': 'Bus for students'},
  {'id': 'E2', 'category': 'Electricity Bill', 'amount': 75.0, 'date': '2025-11-05', 'currency': 'USD', 'description': 'Office power usage'},
  {'id': 'E3', 'category': 'Water Bill', 'amount': 30.0, 'date': '2025-11-07', 'currency': 'USD', 'description': 'Monthly water fee'},
  {'id': 'E4', 'category': 'Repair', 'amount': 220.0, 'date': '2025-10-22', 'currency': 'USD', 'description': 'Classroom chairs repaired'},
];

List<String> expenseCategories = const [
  'Rent', 'Utilities', 'Transport', 'Supplies', 'Repairs', 'Electricity Bill', 'Water Bill', 'Miscellaneous',
];

// Biilasha Sugan (Pending Bills Mock Data)
List<Map<String, dynamic>> pendingBills = [
  {
    'id': 'P1',
    'vendor': 'Local Telecom Co.',
    'amount': 55.0,
    'due_date': '2025-12-18', // Taariikh Mustaqbal
    'currency': 'USD',
    'category': 'Utilities',
    'status': 'Pending',
  },
  {
    'id': 'P2',
    'vendor': 'Stationery Supplier',
    'amount': 150.0,
    'due_date': '2025-11-30',
    'currency': 'USD',
    'category': 'Supplies',
    'status': 'Pending',
  },
  {
    'id': 'P3',
    'vendor': 'Rental Agency',
    'amount': 1200.0,
    'due_date': '2025-12-01',
    'currency': 'USD',
    'category': 'Rent',
    'status': 'Pending',
  },
];

// --------------------------------------------------------------------------
// MAIN APP STRUCTURE
// --------------------------------------------------------------------------
void main() {
  runApp(const ExpenseTrackerApp());
}

class ExpenseTrackerApp extends StatelessWidget {
  const ExpenseTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'School Expenses',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: true,
      ),
      home: const Scaffold(
        appBar: null, // Cinwaanka custom-ka ah wuxuu ku jiraa OtherExpensesTab
        body: OtherExpensesTab(),
      ),
    );
  }
}

// --------------------------------------------------------------------------
// 1️⃣ OTHER EXPENSES TAB (Bogga Hore)
// --------------------------------------------------------------------------
class OtherExpensesTab extends StatefulWidget {
  const OtherExpensesTab({super.key});

  @override
  State<OtherExpensesTab> createState() => _OtherExpensesTabState();
}

class _OtherExpensesTabState extends State<OtherExpensesTab> {
  // Wadarta Kharashka Bisha Hadda
  double get totalExpensesThisMonth {
    final now = DateTime.now();
    final currentMonth = DateFormat('yyyy-MM').format(DateTime(now.year, now.month));

    return expenseHistory
        .where((expense) {
          try {
            final expenseDate = DateTime.parse(expense['date']);
            return DateFormat('yyyy-MM').format(expenseDate) == currentMonth;
          } catch (_) {
            return false;
          }
        })
        .fold(0.0, (sum, e) => sum + (e['amount'] as num).toDouble());
  }

  // Wadarta Lacagta Sugan (Pending)
  double get totalPendingAmount =>
      pendingBills.fold(0.0, (sum, bill) => sum + (bill['amount'] as num).toDouble());


  void _navigateToRecordExpense(Map<String, dynamic>? expense) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => RecordExpensePage(expenseToUpdate: expense)),
    ).then((_) => setState(() {}));
  }

  void _navigateToReport() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ExpenseReportPage()),
    ).then((_) => setState(() {}));
  }
  
  void _navigateToPendingBills() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const PendingBillsPage()),
    ).then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final orange = Colors.orange.shade700;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Other Expenses Dashboard", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87)),
          const SizedBox(height: 10),

          // ==== Summary Card (Isku Dhafka Paid & Pending) ====
          Card(
            color: orange,
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 0),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text("\$${totalExpensesThisMonth.toStringAsFixed(2)}",
                          style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                      const Text("Paid This Month", style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                  Container(width: 1, height: 40, color: Colors.white54),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text("\$${totalPendingAmount.toStringAsFixed(2)}",
                          style: const TextStyle(color: Colors.yellow, fontSize: 20, fontWeight: FontWeight.bold)),
                      const Text("Total Pending", style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                ],
              ),
            ),
          ),


          const SizedBox(height: 20),

          // ==== Actions ====
          Text("Expense Management Actions",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: orange)),
          const Divider(),

          // 1. Record New Expense (Waa meeshiisa)
          buildActionTile(
            context,
            title: "Record New Expense",
            subtitle: "Add a new expense record (Payment Completed).",
            icon: Icons.add_circle_outline,
            iconColor: orange,
            onTap: () => _navigateToRecordExpense(null),
          ),
          
          // 2. View Report (Hadda waa kan labaad, sidii aad codsatay)
          buildActionTile(
            context,
            title: "View Combined Expense Report",
            subtitle: "Analyze all Paid and Pending transactions by category.",
            icon: Icons.bar_chart,
            iconColor: orange,
            onTap: _navigateToReport,
          ),

          // 3. Pending Bills (Hadda waa kan hoose)
          buildActionTile(
            context,
            title: "Pending Bills (${pendingBills.length})",
            subtitle: "View, manage, and pay unpaid bills (e.g., Rent, Utilities).",
            icon: Icons.pending_actions,
            iconColor: Colors.red.shade600, 
            onTap: _navigateToPendingBills,
          ),

          const SizedBox(height: 25),

          // ==== Latest Paid Expenses (Waa la Bixiyay) ====
          Text("Recent Paid Expenses",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green.shade700)),
          const Divider(),

          if (expenseHistory.isEmpty) 
            const Center(child: Padding(
              padding: EdgeInsets.all(20.0),
              child: Text("No paid records found yet."),
            ))
          else
            ...expenseHistory.take(3).map((e) {
              final amount = (e['amount'] as num).toDouble();
              return Card(
                elevation: 2,
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: orange.withOpacity(0.1),
                    child: const Icon(Icons.receipt, color: Colors.orange),
                  ),
                  title: Text(e['category'], style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${e['date']} | ${e['description']}'),
                  trailing: Text(
                    '-\$${amount.toStringAsFixed(2)}',
                    style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w600),
                  ),
                  onTap: () => _navigateToRecordExpense(e),
                ),
              );
            }),

          if (expenseHistory.length > 3)
            TextButton(
              onPressed: _navigateToReport,
              child: Text(
                "View All ${expenseHistory.length} Paid Records >",
                style: TextStyle(color: orange),
              ),
            ),
        ],
      ),
    );
  }
}

// --------------------------------------------------------------------------
// 2️⃣ RECORD EXPENSE PAGE
// --------------------------------------------------------------------------
class RecordExpensePage extends StatefulWidget {
  final Map<String, dynamic>? expenseToUpdate;
  const RecordExpensePage({super.key, this.expenseToUpdate});

  @override
  State<RecordExpensePage> createState() => _RecordExpensePageState();
}

class _RecordExpensePageState extends State<RecordExpensePage> {
  String? selectedCategory;
  DateTime selectedDate = DateTime.now();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController descController = TextEditingController();

  bool get isEditing => widget.expenseToUpdate != null;

  @override
  void initState() {
    super.initState();
    if (isEditing) {
      final e = widget.expenseToUpdate!;
      selectedCategory = e['category'] as String?;
      try {
        selectedDate = DateTime.parse(e['date'] as String);
      } catch (_) {
        selectedDate = DateTime.now();
      }
      amountController.text = e['amount']?.toString() ?? '';
      descController.text = e['description'] as String? ?? '';
    }
  }
  
  @override
  void dispose() {
    amountController.dispose();
    descController.dispose();
    super.dispose();
  }


  void _save() {
    if (selectedCategory == null || amountController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please fill all required fields")));
      return;
    }

    final amount = double.tryParse(amountController.text) ?? 0;
    if (amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Amount must be greater than zero")));
      return;
    }

    final data = {
      'id': isEditing ? widget.expenseToUpdate!['id'] : 'E${DateTime.now().millisecondsSinceEpoch}',
      'category': selectedCategory!,
      'amount': amount,
      'date': DateFormat('yyyy-MM-dd').format(selectedDate),
      'description': descController.text.trim(),
      'currency': 'USD',
    };

    if (isEditing) {
      final index = expenseHistory.indexWhere((e) => e['id'] == widget.expenseToUpdate!['id']);
      if (index != -1) expenseHistory[index] = data;
    } else {
      expenseHistory.insert(0, data);
    }

    Navigator.pop(context);
  }

  void _delete() {
    if (!isEditing) return;
    expenseHistory.removeWhere((e) => e['id'] == widget.expenseToUpdate!['id']);
    Navigator.pop(context);
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2023),
      lastDate: DateTime(2026),
    );
    if (picked != null) setState(() => selectedDate = picked);
  }

  @override
  Widget build(BuildContext context) {
    final orange = Colors.orange.shade700;

    return buildPageScaffold(
      context: context,
      title: isEditing ? "Update Expense" : "Record New Expense",
      color: orange,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(labelText: 'Expense Category', border: OutlineInputBorder()),
            value: selectedCategory,
            items: expenseCategories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
            onChanged: (v) => setState(() => selectedCategory = v),
          ),
          const SizedBox(height: 15),
          TextField(
            controller: amountController,
            decoration: const InputDecoration(labelText: 'Amount (\$)', border: OutlineInputBorder()),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ),
          const SizedBox(height: 15),
          InkWell(
            onTap: _pickDate,
            child: InputDecorator(
              decoration: const InputDecoration(labelText: 'Date', border: OutlineInputBorder()),
              child: Text(DateFormat('yyyy-MM-dd').format(selectedDate)),
            ),
          ),
          const SizedBox(height: 15),
          TextField(
            controller: descController,
            decoration: const InputDecoration(labelText: 'Description (optional)', border: OutlineInputBorder()),
            maxLines: 3,
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: _save,
            icon: const Icon(Icons.save, color: Colors.white),
            label: Text(isEditing ? 'Update Expense' : 'Save Expense', style: const TextStyle(color: Colors.white)),
            style: ElevatedButton.styleFrom(backgroundColor: orange, minimumSize: const Size(double.infinity, 50)),
          ),
          if (isEditing) ...[
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: () => showDeleteConfirmation(context, _delete),
              icon: const Icon(Icons.delete_forever, color: Colors.white),
              label: const Text('Delete Expense', style: TextStyle(color: Colors.white)),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red, minimumSize: const Size(double.infinity, 50)),
            ),
          ]
        ]),
      ),
    );
  }
}

// --------------------------------------------------------------------------
// 3️⃣ EXPENSE REPORT PAGE (Wuxuu isku-daraa Paid & Pending)
// --------------------------------------------------------------------------
class ExpenseReportPage extends StatefulWidget {
  const ExpenseReportPage({super.key});

  @override
  State<ExpenseReportPage> createState() => _ExpenseReportPageState();
}

class _ExpenseReportPageState extends State<ExpenseReportPage> {
  String? selectedCategory;

  // Isku-darka Paid Expenses iyo Pending Bills, iyo kala soocista Category-ga
  List<Map<String, dynamic>> get filteredTransactions {
    // 1. Isku-darka wax-kala-iibsiga
    final allTransactions = [
      ...expenseHistory.map((e) => {...e, 'status': 'Paid', 'sort_date': e['date'] as String}),
      ...pendingBills.map((e) => {...e, 'status': 'Pending', 'sort_date': e['due_date'] as String, 'description': e['vendor']}),
    ];

    // 2. Kala soocida Category-ga
    final categorizedTransactions = allTransactions.where((t) {
      if (selectedCategory == null) return true;
      return t['category'] == selectedCategory;
    }).toList();

    // 3. Kala hormarinta Taariikhda (ugu dambaysa/ugu dhow horaysa)
    categorizedTransactions.sort((a, b) => (b['sort_date'] as String).compareTo(a['sort_date'] as String));
    
    return categorizedTransactions;
  }

  // Wadarta lacagta la bixiyay ee ku jirta filter-ka hadda
  double get totalPaidInFilter {
    return filteredTransactions
        .where((t) => t['status'] == 'Paid')
        .fold(0.0, (sum, t) => sum + (t['amount'] as num).toDouble());
  }
  
  // Wadarta lacagta sugan (pending) ee ku jirta filter-ka hadda
  double get totalPendingInFilter {
    return filteredTransactions
        .where((t) => t['status'] == 'Pending')
        .fold(0.0, (sum, t) => sum + (t['amount'] as num).toDouble());
  }

  @override
  Widget build(BuildContext context) {
    final orange = Colors.orange.shade700;
    final transactions = filteredTransactions;

    return buildPageScaffold(
      context: context,
      title: "Expense & Bill Report",
      color: orange,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Filter by Category', border: OutlineInputBorder()),
              value: selectedCategory,
              items: [
                const DropdownMenuItem(value: null, child: Text('All Categories')),
                ...expenseCategories.map((c) => DropdownMenuItem(value: c, child: Text(c)))
              ],
              onChanged: (v) => setState(() => selectedCategory = v),
            ),
          ),

          // Summary Card (Wadarta lacagta la bixiyay iyo tan sugan)
          Card(
            color: orange,
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                // Total Paid
                Column(children: [
                  Text("\$${totalPaidInFilter.toStringAsFixed(2)}",
                      style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  const Text("Total Paid", style: TextStyle(color: Colors.white70)),
                ]),
                // Total Pending
                Column(children: [
                  Text("\$${totalPendingInFilter.toStringAsFixed(2)}",
                      style: const TextStyle(color: Colors.yellow, fontSize: 20, fontWeight: FontWeight.bold)),
                  const Text("Total Pending", style: TextStyle(color: Colors.white70)),
                ]),
                // Total Records
                Column(children: [
                  Text(transactions.length.toString(),
                      style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  const Text("Records", style: TextStyle(color: Colors.white70)),
                ]),
              ]),
            ),
          ),

          const SizedBox(height: 10),

          // Transaction List (Paid & Pending)
          Expanded(
            child: transactions.isEmpty
                ? const Center(child: Text("No transactions found for this filter."))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: transactions.length,
                    itemBuilder: (context, i) {
                      final t = transactions[i];
                      final isPending = t['status'] == 'Pending';
                      final displayDate = isPending ? 'Due: ${t['sort_date']}' : 'Paid: ${t['sort_date']}';
                      final displayAmount = (t['amount'] as num).toStringAsFixed(2);
                      
                      return Card(
                        elevation: 2,
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: Icon(
                            isPending ? Icons.pending_actions : Icons.receipt_long, 
                            color: isPending ? Colors.blue.shade700 : orange,
                          ),
                          // Wuxuu muujinayaa Category-ga
                          title: Text(
                            t['category'] as String, 
                            style: const TextStyle(fontWeight: FontWeight.bold)
                          ),
                          // Subtitle wuxuu muujinayaa Taariikhda iyo faahfaahinta
                          subtitle: Text(
                            '$displayDate | ${t['description'] ?? 'No Description'}'
                          ),
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                isPending ? '+\$$displayAmount' : '-\$$displayAmount',
                                style: TextStyle(
                                  color: isPending ? Colors.blue.shade700 : Colors.red, 
                                  fontWeight: FontWeight.bold
                                ),
                              ),
                              Text(
                                t['status'] as String,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: isPending ? Colors.orange.shade700 : Colors.green.shade700
                                ),
                              )
                            ],
                          ),
                          onTap: () {
                            if (!isPending) {
                                // Waxaa la furayaa bogga wax ka beddelka kharashka la bixiyay
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => RecordExpensePage(expenseToUpdate: t)),
                                ).then((_) => setState(() {}));
                            } else {
                                // Waxaa loo dirayaa Pending Bills page
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => const PendingBillsPage()),
                                ).then((_) => setState(() {}));
                            }
                          },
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

// --------------------------------------------------------------------------
// 4️⃣ PENDING BILLS PAGE (Dib u soo celis)
// --------------------------------------------------------------------------
class PendingBillsPage extends StatefulWidget {
  const PendingBillsPage({super.key});

  @override
  State<PendingBillsPage> createState() => _PendingBillsPageState();
}

class _PendingBillsPageState extends State<PendingBillsPage> {
  // Biilasha waxaa lagu kala soocayaa taariikhda ugu dhow
  List<Map<String, dynamic>> get sortedBills {
    final sorted = List<Map<String, dynamic>>.from(pendingBills)
      ..sort((a, b) => (a['due_date'] as String).compareTo(b['due_date'] as String));
    return sorted;
  }

  double get totalPendingAmount =>
      pendingBills.fold(0.0, (sum, bill) => sum + (bill['amount'] as num).toDouble());

  // Shaqada lagu calaamadeynayo biilka in la bixiyay
  void _markAsPaid(Map<String, dynamic> bill) {
    setState(() {
      // 1. Biilka ka saar pendingBills
      pendingBills.removeWhere((b) => b['id'] == bill['id']);
      
      // 2. Ku dar expenseHistory
      expenseHistory.insert(0, {
        'id': 'E${DateTime.now().millisecondsSinceEpoch}',
        'category': bill['category'],
        'amount': bill['amount'],
        'date': DateFormat('yyyy-MM-dd').format(DateTime.now()), // Taariikhda maanta ayaa la bixiyay
        'description': 'Payment for ${bill['vendor']} bill (Due: ${bill['due_date']})',
        'currency': 'USD',
      });
    });
    // Dib u cusboonaysii bogga hore (OtherExpensesTab) kadib markaan xirno kan.
    Navigator.pop(context, true); 
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Bill successfully marked as Paid and recorded as Expense!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final orange = Colors.orange.shade700;

    return buildPageScaffold(
      context: context,
      title: "Pending Bills",
      color: Colors.red.shade700, 
      body: Column(
        children: [
          // Summary Card
          buildSummaryCard(
            title: "Total Pending Amount",
            amount: "\$${totalPendingAmount.toStringAsFixed(2)}",
            icon: Icons.attach_money,
            color: Colors.red.shade700,
            isLight: false,
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text(
              "Total **${sortedBills.length}** bills pending payment. Tap to mark as paid.",
              style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey.shade600),
            ),
          ),
          const Divider(),

          // Bills List
          Expanded(
            child: sortedBills.isEmpty
                ? Center(
                    child: Text(
                      "🎉 No Pending Bills Found! 🎉",
                      style: TextStyle(fontSize: 18, color: orange),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: sortedBills.length,
                    itemBuilder: (context, i) {
                      final bill = sortedBills[i];
                      final due = DateTime.parse(bill['due_date']);
                      final daysRemaining = due.difference(DateTime.now()).inDays + 1;
                      
                      return Card(
                        elevation: 3,
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: daysRemaining <= 3 ? Colors.red.shade100 : Colors.blue.shade100,
                            child: Icon(
                              daysRemaining <= 3 ? Icons.warning_amber : Icons.calendar_month,
                              color: daysRemaining <= 3 ? Colors.red : Colors.blue,
                            ),
                          ),
                          title: Text(
                            // Waxaan isticmaaleynaa Category si aan u waafajino liiska
                            '${bill['category']} (${bill['vendor'] as String})',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            'Due: ${bill['due_date']} (${daysRemaining > 0 ? '$daysRemaining days' : 'Today'})',
                            style: TextStyle(
                              color: daysRemaining <= 3 ? Colors.red : null,
                              fontWeight: daysRemaining <= 3 ? FontWeight.bold : null,
                            ),
                          ),
                          trailing: ElevatedButton(
                            onPressed: () {
                                // Fur dialoogga si aad u xaqiijiso lacag bixinta
                                showDialog(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: const Text("Confirm Payment"),
                                    content: Text(
                                        "Mark bill from **${bill['category']}** for **\$${(bill['amount'] as num).toStringAsFixed(2)}** as paid?"),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: const Text("Cancel"),
                                      ),
                                      ElevatedButton(
                                        onPressed: () {
                                          _markAsPaid(bill);
                                          Navigator.pop(context); // Close dialog
                                        },
                                        style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                                        child: const Text("Mark Paid", style: TextStyle(color: Colors.white)),
                                      ),
                                    ],
                                  ),
                                );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green, 
                              padding: const EdgeInsets.symmetric(horizontal: 10)
                            ),
                            child: const Text('Pay', style: TextStyle(color: Colors.white)),
                          ),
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

// --------------------------------------------------------------------------
// HELPER WIDGETS (Si loo buuxiyo shaqada buildPageScaffold, iwm.)
// --------------------------------------------------------------------------

/// Creates a standard Scaffold for navigation pages.
Widget buildPageScaffold({
  required BuildContext context, 
  required String title, 
  required Color color, 
  required Widget body
}) {
  return Scaffold(
    appBar: AppBar(
      title: Text(title, style: const TextStyle(color: Colors.white)),
      backgroundColor: color,
      iconTheme: const IconThemeData(color: Colors.white),
    ),
    body: body,
  );
}

/// Creates a summary card for displaying totals.
Widget buildSummaryCard({
  required String title, 
  required String amount, 
  required IconData icon, 
  required Color color, 
  bool isLight = false
}) {
  return Card(
    color: color,
    elevation: 4,
    margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
    child: Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          Icon(icon, color: isLight ? color : Colors.white, size: 30),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(color: isLight ? Colors.black87 : Colors.white70)),
              Text(amount, style: TextStyle(color: isLight ? Colors.black : Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    ),
  );
}

/// Creates a standardized tile for navigation/actions.
Widget buildActionTile(
  BuildContext context, 
  {
    required String title, 
    required String subtitle, 
    required IconData icon, 
    required Color iconColor, 
    required VoidCallback onTap
  }
) {
  return Card(
    elevation: 1,
    margin: const EdgeInsets.only(bottom: 8),
    child: ListTile(
      leading: Icon(icon, color: iconColor, size: 30),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    ),
  );
}

/// Displays a confirmation dialog for deletion.
void showDeleteConfirmation(BuildContext context, VoidCallback onDelete) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Confirm Deletion"),
      content: const Text("Are you sure you want to delete this expense record? This action cannot be undone."),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: () {
            onDelete();
            Navigator.pop(context); // Close dialog
          },
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          child: const Text("Delete", style: TextStyle(color: Colors.white)),
        ),
      ],
    ),
  );
}