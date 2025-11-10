import 'package:flutter/material.dart';
import 'model/feedback_item.dart';
import 'main.dart';

class FeedbackFormPage extends StatefulWidget {
  const FeedbackFormPage({super.key});

  @override
  State<FeedbackFormPage> createState() => _FeedbackFormPageState();
}

class _FeedbackFormPageState extends State<FeedbackFormPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _namaCtrl = TextEditingController();
  final TextEditingController _nimCtrl = TextEditingController();

  String? _selectedFakultas;
  List<String> fasilitasDipilih = [];
  double _rating = 3;
  String _jenisFeedback = "Saran";
  bool _setuju = false;

  final List<String> _fakultas = [
    "Ekonomi dan Bisnis Islam",
    "Syariah",
    "Tarbiyah dan Keguruan",
    "Ushuluddin",
    "Sains dan Teknologi"
  ];

  final List<String> _fasilitas = [
    "Ruang Kelas",
    "Laboratorium",
    "Perpustakaan",
    "Kantin",
    "WiFi Kampus"
  ];

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isDarkMode,
      builder: (context, dark, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text("Form Feedback Mahasiswa"),
          ),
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
            child: Center(
              child: SingleChildScrollView(
                child: Card(
                  elevation: 10,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 350),
                    curve: Curves.easeInOut,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: dark ? Colors.grey[900] : Colors.white.withOpacity(0.95),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          Text(
                            "Masukkan Data Feedback",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: dark ? Colors.white : Colors.indigo,
                            ),
                          ),

                          const SizedBox(height: 20),

                          // ✅ Nama
                          TextFormField(
                            controller: _namaCtrl,
                            decoration: const InputDecoration(
                              labelText: "Nama Mahasiswa",
                              prefixIcon: Icon(Icons.person_outline),
                              border: OutlineInputBorder(),
                            ),
                            validator: (v) =>
                            v!.isEmpty ? "Nama wajib diisi" : null,
                          ),
                          const SizedBox(height: 12),

                          // ✅ NIM
                          TextFormField(
                            controller: _nimCtrl,
                            decoration: const InputDecoration(
                              labelText: "NIM",
                              prefixIcon: Icon(Icons.numbers),
                              border: OutlineInputBorder(),
                            ),
                            keyboardType: TextInputType.number,
                            validator: (v) =>
                            v!.isEmpty ? "NIM wajib diisi" : null,
                          ),
                          const SizedBox(height: 12),

                          // ✅ Fakultas
                          DropdownButtonFormField(
                            value: _selectedFakultas,
                            items: _fakultas
                                .map((f) =>
                                DropdownMenuItem(value: f, child: Text(f)))
                                .toList(),
                            onChanged: (v) =>
                                setState(() => _selectedFakultas = v),
                            decoration: const InputDecoration(
                              labelText: "Pilih Fakultas",
                              border: OutlineInputBorder(),
                            ),
                            validator: (v) =>
                            v == null ? "Pilih salah satu fakultas" : null,
                          ),
                          const SizedBox(height: 12),

                          // ✅ Fasilitas
                          const Text(
                            "Fasilitas yang Dinilai:",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          ..._fasilitas.map(
                                (f) => CheckboxListTile(
                              title: Text(f),
                              value: fasilitasDipilih.contains(f),
                              onChanged: (val) {
                                setState(() {
                                  val!
                                      ? fasilitasDipilih.add(f)
                                      : fasilitasDipilih.remove(f);
                                });
                              },
                            ),
                          ),

                          const SizedBox(height: 10),

                          // ✅ Rating
                          Text(
                            "Nilai Kepuasan: ${_rating.toStringAsFixed(1)}",
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Slider(
                            value: _rating,
                            min: 1,
                            max: 5,
                            divisions: 4,
                            activeColor: Colors.indigo,
                            onChanged: (v) => setState(() => _rating = v),
                          ),

                          const SizedBox(height: 10),

                          // ✅ Jenis Feedback
                          const Text(
                            "Jenis Feedback:",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          RadioListTile(
                            title: const Text("Saran"),
                            value: "Saran",
                            groupValue: _jenisFeedback,
                            onChanged: (v) =>
                                setState(() => _jenisFeedback = v!),
                          ),
                          RadioListTile(
                            title: const Text("Keluhan"),
                            value: "Keluhan",
                            groupValue: _jenisFeedback,
                            onChanged: (v) =>
                                setState(() => _jenisFeedback = v!),
                          ),
                          RadioListTile(
                            title: const Text("Apresiasi"),
                            value: "Apresiasi",
                            groupValue: _jenisFeedback,
                            onChanged: (v) =>
                                setState(() => _jenisFeedback = v!),
                          ),

                          const SizedBox(height: 10),

                          // ✅ Setuju
                          SwitchListTile(
                            title: const Text("Saya setuju dengan syarat & ketentuan"),
                            value: _setuju,
                            onChanged: (v) =>
                                setState(() => _setuju = v),
                          ),
                          const SizedBox(height: 20),

                          // ✅ Tombol Simpan
                          ElevatedButton.icon(
                            onPressed: () {
                              if (!_setuju) {
                                showDialog(
                                  context: context,
                                  builder: (_) => AlertDialog(
                                    title: const Text("Peringatan"),
                                    content: const Text(
                                        "Anda harus menyetujui syarat & ketentuan."),
                                    actions: [
                                      TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context),
                                          child: const Text("OK"))
                                    ],
                                  ),
                                );
                                return;
                              }

                              if (_formKey.currentState!.validate()) {
                                Navigator.pop(
                                  context,
                                  FeedbackItem(
                                    nama: _namaCtrl.text,
                                    nim: _nimCtrl.text,
                                    fakultas: _selectedFakultas!,
                                    fasilitas: fasilitasDipilih,
                                    rating: _rating,
                                    jenis: _jenisFeedback,
                                    setuju: _setuju,
                                  ),
                                );
                              }
                            },
                            icon: const Icon(Icons.save),
                            label: const Text("Simpan Feedback"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                              dark ? Colors.indigo[300] : Colors.indigo,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 30, vertical: 14),
                            ),
                          ),
                        ],
                      ),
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