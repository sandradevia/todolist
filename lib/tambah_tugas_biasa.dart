import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/task.dart';

class TambahTugasBiasaPage extends StatefulWidget {
  const TambahTugasBiasaPage({super.key});

  @override
  State<TambahTugasBiasaPage> createState() => _TambahTugasBiasaPageState();
}

class _TambahTugasBiasaPageState extends State<TambahTugasBiasaPage> {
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
      isImportant: false,
      isDone: false,
    );

    // ================= INSERT SQLITE =================
    await DatabaseHelper.instance.insertTask(task);

    // ================= SUCCESS =================
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Tugas biasa berhasil disimpan')),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),

      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 18, 137, 54),

        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),

          onPressed: () => Navigator.pop(context),
        ),

        title: const Text(
          'Tambah Tugas Biasa',
          style: TextStyle(color: Colors.white),
        ),
      ),

      // ================= BODY =================
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // ================= LABEL =================
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),

              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 201, 251, 187),

                borderRadius: BorderRadius.circular(8),
              ),

              child: const Text(
                'BIASA',

                style: TextStyle(
                  color: Color.fromARGB(255, 18, 137, 54),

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
                hintText: 'Contoh: Cuci peralatan',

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

            // ================= JARAK BUTTON =================
            const SizedBox(height: 30),

            // ================= BUTTON =================
            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(
                onPressed: simpanData,

                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 18, 137, 54),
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
