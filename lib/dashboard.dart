import 'package:flutter/material.dart';
import 'profil.dart';

class DashboardPage extends StatelessWidget {
  final String userName;
  const DashboardPage({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(20, 55, 20, 20),
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xff0048ff), Color(0xff008cfa)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Align(
                  alignment: Alignment.topRight,
                  child: Icon(Icons.notifications, color: Colors.white),
                ),
                const SizedBox(height: 10),
                Text("Halo, $userName", style: const TextStyle(color: Colors.white, fontSize: 18)),
                const SizedBox(height: 15),

                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Saldo Rekening", style: TextStyle(color: Colors.white70, fontSize: 14)),
                      SizedBox(height: 6),
                      Text("Rp 12.500.000", style: TextStyle(color: Colors.white, fontSize: 22)),
                    ],
                  ),
                )
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: GridView.count(
                crossAxisCount: 3,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                children: [
                  menu("Profil", Icons.person, () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfilPage()));
                  }),
                  menu("Transfer", Icons.send, () {}),
                  menu("Top Up", Icons.account_balance_wallet, () {}),
                  menu("Mutasi", Icons.history, () {}),
                  menu("Pengaturan", Icons.settings, () {}),
                  menu("Bantuan", Icons.help_outline, () {}),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget menu(String title, IconData icon, VoidCallback tap) {
    return GestureDetector(
      onTap: tap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(blurRadius: 6, color: Colors.grey.shade300),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 28, color: Colors.blue),
            const SizedBox(height: 6),
            Text(title),
          ],
        ),
      ),
    );
  }
}
