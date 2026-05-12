import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/task.dart';

class TambahTugasPentingPage extends StatefulWidget {
  const TambahTugasPentingPage({super.key});

  @override
  State<TambahTugasPentingPage> createState() => _TambahTugasPentingPageState();
}

class _TambahTugasPentingPageState extends State<TambahTugasPentingPage> {
  // ================= DATE =================
  DateTime? selectedDate;

  // ================= CONTROLLER =================
  final TextEditingController judulController = TextEditingController();

  final TextEditingController deskripsiController = TextEditingController();

  // ================= DATE PICKER =================
  Future<void> pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  // ================= SIMPAN SQLITE =================
  Future<void> simpanData() async {
    // VALIDASI
    if (selectedDate == null ||
        judulController.text.isEmpty ||
        deskripsiController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Semua field wajib diisi')));

      return;
    }

    // ================= OBJECT TASK =================
    Task task = Task(
      title: judulController.text,
      description: deskripsiController.text,
      date: selectedDate.toString(),
      isImportant: true,
      isDone: false,
    );

    // ================= INSERT SQLITE =================
    await DatabaseHelper.instance.insertTask(task);

    // ================= SUCCESS =================
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Tugas penting berhasil disimpan')),
    );

    // ================= KEMBALI =================
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),

      appBar: AppBar(
        backgroundColor: const Color(0xFFD33F33),

        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),

          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: const Text(
          'Tambah Tugas Penting',

          style: TextStyle(color: Colors.white),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // ================= LABEL =================
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),

              decoration: BoxDecoration(
                color: Colors.red.shade100,

                borderRadius: BorderRadius.circular(8),
              ),

              child: const Text(
                'PENTING',

                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ================= TANGGAL =================
            const Text(
              'TANGGAL JATUH TEMPO',

              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            GestureDetector(
              onTap: pickDate,

              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 14,
                ),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(10),

                  border: Border.all(color: Colors.grey.shade300),
                ),

                child: Row(
                  children: [
                    const Icon(Icons.calendar_today, size: 18),

                    const SizedBox(width: 10),

                    Text(
                      selectedDate == null
                          ? "Pilih tanggal"
                          : "${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ================= JUDUL =================
            const Text(
              'JUDUL TUGAS',

              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: judulController,

              decoration: InputDecoration(
                hintText: 'Contoh: Submit laporan',

                filled: true,
                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ================= DESKRIPSI =================
            const Text(
              'DESKRIPSI',

              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: deskripsiController,

              maxLines: 4,

              decoration: InputDecoration(
                hintText: 'Jelaskan tugas...',

                filled: true,
                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // ================= BUTTON =================
            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(
                onPressed: simpanData,

                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD33F33),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),

                child: const Text(
                  'SIMPAN',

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
    );
  }
}
