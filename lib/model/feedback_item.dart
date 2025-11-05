class FeedbackItem {
  String nama;
  String nim;
  String fakultas;
  List<String> fasilitas;
  double rating;
  String jenis;
  bool setuju;

  FeedbackItem({
    required this.nama,
    required this.nim,
    required this.fakultas,
    required this.fasilitas,
    required this.rating,
    required this.jenis,
    required this.setuju,
  });
}
