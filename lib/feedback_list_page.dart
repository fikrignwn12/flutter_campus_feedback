import 'package:flutter/material.dart';
import 'model/feedback_item.dart';
import 'feedback_detail_page.dart';

class FeedbackListPage extends StatelessWidget {
  final List<FeedbackItem> feedbacks;
  const FeedbackListPage({super.key, required this.feedbacks});

  Color _iconColor(String jenis) {
    switch (jenis) {
      case "Apresiasi":
        return Colors.green; // 🟢 Apresiasi
      case "Saran":
        return Colors.amber; // 🟡 Saran
      case "Keluhan":
        return Colors.red;   // 🔴 Keluhan
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Feedback")),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: feedbacks.length,
          itemBuilder: (context, index) {
            final item = feedbacks[index];
            return Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              child: ListTile(
                leading: Icon(Icons.feedback, color: _iconColor(item.jenis)),
                title: Text(item.nama,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text("${item.fakultas}\nNilai: ${item.rating}"),
                isThreeLine: true,
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FeedbackDetailPage(item: item),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}