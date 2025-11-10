import 'package:flutter/material.dart';
import 'model/feedback_item.dart';
import 'feedback_detail_page.dart';
import 'main.dart';

class FeedbackListPage extends StatelessWidget {
  final List<FeedbackItem> feedbacks;
  const FeedbackListPage({super.key, required this.feedbacks});

  // Warna ikon berdasarkan jenis feedback
  Color _iconColor(String jenis) {
    switch (jenis) {
      case "Apresiasi":
        return Colors.green; // hijau
      case "Saran":
        return Colors.amber; // kuning
      case "Keluhan":
        return Colors.red; // merah
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isDarkMode,
      builder: (context, dark, _) {
        return Scaffold(
          appBar: AppBar(title: const Text("Daftar Feedback")),
          body: AnimatedContainer(
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeInOut,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: dark
                    ? [Colors.black87, Colors.black54]
                    : [const Color(0xFF6A11CB), const Color(0xFF2575FC)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),

            child: ListView.builder(
              itemCount: feedbacks.length,
              itemBuilder: (context, index) {
                final item = feedbacks[index];

                return Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  margin: const EdgeInsets.symmetric(vertical: 8),

                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 350),
                    curve: Curves.easeInOut,
                    decoration: BoxDecoration(
                      color: dark ? Colors.grey[900] : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),

                    child: ListTile(
                      leading: Icon(Icons.feedback,
                          color: _iconColor(item.jenis), size: 32),

                      title: Text(
                        item.nama,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: dark ? Colors.white : Colors.black,
                        ),
                      ),

                      subtitle: Text(
                        "${item.fakultas}\nNilai: ${item.rating}",
                        style: TextStyle(
                          color: dark ? Colors.white70 : Colors.black87,
                        ),
                      ),
                      isThreeLine: true,

                      trailing: Icon(
                        Icons.arrow_forward_ios,
                        color: dark ? Colors.white70 : Colors.black54,
                        size: 18,
                      ),

                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => FeedbackDetailPage(item: item),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}