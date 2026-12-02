enum JenisZakat { mal, fitrah, emas, pertanian, perdagangan, peternakan }

class ZakatModel {
  final String nama;
  final JenisZakat jenis;

  const ZakatModel({required this.nama, required this.jenis});
}
