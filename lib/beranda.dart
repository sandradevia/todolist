import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/task.dart';

import 'tambah_tugas_penting.dart';
import 'tambah_tugas_biasa.dart';
import 'daftar_tugas.dart';
import 'pengaturan.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  // ================= LIST TASK =================
  List<Task> tasks = [];

  // ================= TOTAL =================
  int totalSelesai = 0;
  int totalBelum = 0;

  // ================= DATA GRAFIK =================
  Map<String, int> grafikData = {
    'Sen': 0,
    'Sel': 0,
    'Rab': 0,
    'Kam': 0,
    'Jum': 0,
    'Sab': 0,
    'Min': 0,
  };

  // ================= INIT =================
  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  // ================= LOAD SQLITE =================
  Future<void> loadTasks() async {
    tasks = await DatabaseHelper.instance.getTasks();

    // TOTAL SELESAI
    totalSelesai = tasks.where((task) => task.isDone).length;

    // TOTAL BELUM
    totalBelum = tasks.where((task) => !task.isDone).length;

    // RESET GRAFIK
    grafikData = {
      'Sen': 0,
      'Sel': 0,
      'Rab': 0,
      'Kam': 0,
      'Jum': 0,
      'Sab': 0,
      'Min': 0,
    };

    // HITUNG TASK SELESAI PER HARI
    for (var task in tasks) {
      if (task.isDone) {
        DateTime tanggal = DateTime.parse(task.date);

        switch (tanggal.weekday) {
          case 1:
            grafikData['Sen'] = grafikData['Sen']! + 1;
            break;

          case 2:
            grafikData['Sel'] = grafikData['Sel']! + 1;
            break;

          case 3:
            grafikData['Rab'] = grafikData['Rab']! + 1;
            break;

          case 4:
            grafikData['Kam'] = grafikData['Kam']! + 1;
            break;

          case 5:
            grafikData['Jum'] = grafikData['Jum']! + 1;
            break;

          case 6:
            grafikData['Sab'] = grafikData['Sab']! + 1;
            break;

          case 7:
            grafikData['Min'] = grafikData['Min']! + 1;
            break;
        }
      }
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),

      appBar: AppBar(
        backgroundColor: Colors.teal,
        centerTitle: true,
        title: const Text('Beranda', style: TextStyle(color: Colors.white)),
      ),

      body: RefreshIndicator(
        onRefresh: loadTasks,

        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // ================= HELLO =================
              const Text(
                'Halo, User! 👋',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 4),

              const Text(
                'Selamat Datang di Agenda Nusantara',
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 20),

              // ================= TOTAL =================
              Row(
                children: [
                  Expanded(
                    child: buildTotalCard(
                      title: 'TUGAS SELESAI',
                      value: totalSelesai.toString(),
                      color: Colors.green,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: buildTotalCard(
                      title: 'BELUM SELESAI',
                      value: totalBelum.toString(),
                      color: Colors.red,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ================= GRAFIK =================
              Container(
                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade300),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Text(
                      'TUGAS SELESAI / HARI',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      height: 150,

                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,

                        children: [
                          buildBar((grafikData['Sen']! * 25).toDouble(), 'Sen'),

                          buildBar((grafikData['Sel']! * 25).toDouble(), 'Sel'),

                          buildBar((grafikData['Rab']! * 25).toDouble(), 'Rab'),

                          buildBar((grafikData['Kam']! * 25).toDouble(), 'Kam'),

                          buildBar((grafikData['Jum']! * 25).toDouble(), 'Jum'),

                          buildBar((grafikData['Sab']! * 25).toDouble(), 'Sab'),

                          buildBar((grafikData['Min']! * 25).toDouble(), 'Min'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ================= MENU =================
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),

                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1,

                children: [
                  buildMenuButton(
                    icon: Icons.priority_high,
                    color: Colors.red,
                    title: 'Tambah Tugas Penting',

                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const TambahTugasPentingPage(),
                        ),
                      );

                      loadTasks();
                    },
                  ),

                  buildMenuButton(
                    icon: Icons.add_task,
                    color: Colors.green,
                    title: 'Tambah Tugas Biasa',

                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const TambahTugasBiasaPage(),
                        ),
                      );

                      loadTasks();
                    },
                  ),

                  buildMenuButton(
                    icon: Icons.list,
                    color: Colors.blue,
                    title: 'Daftar Tugas',

                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DaftarTugasPage(),
                        ),
                      );

                      loadTasks();
                    },
                  ),

                  buildMenuButton(
                    icon: Icons.settings,
                    color: Colors.grey,
                    title: 'Pengaturan',

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const PengaturanPage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= CARD TOTAL =================
  Widget buildTotalCard({
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),

          const SizedBox(height: 8),

          Text(
            value,
            style: TextStyle(
              fontSize: 36,
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // ================= BAR GRAFIK =================
  Widget buildBar(double height, String label) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,

      children: [
        Container(
          width: 24,
          height: height == 0 ? 5 : height,

          decoration: BoxDecoration(
            color: Colors.teal,
            borderRadius: BorderRadius.circular(6),
          ),
        ),

        const SizedBox(height: 6),

        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  // ================= MENU BUTTON =================
  Widget buildMenuButton({
    required IconData icon,
    required Color color,
    required String title,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,

      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),

        child: Ink(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade300),
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: color,

                child: Icon(icon, color: Colors.white),
              ),

              const SizedBox(height: 12),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),

                child: Text(
                  title,
                  textAlign: TextAlign.center,

                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
