import 'package:flutter/material.dart';

import '../database/database_helper.dart';

class PengaturanPage extends StatefulWidget {
  const PengaturanPage({super.key});

  @override
  State<PengaturanPage> createState() => _PengaturanPageState();
}

class _PengaturanPageState extends State<PengaturanPage> {
  // ================= CONTROLLER =================
  final TextEditingController currentPasswordController =
      TextEditingController();

  final TextEditingController newPasswordController = TextEditingController();

  // USER LOGIN DEFAULT
  String username = "user";

  // ================= GANTI PASSWORD SQLITE =================
  Future<void> changePassword() async {
    String currentPassword = currentPasswordController.text;

    String newPassword = newPasswordController.text;

    // VALIDASI INPUT
    if (currentPassword.isEmpty || newPassword.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Semua field wajib diisi")));

      return;
    }

    // CEK PASSWORD LAMA
    final user = await DatabaseHelper.instance.login(username, currentPassword);

    // JIKA PASSWORD BENAR
    if (user != null) {
      await DatabaseHelper.instance.updatePassword(username, newPassword);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Password berhasil diganti"),

          backgroundColor: Colors.green,
        ),
      );

      currentPasswordController.clear();
      newPasswordController.clear();
    } else {
      // PASSWORD SALAH
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Password saat ini salah"),

          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,

      appBar: AppBar(
        backgroundColor: Colors.teal,

        title: const Text(
          "Pengaturan",

          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // ================= GANTI PASSWORD =================
            Text(
              "GANTI PASSWORD",

              style: TextStyle(
                color: Colors.grey.shade700,

                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(14),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(14),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  // PASSWORD SAAT INI
                  const Text(
                    "PASSWORD SAAT INI",

                    style: TextStyle(
                      fontWeight: FontWeight.bold,

                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 8),

                  TextField(
                    controller: currentPasswordController,

                    obscureText: true,

                    decoration: InputDecoration(
                      hintText: "••••",

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // PASSWORD BARU
                  const Text(
                    "PASSWORD BARU",

                    style: TextStyle(
                      fontWeight: FontWeight.bold,

                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 8),

                  TextField(
                    controller: newPasswordController,

                    obscureText: true,

                    decoration: InputDecoration(
                      hintText: "••••••••",

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // BUTTON SIMPAN
                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,

                        padding: const EdgeInsets.symmetric(vertical: 14),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),

                      onPressed: changePassword,

                      child: const Text(
                        "SIMPAN PASSWORD",

                        style: TextStyle(
                          color: Colors.white,

                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 26),

            // ================= DEVELOPER =================
            Text(
              "DEVELOPER",

              style: TextStyle(
                color: Colors.grey.shade700,

                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(14),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(14),
              ),

              child: Row(
                children: [
                  // FOTO
                  const CircleAvatar(
                    radius: 32,

                    backgroundColor: Colors.blueGrey,

                    child: Icon(Icons.person, size: 35, color: Colors.white),
                  ),

                  const SizedBox(width: 14),

                  // DATA
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: const [
                      Text(
                        "Sandra Devia Arge",

                        style: TextStyle(
                          fontWeight: FontWeight.bold,

                          fontSize: 16,
                        ),
                      ),

                      SizedBox(height: 4),

                      Text(
                        "NIM : 2241720069",

                        style: TextStyle(color: Colors.grey),
                      ),

                      SizedBox(height: 6),

                      Text(
                        "DEVELOPER APLIKASI",

                        style: TextStyle(
                          color: Colors.teal,

                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
