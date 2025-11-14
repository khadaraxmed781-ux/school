import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // For date formatting
import 'package:schools_app/funds_page.dart';

// Fee types (can add more dynamically)
List<String> feeTypes = ['Basic Salary', 'Bonus', 'Transport'];

class ProcessSalaryPage extends StatefulWidget {
  const ProcessSalaryPage({super.key});

  @override
  State<ProcessSalaryPage> createState() => _ProcessSalaryPageState();
}

class _ProcessSalaryPageState extends State<ProcessSalaryPage> {
  String? _selectedTeacher;
  String? _selectedFeeType;
  String? _selectedCurrency;
  String? _selectedDate;

  final TextEditingController _addFeeController = TextEditingController();
  final TextEditingController _deductionController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  final List<String> _teacherNames =
      allTeachers.map((t) => t['name'] as String).toList();

  // 🗓️ Function to pick date
  Future<void> _pickDate(BuildContext context) async {
    DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  // ➕ Add new fee type
  void _addFeeType() {
    final newFee = _addFeeController.text.trim();
    if (newFee.isNotEmpty) {
      if (!feeTypes.contains(newFee)) {
        setState(() {
          feeTypes.add(newFee);
          _addFeeController.clear();
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Fee "$newFee" added to Fee Type list.')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('This fee type already exists.')),
        );
      }
    }
  }

  @override
  void dispose() {
    _addFeeController.dispose();
    _deductionController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Process Salary Payment"),
        backgroundColor: Colors.amber,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🧑‍🏫 Select Teacher
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'Select Teacher Name',
                border: OutlineInputBorder(),
              ),
              value: _selectedTeacher,
              hint: const Text('Choose a teacher'),
              items: _teacherNames.map((String name) {
                return DropdownMenuItem<String>(
                  value: name,
                  child: Text(name),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedTeacher = value;
                });
              },
            ),
            const SizedBox(height: 20),

            // 💼 Select Fee Type
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'Select Fee Type',
                border: OutlineInputBorder(),
              ),
              value: _selectedFeeType,
              hint: const Text('Choose fee type'),
              items: feeTypes.map((String fee) {
                return DropdownMenuItem<String>(
                  value: fee,
                  child: Text(fee),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedFeeType = value;
                });
              },
            ),
            const SizedBox(height: 15),

            // ➕ Add Fee (manual)
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _addFeeController,
                    decoration: const InputDecoration(
                      labelText: 'Add Fee (Manual)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _addFeeType,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                  child: const Text('Add'),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // 📅 Date
            InkWell(
              onTap: () => _pickDate(context),
              child: InputDecorator(
                decoration: const InputDecoration(
                  labelText: 'Select Date',
                  border: OutlineInputBorder(),
                ),
                child: Text(
                  _selectedDate ?? 'Tap to pick a date',
                  style: TextStyle(
                    color: _selectedDate == null ? Colors.grey : Colors.black,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 💸 Deduction Amount
            TextField(
              controller: _deductionController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Deduction Amount',
                prefixText: '\$',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // 💰 Payment Currency
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'Payment Currency',
                border: OutlineInputBorder(),
              ),
              value: _selectedCurrency,
              hint: const Text('Choose currency'),
              items: const [
                DropdownMenuItem(value: 'Somaliland Shilling', child: Text('Somaliland Shilling')),
                DropdownMenuItem(value: 'Dollar', child: Text('Dollar')),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedCurrency = value;
                });
              },
            ),
            const SizedBox(height: 20),

            // 📝 Message / Comments
            TextField(
              controller: _messageController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Message / Comments (Optional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),

            // ✅ Confirm Button
            Center(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.send),
                label: const Text("Confirm Payment"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  textStyle: const TextStyle(fontSize: 16),
                ),
                onPressed: () {
                  if (_selectedTeacher == null ||
                      _selectedFeeType == null ||
                      _selectedDate == null ||
                      _selectedCurrency == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content:
                            Text('Please fill all required fields before submitting.'),
                      ),
                    );
                    return;
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Processing payment for $_selectedTeacher on $_selectedDate in $_selectedCurrency.',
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
