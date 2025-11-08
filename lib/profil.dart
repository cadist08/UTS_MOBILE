import 'package:flutter/material.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil Pengguna"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 40),
            CircleAvatar(
              radius: 55,
              backgroundImage: AssetImage("assets/profil.jpg"),
            ),
            const SizedBox(height: 15),
            const Text("Moh Zaenal Fanani", style: TextStyle(fontSize: 20)),
            const Text("ID: 23670057"),
            const Text("Email: zaenalfanani501@gmail.com"),
            const SizedBox(height: 15),
            const Text("Prodi Informatika - Semester 5"),
            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff006CFA),
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Kembali"),
            )
          ],
        ),
      ),
    );
  }
}
