import 'package:flutter/material.dart';
import 'main.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isDarkMode,
      builder: (context, dark, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text("Tentang Aplikasi"),
          ),

          body: AnimatedContainer(
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeInOut,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: dark
                    ? [Colors.black87, Colors.black54]          // dark mode
                    : [Color(0xFF2575FC), Color(0xFF6A11CB)],    // light mode
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
            ),

            child: Center(
              child: Card(
                elevation: 12,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18)),

                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.easeInOut,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: dark ? Colors.grey[900] : Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      // ✅ Logo UIN
                      Image.asset(
                        'assets/uin_logo.png',
                        height: 120,
                      ),

                      const SizedBox(height: 16),

                      Text(
                        "UIN Sulthan Thaha Saifuddin Jambi",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: dark ? Colors.white : Colors.indigo,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        "Mata Kuliah: Pemrograman Mobile\n"
                            "Dosen: Ahmad Nasukha, S.Hum., M.S.I",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          color: dark ? Colors.white70 : Colors.black54,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        "Dikembangkan oleh: Ahmad Fikri Gunawan",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: dark ? Colors.deepPurple[200] : Colors.deepPurple,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        "Tahun Akademik 2025",
                        style: TextStyle(
                          color: dark ? Colors.white70 : Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 28),

                      ElevatedButton.icon(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back),
                        label: const Text("Kembali"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                          dark ? Colors.indigo[300] : Colors.indigo,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 40, vertical: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}