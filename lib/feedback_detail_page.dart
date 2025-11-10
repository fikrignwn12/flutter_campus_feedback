import 'package:flutter/material.dart';
import 'model/feedback_item.dart';
import 'main.dart';

class FeedbackDetailPage extends StatelessWidget {
  final FeedbackItem item;
  const FeedbackDetailPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isDarkMode,
      builder: (context, dark, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text("Detail Feedback"),
          ),

          body: AnimatedContainer(
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeInOut,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: dark
                    ? [Colors.black87, Colors.black54]
                    : [const Color(0xFF2575FC), const Color(0xFF6A11CB)],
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
                    color: dark ? Colors.grey[900] : Colors.white.withOpacity(0.95),
                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Center(
                        child: Icon(
                          Icons.feedback_outlined,
                          size: 70,
                          color: dark ? Colors.white : Colors.indigo,
                        ),
                      ),

                      const SizedBox(height: 20),

                      _infoText(dark, "Nama", item.nama),
                      _infoText(dark, "NIM", item.nim),
                      _infoText(dark, "Fakultas", item.fakultas),
                      _infoText(dark, "Fasilitas", item.fasilitas.join(", ")),
                      _infoText(dark, "Nilai Kepuasan", item.rating.toString()),
                      _infoText(dark, "Jenis Feedback", item.jenis),
                      _infoText(dark, "Menyetujui S&K", item.setuju ? "Ya" : "Tidak"),

                      const SizedBox(height: 30),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [

                          // ✅ Tombol Kembali
                          ElevatedButton.icon(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.arrow_back),
                            label: const Text("Kembali"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                              dark ? Colors.indigo[300] : Colors.indigo,
                              foregroundColor: Colors.white,
                            ),
                          ),

                          // ✅ Tombol Hapus
                          ElevatedButton.icon(
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (_) => AlertDialog(
                                  title: const Text("Hapus Feedback"),
                                  content: const Text(
                                      "Apakah Anda yakin ingin menghapus data ini?"),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: const Text("Batal"),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context); // tutup dialog
                                        Navigator.pop(context); // kembali ke list
                                      },
                                      child: const Text(
                                        "Hapus",
                                        style: TextStyle(color: Colors.red),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                            icon: const Icon(Icons.delete_outline),
                            label: const Text("Hapus"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                              dark ? Colors.red[400] : Colors.red,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ],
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

  Widget _infoText(bool dark, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        "$label : $value",
        style: TextStyle(
          fontSize: 16,
          color: dark ? Colors.white70 : Colors.black87,
        ),
      ),
    );
  }
}