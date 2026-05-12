import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/task.dart';

class DaftarTugasPage extends StatefulWidget {
  const DaftarTugasPage({super.key});

  @override
  State<DaftarTugasPage> createState() => _DaftarTugasPageState();
}

class _DaftarTugasPageState extends State<DaftarTugasPage> {
  // ================= LIST TASK SQLITE =================
  List<Task> tasks = [];

  // ================= LOAD TASK =================
  @override
  void initState() {
    super.initState();

    loadTasks();
  }

  // ================= AMBIL DATA SQLITE =================
  Future<void> loadTasks() async {
    tasks = await DatabaseHelper.instance.getTasks();

    setState(() {});
  }

  // ================= UPDATE STATUS =================
  Future<void> updateTaskStatus(Task task, bool value) async {
    Task updatedTask = Task(
      id: task.id,

      title: task.title,

      description: task.description,

      date: task.date,

      isImportant: task.isImportant,

      isDone: value,
    );

    await DatabaseHelper.instance.updateTask(updatedTask);

    loadTasks();
  }

  // ================= DELETE TASK =================
  Future<void> deleteTask(int id) async {
    await DatabaseHelper.instance.deleteTask(id);

    loadTasks();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Tugas berhasil dihapus")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,

      appBar: AppBar(
        backgroundColor: Colors.teal,

        elevation: 0,

        title: const Text(
          "Daftar Tugas",

          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),

      // ================= JIKA TIDAK ADA DATA =================
      body: tasks.isEmpty
          ? const Center(
              child: Text("Belum ada tugas", style: TextStyle(fontSize: 16)),
            )
          // ================= LISTVIEW SQLITE =================
          : ListView.builder(
              padding: const EdgeInsets.all(12),

              itemCount: tasks.length,

              itemBuilder: (context, index) {
                final task = tasks[index];

                return GestureDetector(
                  // KLIK CARD
                  onTap: () {
                    updateTaskStatus(task, !task.isDone);
                  },

                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),

                    padding: const EdgeInsets.all(14),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(14),
                    ),

                    child: Row(
                      children: [
                        // ================= CHECKBOX =================
                        Checkbox(
                          value: task.isDone,

                          activeColor: Colors.teal,

                          onChanged: (value) {
                            updateTaskStatus(task, value!);
                          },
                        ),

                        const SizedBox(width: 8),

                        // ================= ISI TASK =================
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              // JUDUL
                              Text(
                                task.title,

                                style: TextStyle(
                                  fontSize: 16,

                                  fontWeight: FontWeight.bold,

                                  decoration: task.isDone
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,

                                  color: task.isDone
                                      ? Colors.grey
                                      : Colors.black87,
                                ),
                              ),

                              const SizedBox(height: 4),

                              // TANGGAL + KATEGORI
                              Text(
                                "${task.date.substring(0, 10)} · ${task.isImportant ? "Penting" : "Biasa"}",

                                style: TextStyle(
                                  fontSize: 13,

                                  color: Colors.grey.shade600,
                                ),
                              ),

                              const SizedBox(height: 4),

                              // DESKRIPSI
                              Text(
                                task.description,

                                style: TextStyle(color: Colors.grey.shade700),
                              ),
                            ],
                          ),
                        ),

                        // ================= DELETE =================
                        IconButton(
                          onPressed: () {
                            deleteTask(task.id!);
                          },

                          icon: const Icon(Icons.delete, color: Colors.red),
                        ),

                        // ================= PANAH =================
                        Icon(
                          Icons.play_arrow,

                          color: task.isImportant ? Colors.red : Colors.green,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
