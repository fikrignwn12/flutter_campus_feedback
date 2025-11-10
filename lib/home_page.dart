import 'package:flutter/material.dart';
import 'feedback_form_page.dart';
import 'feedback_list_page.dart';
import 'about_page.dart';
import 'model/feedback_item.dart';
import 'main.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<FeedbackItem> feedbackList = [];

  void _addFeedback(FeedbackItem newFeedback) {
    setState(() {
      feedbackList.add(newFeedback);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isDarkMode,
      builder: (context, dark, _) {
        return Scaffold(
          body: AnimatedContainer(
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeInOut,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: dark
                    ? [Colors.black87, Colors.black54]
                    : [const Color(0xFF6A11CB), const Color(0xFF2575FC)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Card(
                  elevation: 12,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 350),
                    curve: Curves.easeInOut,
                    decoration: BoxDecoration(
                      color: dark ? Colors.grey[900] : Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [

                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              "Mode Gelap",
                              style: TextStyle(
                                  color: dark ? Colors.white : Colors.black),
                            ),
                            Switch(
                              value: isDarkMode.value,
                              onChanged: (v) => isDarkMode.value = v,
                            )
                          ],
                        ),

                        Image.asset('assets/uin_logo.png', height: 120),
                        const SizedBox(height: 16),

                        Text(
                          "Flutter Campus Feedback",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: dark ? Colors.white : Colors.indigo,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          "Kuesioner Kepuasan Mahasiswa UIN STS Jambi",
                          style: TextStyle(
                              color: dark ? Colors.white70 : Colors.black54),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 25),

                        ElevatedButton.icon(
                          onPressed: () async {
                            final newFeedback = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const FeedbackFormPage()),
                            );
                            if (newFeedback != null) _addFeedback(newFeedback);
                          },
                          icon: const Icon(Icons.edit),
                          label: const Text("Isi Form Feedback"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                            dark ? Colors.indigo[300] : Colors.indigo,
                            foregroundColor: Colors.white,
                          ),
                        ),

                        const SizedBox(height: 12),

                        ElevatedButton.icon(
                          onPressed: feedbackList.isEmpty
                              ? null
                              : () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  FeedbackListPage(feedbacks: feedbackList),
                            ),
                          ),
                          icon: const Icon(Icons.list),
                          label: const Text("Lihat Daftar Feedback"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                            dark ? Colors.blueGrey : Colors.blueAccent,
                            foregroundColor: Colors.white,
                          ),
                        ),

                        const SizedBox(height: 12),

                        ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const AboutPage()));
                          },
                          icon: const Icon(Icons.info_outline),
                          label: const Text("Tentang Aplikasi"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                            dark ? Colors.deepPurple : Colors.deepPurpleAccent,
                            foregroundColor: Colors.white,
                          ),
                        ),

                        const SizedBox(height: 25),

                        Text(
                          "“Coding adalah seni memecahkan masalah dengan logika dan kreativitas.”",
                          style: TextStyle(
                            fontStyle: FontStyle.italic,
                            color: dark ? Colors.white70 : Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                        )
                      ],
                    ),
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