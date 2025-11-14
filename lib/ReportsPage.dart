import 'package:flutter/material.dart';

// Midabyada gaarka ah ee qurxinta
const Color _primaryColor = Color(0xFF1976D2); // Deep Blue
const Color _accentColor = Color(0xFF4FC3F7); // Light Blue
const Color _cardShadowColor = Color(0xFFBBDEFB); // Extra Light Blue for subtle shadow

// Kani waa bogga cusub ee loogu talagalay in lagu arko warbixinnada ardayda.
class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Shaqada caawiyaha ee qoraalka muujinaya markii la riixo
    void viewReport(String reportName) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          // Qoraal Soomaali ah oo muujinaya ficilka
          content: Text('Warbixinta $reportName waa la arkay. (Halkan waxaad ka arki doontaa warbixin faahfaahsan.)'),
          backgroundColor: _primaryColor,
          duration: const Duration(seconds: 2),
        ),
      );
    }

    // Widget dib loo isticmaali karo oo loogu talagalay kaarka warbixinta oo soo jiidasho leh
    Widget buildReportTile({
      required String title,
      required String subtitle,
      required IconData icon,
      required VoidCallback onTap,
    }) {
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          // Ku darista hadh qoto dheer oo qurxoon
          boxShadow: [
            BoxShadow(
              color: _cardShadowColor.withOpacity(0.8),
              spreadRadius: 0,
              blurRadius: 15,
              offset: const Offset(0, 8), 
            ),
          ],
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Iconka oo ku jira goob wareegsan oo midab leh
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _accentColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 30, color: _primaryColor),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800, // Xarfo waaweyn
                          color: Color(0xFF1A237E), // Midab buluug ah oo aad u madow
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        subtitle,
                        style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(top: 4.0),
                  child: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Student Reports Dashboard",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        // App Bar midab qoto dheer
        backgroundColor: _primaryColor,
        elevation: 0,
        centerTitle: true,
      ),
      body: Container(
        // Background-ka oo leh gradient (midab si tartiib ah isu beddelaya)
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE3F2FD), Color(0xFFBBDEFB)], // Buluug khafiif ah oo bilow ah
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.only(top: 24.0, bottom: 24.0),
          children: <Widget>[
            // Qaybta Koowaad: Student Registration Report
            buildReportTile(
              title: "Student Registration Report",
              subtitle: "Warbixinta diiwaangelinta ardayda, tirada guud, iyo macluumaadka cusub.",
              icon: Icons.person_add_alt_1,
              onTap: () => viewReport("Diiwaangelinta Ardayda"),
            ),
            
            // Qaybta Labaad: Examination Report
            buildReportTile(
              title: "Examination Results Report",
              subtitle: "Falanqaynta natiijooyinka imtixaanada, dhibcaha fasalka, iyo celceliska maadooyinka.",
              icon: Icons.bar_chart,
              onTap: () => viewReport("Natiijooyinka Imtixaanaadka"),
            ),

            // Qaybta Saddexaad: Attendance Report
            buildReportTile(
              title: "Attendance Summary Report",
              subtitle: "Soo koobida diiwaanka joogitaanka maalinle, todobaadle, ama bishii.",
              icon: Icons.calendar_today,
              onTap: () => viewReport("Joogitaanka Ardayda"),
            ),

            const SizedBox(height: 50),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                "Riix mid ka mid ah warbixinada kor ku xusan si aad u aragto macluumaadka faahfaahsan.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.blueGrey.shade400, fontStyle: FontStyle.italic, fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }
}