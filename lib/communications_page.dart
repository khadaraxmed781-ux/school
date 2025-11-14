import 'package:flutter/material.dart';

// --- Model for Staff Contact Information ---

// Modelka xiriirka shaqaalaha
class StaffContact {
  final String name;
  final String role; // e.g., Maamulka, Kuxigeenka, Cashier, Macalin
  final String phoneNumber1; // Lambarka 1aad (Primary)
  final String? phoneNumber2; // Lambarka 2aad (Optional)
  final IconData icon;

  const StaffContact({
    required this.name,
    required this.role,
    required this.phoneNumber1,
    this.phoneNumber2, // Field-ka labaad
    required this.icon,
  });

  // Helper function si loo doorto icon-ka ku habboon jagada
  static IconData getIconForRole(String role) {
    switch (role.split(' ').first) { // Check first word for simple role determination
      case 'Maamule':
        return Icons.person_pin;
      case 'Kuxigeenka':
      case 'Kuxigeen': // Waxaan ku daray xal yar oo laga yaabo in uu isku mid yahay
        return Icons.person_outline;
      case 'Cashier':
        return Icons.attach_money;
      case 'Macalin':
      default:
        return Icons.school;
    }
  }
}

// --- Main Communications Dashboard Widget ---

class CommunicationsPage extends StatefulWidget {
  const CommunicationsPage({super.key});

  @override
  State<CommunicationsPage> createState() => _CommunicationsPageState();
}

class _CommunicationsPageState extends State<CommunicationsPage> {
  
  // Xogta Shaqaalaha ee la diiwaangelin karo (waxaan ka dhignay mutable)
  List<StaffContact> _staffContacts = [
    StaffContact(name: "Xasan Maxamed", role: "Maamulka (Principal)", phoneNumber1: "+252 63 444 1111", phoneNumber2: "+252 63 444 1112", icon: StaffContact.getIconForRole('Maamulka')),
    StaffContact(name: "Layla Faarax", role: "Kuxigeenka (V. Principal)", phoneNumber1: "+252 63 444 2222", icon: StaffContact.getIconForRole('Kuxigeenka')),
    StaffContact(name: "Cabdulle Cilmi", role: "Cashier (Bursar)", phoneNumber1: "+252 63 444 3333", icon: StaffContact.getIconForRole('Cashier')),
    StaffContact(name: "Zahra Cali", role: "Macalin (Teacher - Grade 5)", phoneNumber1: "+252 63 444 4444", icon: StaffContact.getIconForRole('Macalin')),
    StaffContact(name: "Aamina Samatar", role: "Macalin (Teacher - Grade 3)", phoneNumber1: "+252 63 444 5555", icon: StaffContact.getIconForRole('Macalin')),
    // Tusaale magac dheer si loo tijaabiyo dhibaatada overflow-ga
    StaffContact(name: "Nuur Cali Ibraahim Maxamed Cabdi Xuseen", role: "Macalin (Head of Science Department)", phoneNumber1: "+252 63 999 0000", icon: StaffContact.getIconForRole('Macalin')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Qeybta Isgaadhsiinta ",style: TextStyle(color: Colors.white,),),
        elevation: 0,
        backgroundColor: Colors.teal[600], // Midab soo jiidasho leh
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: "Macluumaad",
            onPressed: () {
              _showSnackbar(context, "Warbixin ku saabsan Dashboard-ka.");
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Kaadhka Soo Dhaweynta Walidka
            _buildWelcomeCard(context),

            const SizedBox(height: 24),

            // 2. Badhamada Xakamaynta Maamulka (Admin Controls)
            Center(
              child: const Text(
                "la xidhiidh maamulka iyo macalimiinta",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
            ),
            const SizedBox(height: 12),
            _buildAdminControls(context),

            const SizedBox(height: 30),

            // 3. Kaadhadhka Warbixinta Dugsiga
            const Text(
              "Sharaxaadda Dugsiga & Qiyamkeena",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            const SizedBox(height: 12),
            _buildInfoCards(),
            
            const SizedBox(height: 30),
            
            // 4. Liiska Xiriirka Degdegga ah
            Center(
              child: const Text(
                "Xiriirka Hadda La Diwaan Galiyay",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal),
              ),
            ),
            const SizedBox(height: 12),
            ListView.builder(
              shrinkWrap: true, // Tani waa muhiim si ay ula shaqeyso SingleChildScrollView
              physics: const NeverScrollableScrollPhysics(), // Wuxuu ka hortagayaa in laba scrollable feature isku dhacaan
              itemCount: _staffContacts.length,
              itemBuilder: (context, index) {
                final contact = _staffContacts[index];
                return StaffContactTile(contact: contact);
              },
            ),
          ],
        ),
      ),
    );
  }

  // --- Helper Widgets & Functions ---

  Widget _buildWelcomeCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.teal[50],
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.teal.shade200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.family_restroom, size: 40, color: Colors.teal[700]),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    "Ku Soo Dhawoow Walid!",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal[800]),
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  "Halkan waxaad ka heli kartaa dhammaan xiriirrada degdegga ah iyo macluumaadka dugsiga. Waxaan ku faraxsanahay inaan idinla shaqayno.",
                  style: TextStyle(fontSize: 14, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdminControls(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        // Badhanka 1: Diiwaangeli Lambar Cusub
        _buildActionButton(
          context,
          icon: Icons.app_registration,
          label: "New Contact",
          color: Colors.red,
          onTap: () => _showRegistrationForm(context),
        ),
        // Badhanka 2: Eeg Liiska
        _buildActionButton(
          context,
          icon: Icons.list_alt,
          label: "Show Contact List",
          color: Colors.indigo,
          onTap: () => _showStaffList(context),
        ),
      ],
    );
  }

  Widget _buildActionButton(BuildContext context, {required IconData icon, required String label, required Color color, required VoidCallback onTap}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: InkWell(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 8),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.3),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 30, color: Colors.white),
                const SizedBox(height: 5),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCards() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          // Kaadhka 1: Hadafka Dugsiga
          InfoCard(
            title: "Hadafkeena Muhiimka ah",
            description: "Waxbarasho tayo leh oo dhiirigelinaysa jiilka mustaqbalka. Waxaanu dhisnaa hoggaamiyeyaal.",
            icon: Icons.lightbulb_outline,
            color: Colors.orange.shade500,
          ),
          const SizedBox(width: 15),
          // Kaadhka 2: Amniga iyo Ilaalinta
          InfoCard(
            title: "Amniga Ardayda",
            description: "Deegaan nabad iyo kalsooni leh. Amniga ardayda waa mudnaantayada koowaad.",
            icon: Icons.security,
            color: Colors.green.shade500,
          ),
          const SizedBox(width: 15),
          // Kaadhka 3: Isgaarsiin Furan
          InfoCard(
            title: "Isgaarsiin Furan",
            description: "Waxaan dhiirigelinaa wadahadal joogto ah oo u dhexeeya waalidiinta, macalimiinta, iyo maamulka.",
            icon: Icons.forum,
            color: Colors.blue.shade500,
          ),
        ],
      ),
    );
  }

  // Function si loo diiwaangeliyo xiriir cusub oo loo cusboonaysiiyo liiska
  void _registerNewContact(StaffContact newContact) {
    setState(() {
      _staffContacts.add(newContact);
    });
    _showSnackbar(context, "${newContact.name} (${newContact.role}) ayaa lagu daray liiska.");
  }
  
  // SHAQO CUSUB: Function si loo tirtiro xiriir
  void _deleteContact(StaffContact contact) {
    setState(() {
      _staffContacts.removeWhere((c) => c.name == contact.name && c.phoneNumber1 == contact.phoneNumber1);
    });
    // Xidh Liiska Shaqaalaha ka dib markaad tirtirto
    _showSnackbar(context, "${contact.name} si guul ah ayaa looga tirtiray liiska.");
  }


  // --- Modals for Admin Functions ---

  void _showRegistrationForm(BuildContext context) {
    // Variable-yada lagu qabanayo xogta foomka
    String? name;
    String? role;
    String? phone1;
    String? phone2;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return SingleChildScrollView(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            top: 20,
            left: 20,
            right: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Diiwaangelinta Lambarka Cusub",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal[700]),
              ),
              const SizedBox(height: 10),
              const Text("Lambarka shaqaalaha ku dar. Labada lambarba waad qori kartaa."),
              const SizedBox(height: 20),
              TextFormField(
                decoration: const InputDecoration(
                    labelText: 'Magaca Buuxa',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person)),
                onChanged: (value) => name = value.trim(),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Dooro Jagada (Role)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.work),
                ),
                items: ['Maamulka', 'Kuxigeenka', 'Cashier', 'Macalin'].map((String roleOption) {
                  return DropdownMenuItem(value: roleOption, child: Text(roleOption));
                }).toList(),
                onChanged: (value) => role = value,
              ),
              const SizedBox(height: 10),
              TextFormField(
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                    labelText: 'Lambarka Taleefanka 1aad (Primary)',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.phone_android)),
                onChanged: (value) => phone1 = value.trim(),
              ),
              const SizedBox(height: 10),
              TextFormField(
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                    labelText: 'Lambarka Taleefanka 2aad (Optional)',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.phone_in_talk)),
                onChanged: (value) => phone2 = value.trim().isNotEmpty ? value.trim() : null,
              ),
              const SizedBox(height: 20),
              Center(
                child: ElevatedButton.icon(
                  onPressed: () {
                    // Xaqiiji in xogta muhiimka ah ay buuxsantay
                    if (name != null && role != null && phone1 != null && phone1!.isNotEmpty) {
                      final newContact = StaffContact(
                        name: name!,
                        role: role!,
                        phoneNumber1: phone1!,
                        phoneNumber2: phone2,
                        icon: StaffContact.getIconForRole(role!),
                      );
                      _registerNewContact(newContact);
                      Navigator.pop(context);
                    } else {
                       _showSnackbar(context, "Fadlan buuxi Magaca, Jagada, iyo Lambarka 1aad.");
                    }
                  },
                  icon: const Icon(Icons.save),
                  label: const Text("Save"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  void _showStaffList(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          // Waxaan yareeyay booska hoose si loo yareeyo overflow
          padding: const EdgeInsets.all(10), 
          height: MediaQuery.of(context).size.height * 0.8, // Xadka dhererka u samee
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 10, top: 10),
                child: Text(
                  "Liiska Xiriirka Shaqaalaha",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.indigo[700]),
                ),
              ),
              const SizedBox(height: 10),
              // Wuxuu bedelay qoraalka swipe-ka oo u bedelay delete button-ka agtiisa.
              const Padding(
                padding: EdgeInsets.only(left: 10, right: 10),
                child: Text("Liiskan waxa uu muujinayaa dhammaan lambarrada la diiwaangeliyey ee muhiimka ah. Badhanka 'Tirtir' isticmaal si aad u tirtirto."),
              ),
              const SizedBox(height: 15),
              // Waxaan ku xiray ListView.builder gudaha Expanded si aan u xalliyo dhibaatada ListView.builder ee Column-ka gudahiisa.
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: _staffContacts.length,
                  itemBuilder: (context, index) {
                    final contact = _staffContacts[index];
                    
                    // WAX CUSBOONAYSIN AH: Waxaan ku celinay xaqiijinta delete-ka (confirmation dialog)
                    return StaffContactTile(
                      contact: contact, 
                      isModal: true,
                      onDelete: () async { // Waxaan ka dhignay async si aan u sugno xaqiijinta
                        final shouldDelete = await _showDeleteConfirmation(context, contact.name);
                        if (shouldDelete) {
                          _deleteContact(contact);
                        }
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
              Center(
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("iska Xidh", style: TextStyle(color: Colors.indigo)),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  // SHAQO CUSUB: Waxaan soo celinay Future<bool> si loo sameeyo xaqiijinta delete-ka.
  Future<bool> _showDeleteConfirmation(BuildContext context, String name) async {
    return (await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Xaqiijinta Tirtiridda'),
          content: Text('Ma doonaysaa inaad tirtirto xiriirka $name?'), // Su'aasha xaqiijinta
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false), // Maya
              child: const Text('Maya'),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true), // Haa
              child: const Text('Haa'),
            ),
          ],
        );
      },
    )) ?? false;
  }

  void _showSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}

// --- Custom Widgets ---

// Kaadhka Macluumaadka Dugsiga
class InfoCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  const InfoCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 4,
      child: Container(
        width: 250,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(
            colors: [color.withOpacity(0.9), color.withOpacity(0.7)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 30, color: Colors.white),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              description,
              style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.9)),
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

// Tile-ka Shaqaalaha
class StaffContactTile extends StatelessWidget {
  final StaffContact contact;
  final bool isModal;
  final VoidCallback? onDelete;

  const StaffContactTile({required this.contact, this.isModal = false, this.onDelete, super.key});

  // Function cusub oo lagu muujinayo lambarrada marka la riixo
  void _showPhoneInfo(BuildContext context, StaffContact contact) {
      String message = "Lambarrada Taleefanka ${contact.name}:\n";
      message += "Primary: ${contact.phoneNumber1}";
      if (contact.phoneNumber2 != null && contact.phoneNumber2!.isNotEmpty) {
          message += "\nSecondary: ${contact.phoneNumber2!}";
      }

      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(message),
              duration: const Duration(seconds: 4), // Wuxuu soo muuqanayaa 4 seconds
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              backgroundColor: Colors.teal[700],
          ),
      );
  }
  
  // Function to handle the call action and display a snackbar
  void _handleCall(BuildContext context, String number) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Waxa la diyaariyey inaad wacdo: $number")),
      );
    }

  @override
  Widget build(BuildContext context) {
    // Badhanka Wicitaanka
    Widget callActionWidget;
    if (contact.phoneNumber2 != null && contact.phoneNumber2!.isNotEmpty) {
      // Hadii uu jiro laba lambar, soo bandhig menu-ga doorashada
      callActionWidget = PopupMenuButton<String>(
        icon: const Icon(Icons.phone, color: Colors.green),
        onSelected: (String number) {
          _handleCall(context, number);
        },
        itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
          PopupMenuItem<String>(
            value: contact.phoneNumber1,
            child: Text('Wac 1aad (P): ${contact.phoneNumber1}'),
          ),
          PopupMenuItem<String>(
            value: contact.phoneNumber2!,
            child: Text('Wac 2aad (S): ${contact.phoneNumber2}'),
          ),
        ],
      );
    } else {
      // Hadii uu jiro hal lambar oo kaliya
      callActionWidget = IconButton(
        icon: const Icon(Icons.phone, color: Colors.green),
        onPressed: () {
          _handleCall(context, contact.phoneNumber1);
        },
      );
    }

    // Badhanka Tirtiridda (Delete Button)
    Widget? deleteActionWidget;
    // Tirtir Badhanka wuxuu kaliya soo muuqdaa hadii uu yahay Modal oo function-ka onDelete la bixiyey
    if (isModal && onDelete != null) {
      deleteActionWidget = IconButton(
        icon: const Icon(Icons.delete, color: Colors.red),
        onPressed: onDelete,
        tooltip: "Tirtir Xiriirkan",
      );
    }

    // Qaybta Trailing-ka ee isku darsanaysa Call Action iyo Delete Action
    Widget combinedTrailingWidget;
    if (deleteActionWidget != null) {
      combinedTrailingWidget = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          callActionWidget,
          deleteActionWidget,
        ],
      );
    } else {
      combinedTrailingWidget = callActionWidget;
    }
    
    return Card(
      margin: EdgeInsets.symmetric(vertical: 6, horizontal: isModal ? 0 : 4),
      elevation: isModal ? 0 : 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: InkWell( // Waxaan ku duubnay InkWell si loo riixo
        onTap: () {
          _showPhoneInfo(context, contact); // Wac function-ka muujinaya lambarka
        },
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.teal.withOpacity(0.1),
            child: Icon(contact.icon, color: Colors.teal[700]),
          ),
          title: Text(
            contact.name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            overflow: TextOverflow.ellipsis, // Xallinta overflow-ga magaca
            maxLines: 1, 
          ),
          subtitle: Text(
            contact.role,
            style: TextStyle(color: Colors.grey[600]),
            overflow: TextOverflow.ellipsis, // Xallinta overflow-ga jagada
            maxLines: 1,
          ),
          trailing: combinedTrailingWidget,
        ),
      ),
    );
  }
}
