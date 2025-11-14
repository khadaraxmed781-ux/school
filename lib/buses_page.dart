import 'package:flutter/material.dart';

// ------------------------------------------------------------------
// 1. Bus Model (lama bedelin)
// ------------------------------------------------------------------

class Bus {
  final String driverFullName; 
  final String driverPhoneNumber; 
  final String busPlateNumber; 
  final String route; 

  Bus({
    required this.driverFullName,
    required this.driverPhoneNumber,
    required this.busPlateNumber,
    required this.route,
  });
}

// ------------------------------------------------------------------
// 2. Data Storage (lama bedelin)
// ------------------------------------------------------------------

List<Bus> registeredBuses = [];

// ------------------------------------------------------------------
// 3. Main Application Setup (lama bedelin)
// ------------------------------------------------------------------

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bus Management App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blueAccent,
          foregroundColor: Colors.white,
        ),
      ),
      home: const BusesPage(),
    );
  }
}

// ------------------------------------------------------------------
// 4. Buses Page - Dashboard-ka Weyn (Halkan ayaa wax laga beddelay)
// ------------------------------------------------------------------

class BusesPage extends StatefulWidget {
  const BusesPage({super.key});

  @override
  State<BusesPage> createState() => _BusesPageState();
}

class _BusesPageState extends State<BusesPage> {
  
  void _refreshBusesList() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Buses Dashboard"),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Dashboard Card - Muujinta tirada basaska
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Container(
                padding: const EdgeInsets.all(20),
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.blue, Colors.lightBlueAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Tirada Basaska Diiwaangashan",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Animated Counter (Animation)
                    TweenAnimationBuilder<int>(
                      tween: IntTween(begin: 0, end: registeredBuses.length),
                      duration: const Duration(seconds: 1),
                      builder: (context, value, child) {
                        return Text(
                          '$value',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 50,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Badhamada Shaqada
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                // 1. Add New Bus Button
                Expanded(
                  child: AnimatedButton(
                    icon: Icons.add_circle_outline,
                    label: "Add New Bus",
                    color: Colors.green,
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const AddBusScreen()),
                      );
                      _refreshBusesList();
                    },
                  ),
                ),
                const SizedBox(width: 15),
                // 2. View Buses List Button
                Expanded(
                  child: AnimatedButton(
                    icon: Icons.list_alt,
                    label: "View Buses List",
                    color: Colors.orange,
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const BusesListScreen()),
                      );
                      _refreshBusesList();
                    },
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 50),
            
            // Goobta Cusub ee School Logo
            Center(
              child: Container(
                width: 150, // Baaxad weyn oo goobo ah
                height: 150, // Dherer weyn oo goobo ah
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey.shade200, // Midab fudud
                  border: Border.all(color: Colors.blueAccent, width: 4),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: const Offset(0, 3), 
                    ),
                  ],
                ),
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.school, // Icon-ka dugsiga
                        size: 60,
                        color: Colors.blue,
                      ),
                      SizedBox(height: 5),
                      Text(
                        "School Logo Place",
                        style: TextStyle(
                          color: Colors.blueGrey,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// Widget yar oo loogu talagalay Badhamada qurxoon ee leh Animation (lama bedelin)
class AnimatedButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onPressed;

  const AnimatedButton({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onPressed,
  });

  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    _controller.forward();
  }

  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
    widget.onPressed();
  }

  void _onTapCancel() {
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          height: 120,
          decoration: BoxDecoration(
            color: widget.color,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: widget.color.withOpacity(0.4),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(widget.icon, size: 40, color: Colors.white),
              const SizedBox(height: 8),
              Text(
                widget.label,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------------------------------
// 5. Add Bus Screen - Diiwaangelinta Baska Cusub (lama bedelin)
// ------------------------------------------------------------------

class AddBusScreen extends StatefulWidget {
  const AddBusScreen({super.key});

  @override
  State<AddBusScreen> createState() => _AddBusScreenState();
}

class _AddBusScreenState extends State<AddBusScreen> {
  final _formKey = GlobalKey<FormState>();
  String _driverFullName = '';
  String _driverPhoneNumber = '';
  String _busPlateNumber = '';
  String _route = '';

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final newBus = Bus(
        driverFullName: _driverFullName,
        driverPhoneNumber: _driverPhoneNumber,
        busPlateNumber: _busPlateNumber,
        route: _route,
      );

      registeredBuses.add(newBus);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Bus Cusub waa la diiwaangeliyay: $_driverFullName')),
      );

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Diiwaangeli Bus Cusub")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Magaca Darawalka oo Sadexan
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Magaca Darawalka (Sadexan)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Fadlan geli magaca darawalka oo saddexan';
                  }
                  return null;
                },
                onSaved: (value) {
                  _driverFullName = value!;
                },
              ),
              const SizedBox(height: 15),

              // Numberka Darawalka
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Numberka Taleefanka Darawalka',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.phone),
                ),
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Fadlan geli nambarka taleefanka';
                  }
                  return null;
                },
                onSaved: (value) {
                  _driverPhoneNumber = value!;
                },
              ),
              const SizedBox(height: 15),

              // Numberka Taarigada Baska
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Numberka Taarigada Baska',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.directions_bus),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Fadlan geli nambarka taarigada baska';
                  }
                  return null;
                },
                onSaved: (value) {
                  _busPlateNumber = value!;
                },
              ),
              const SizedBox(height: 15),

              // Waddada uu Maro
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Waddada uu Maro',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.route),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Fadlan geli waddada uu maro';
                  }
                  return null;
                },
                onSaved: (value) {
                  _route = value!;
                },
              ),
              const SizedBox(height: 30),

              // Badhanka Diiwaangelinta
              ElevatedButton.icon(
                onPressed: _submitForm,
                icon: const Icon(Icons.save),
                label: const Text('Diiwaangeli Buska'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------------------------------
// 6. Buses List Screen - Liiska Basaska Diiwaangashan (lama bedelin)
// ------------------------------------------------------------------

class BusesListScreen extends StatefulWidget {
  const BusesListScreen({super.key});

  @override
  State<BusesListScreen> createState() => _BusesListScreenState();
}

class _BusesListScreenState extends State<BusesListScreen> {

  void _deleteBus(int index) {
    setState(() {
      final deletedBusName = registeredBuses[index].driverFullName;
      registeredBuses.removeAt(index);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Buska Darawalka $deletedBusName waa la tirtiray')),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Liiska Basaska Diiwaangashan")),
      body: registeredBuses.isEmpty
          ? const Center(
              child: Text(
                "Wali lama diiwaangelin wax Bus ah.",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: registeredBuses.length,
              itemBuilder: (context, index) {
                final bus = registeredBuses[index];
                return FadeTransition( 
                  opacity: Tween<double>(begin: 0.0, end: 1.0).animate(
                    CurvedAnimation(
                      parent: const AlwaysStoppedAnimation(1.0),
                      curve: Curves.easeIn,
                    ),
                  ),
                  child: Card(
                    margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    elevation: 3,
                    child: ListTile(
                      // Muuqaalka sawirka baska oo 'animated' ah (Hero animation)
                      leading: Hero(
                        tag: 'bus-${bus.busPlateNumber}', 
                        child: const CircleAvatar(
                          backgroundColor: Colors.blueAccent,
                          child: Icon(Icons.directions_bus, color: Colors.white),
                        ),
                      ),
                      title: Text(
                        bus.driverFullName, 
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Numberka Taarigada: ${bus.busPlateNumber}'),
                          Text('Numberka Darawalka: ${bus.driverPhoneNumber}'), 
                          Text('Waddada: ${bus.route}'),
                        ],
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _showDeleteConfirmation(context, index),
                      ),
                      onTap: () {
                        // ...
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }

  // Si aan u hubino in la tirtirayo iyo in kale
  void _showDeleteConfirmation(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Xaqiijinta Tirtiridda'),
          content: Text('Ma hubtaa inaad tirtirto buska Darawal ${registeredBuses[index].driverFullName}?'),
          actions: <Widget>[
            TextButton(
              child: const Text('Kansal'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Tirtir', style: TextStyle(color: Colors.red)),
              onPressed: () {
                _deleteBus(index);
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}