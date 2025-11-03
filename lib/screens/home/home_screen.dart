import 'package:flutter/material.dart';
import '/utils/colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool hasCheckedIn = false;
  bool hasCheckedOut = false;

  // List Daftar tugas hari ini
  List<Map<String, dynamic>> tasks = [
    {"title": "Meeting Proyek Website", "done": false},
    {"title": "Membuat laporan harian", "done": false},
    {"title": "Review desain UI dashboard", "done": false},
  ];

  void handleCheckIn() {
    if (!hasCheckedIn) {
      setState(() => hasCheckedIn = true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Selamat Datang, semoga hari anda menyenangkan."),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void handleCheckOut() {
    if (!hasCheckedOut) {
      setState(() => hasCheckedOut = true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Terima Kasih atas kerja keras anda hari ini."),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void handleIzin() {
    // Nanti diarahkan ke halaman form izin
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Form izin akan tersedia di versi berikutnya 🚧"),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String userName = "Kenaz";
    final String companyName = "PT. KENZ DIGITAL SOLUTION";
    final String today = "Jumat, 17 Oktober 2025";

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              "Selamat Datang, $userName 👋",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(today, style: TextStyle(color: Colors.grey[600])),
            const SizedBox(height: 20),

            // Nama perusahaan + Card Absensi
            Text(
              companyName,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),

            Card(
              color: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
              shadowColor: Colors.lightBlue,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      "Absensi Hari Ini",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Tombol Check In & Check Out
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: hasCheckedIn ? null : handleCheckIn,
                            icon: hasCheckedIn
                                ? const Icon(Icons.check_circle, color: Colors.white)
                                : const Icon(Icons.login, color: Colors.white),
                            label: Text(
                              hasCheckedIn
                                  ? "Checked-In"
                                  : "Check In",
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  hasCheckedIn ? Colors.grey : Colors.green,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: (!hasCheckedIn || hasCheckedOut)
                                ? null
                                : handleCheckOut,
                            icon: hasCheckedOut
                                ? const Icon(Icons.check_circle, color: Colors.white)
                                : const Icon(Icons.logout, color: Colors.white),
                            label: Text(
                              hasCheckedOut
                                  ? "Checked-Out"
                                  : "Check Out",
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  hasCheckedOut ? Colors.grey : Colors.red,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Pertanyaan izin
                    const Text(
                      "Apakah kamu mempunyai halangan?",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton(
                      onPressed: handleIzin,
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.white),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Izin",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Card Tugas Hari Ini
            const Text(
              "Tugas Hari Ini",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: tasks.map((task) {
                    return CheckboxListTile(
                      title: Text(task["title"]),
                      value: task["done"],
                      onChanged: (value) {
                        setState(() {
                          task["done"] = value;
                        });
                      },
                      activeColor: AppColors.primary,
                      controlAffinity: ListTileControlAffinity.leading,
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
