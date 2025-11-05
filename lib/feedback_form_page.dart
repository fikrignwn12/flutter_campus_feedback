import 'package:flutter/material.dart';
import 'model/feedback_item.dart';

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

  void _submitForm() {
    if (!_setuju) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Peringatan"),
          content: const Text(
              "Anda harus menyetujui syarat & ketentuan sebelum mengirim feedback."),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("OK"))
          ],
        ),
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      FeedbackItem feedback = FeedbackItem(
        nama: _namaCtrl.text,
        nim: _nimCtrl.text,
        fakultas: _selectedFakultas ?? "",
        fasilitas: fasilitasDipilih,
        rating: _rating,
        jenis: _jenisFeedback,
        setuju: _setuju,
      );
      Navigator.pop(context, feedback);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            backgroundColor: Colors.greenAccent,
            content: Text("Feedback berhasil disimpan!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Form Feedback Mahasiswa")),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              elevation: 10,
              color: Colors.white.withOpacity(0.95),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const Text(
                        "Masukkan Data Feedback",
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.indigo),
                      ),
                      const SizedBox(height: 20),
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
                      DropdownButtonFormField<String>(
                        value: _selectedFakultas,
                        items: _fakultas
                            .map((f) =>
                            DropdownMenuItem(value: f, child: Text(f)))
                            .toList(),
                        onChanged: (v) => setState(() => _selectedFakultas = v),
                        decoration: const InputDecoration(
                          labelText: "Pilih Fakultas",
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) =>
                        v == null ? "Pilih salah satu fakultas" : null,
                      ),
                      const SizedBox(height: 12),
                      const Text("Fasilitas yang Dinilai:",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w500)),
                      ..._fasilitas.map((f) => CheckboxListTile(
                        title: Text(f),
                        value: fasilitasDipilih.contains(f),
                        onChanged: (val) {
                          setState(() {
                            val!
                                ? fasilitasDipilih.add(f)
                                : fasilitasDipilih.remove(f);
                          });
                        },
                      )),
                      const SizedBox(height: 8),
                      const Text("Nilai Kepuasan:",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w500)),
                      Slider(
                        value: _rating,
                        min: 1,
                        max: 5,
                        divisions: 4,
                        activeColor: Colors.indigo,
                        label: _rating.toString(),
                        onChanged: (v) => setState(() => _rating = v),
                      ),
                      const SizedBox(height: 8),
                      const Text("Jenis Feedback:",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w500)),
                      RadioListTile(
                        title: const Text("Saran"),
                        value: "Saran",
                        groupValue: _jenisFeedback,
                        onChanged: (v) => setState(() => _jenisFeedback = v!),
                      ),
                      RadioListTile(
                        title: const Text("Keluhan"),
                        value: "Keluhan",
                        groupValue: _jenisFeedback,
                        onChanged: (v) => setState(() => _jenisFeedback = v!),
                      ),
                      RadioListTile(
                        title: const Text("Apresiasi"),
                        value: "Apresiasi",
                        groupValue: _jenisFeedback,
                        onChanged: (v) => setState(() => _jenisFeedback = v!),
                      ),
                      SwitchListTile(
                        title: const Text(
                            "Saya setuju dengan syarat & ketentuan"),
                        value: _setuju,
                        onChanged: (v) => setState(() => _setuju = v),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 40, vertical: 14),
                        ),
                        onPressed: _submitForm,
                        icon: const Icon(Icons.save),
                        label: const Text("Simpan Feedback"),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}