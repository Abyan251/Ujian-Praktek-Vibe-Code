import 'package:flutter/material.dart';
import 'package:ujian/data/model_zakat.dart';

class KalkulatorZakatScreen extends StatefulWidget {
  final ZakatModel zakat;

  const KalkulatorZakatScreen({super.key, required this.zakat});

  @override
  State<KalkulatorZakatScreen> createState() => _KalkulatorZakatScreenState();
}

class _KalkulatorZakatScreenState extends State<KalkulatorZakatScreen> {
  // CONTROLLER
  final uangController = TextEditingController();
  final hargaEmasMalController = TextEditingController();

  final jumlahOrangController = TextEditingController();
  final nilaiFitrahController = TextEditingController();

  final beratEmasController = TextEditingController();
  final hargaEmasController = TextEditingController();

  final hasilPanenController = TextEditingController();

  final persediaanController = TextEditingController();
  final kasController = TextEditingController();
  final piutangController = TextEditingController();
  final utangPendekController = TextEditingController();
  final hargaEmasDagangController = TextEditingController();

  final jumlahTernakController = TextEditingController();

  // STATUS
  bool haulMal = false;
  bool haulEmas = false;
  bool haulDagang = false;
  bool haulTernak = false;

  String metodeFitrah = 'uang';
  String metodePengairan = 'hujan';
  String jenisTernak = 'kambing';
  String pemeliharaanTernak = 'digembalakan';

  String hasil = '';

  // MEMBACA ANGKA
  double? bacaAngka(TextEditingController controller) {
    return double.tryParse(controller.text.trim().replaceAll(',', '.'));
  }

  // PESAN
  void tampilkanPesan(String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
  }

  void tampilkanHasil(String nilai) {
    setState(() {
      hasil = nilai;
    });
  }

  // TEXT FIELD
  Widget inputAngka(
    String label,
    TextEditingController controller, {
    String? satuan,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: label,
          suffixText: satuan,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  // DROPDOWN
  Widget pilihan(
    String label,
    String nilai,
    List<DropdownMenuItem<String>> items,
    ValueChanged<String?> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<String>(
        value: nilai,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        items: items,
        onChanged: onChanged,
      ),
    );
  }

  // FORM SESUAI JENIS ZAKAT
  List<Widget> buatForm() {
    switch (widget.zakat.jenis) {
      // ZAKAT UANG DAN TABUNGAN
      case JenisZakat.mal:
        return [
          inputAngka('Total uang dan tabungan', uangController, satuan: 'Rp'),

          inputAngka(
            'Harga buyback emas per gram',
            hargaEmasMalController,
            satuan: 'Rp',
          ),

          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Sudah mencapai haul satu tahun Hijriah'),
            value: haulMal,
            onChanged: (value) {
              setState(() {
                haulMal = value ?? false;
              });
            },
          ),

          const Text(
            'Nisab dihitung otomatis sebesar 85 gram emas. '
            'Masukkan nilai harta pada waktu perhitungan haul.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ];

      // ZAKAT FITRAH
      case JenisZakat.fitrah:
        return [
          inputAngka('Jumlah orang', jumlahOrangController, satuan: 'orang'),

          pilihan(
            'Metode pembayaran',
            metodeFitrah,
            const [
              DropdownMenuItem(value: 'uang', child: Text('Uang')),
              DropdownMenuItem(value: 'beras', child: Text('Beras')),
            ],
            (value) {
              setState(() {
                metodeFitrah = value ?? 'uang';
                hasil = '';
              });
            },
          ),

          if (metodeFitrah == 'uang')
            inputAngka(
              'Nilai zakat per orang',
              nilaiFitrahController,
              satuan: 'Rp',
            ),

          if (metodeFitrah == 'beras')
            const Text(
              'Standar input beras: 2,5 kg per orang '
              'atau 3,5 liter makanan pokok. '
              'Kalkulator ini memakai satuan kilogram.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
        ];

      // ZAKAT EMAS
      case JenisZakat.emas:
        return [
          inputAngka(
            'Berat emas milik sendiri',
            beratEmasController,
            satuan: 'gram',
          ),

          inputAngka(
            'Harga buyback emas per gram',
            hargaEmasController,
            satuan: 'Rp',
          ),

          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Sudah mencapai haul satu tahun Hijriah'),
            value: haulEmas,
            onChanged: (value) {
              setState(() {
                haulEmas = value ?? false;
              });
            },
          ),

          const Text(
            'Acuan nisab adalah 85 gram emas. '
            'Form ini ditujukan untuk emas simpanan. '
            'Perhiasan yang dipakai sehari-hari dapat memiliki '
            'ketentuan berbeda menurut pendapat fikih.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ];

      // ZAKAT PERTANIAN
      case JenisZakat.pertanian:
        return [
          inputAngka('Hasil panen gabah', hasilPanenController, satuan: 'kg'),

          pilihan(
            'Metode pengairan',
            metodePengairan,
            const [
              DropdownMenuItem(
                value: 'hujan',
                child: Text('Tadah hujan / alami'),
              ),
              DropdownMenuItem(
                value: 'irigasi',
                child: Text('Irigasi berbiaya'),
              ),
            ],
            (value) {
              setState(() {
                metodePengairan = value ?? 'hujan';
                hasil = '';
              });
            },
          ),

          const Text(
            'Nisab tetap: 653 kg gabah. '
            'Zakat dikeluarkan ketika panen, bukan setelah satu tahun.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ];

      // ZAKAT PERDAGANGAN
      case JenisZakat.perdagangan:
        return [
          inputAngka(
            'Nilai persediaan barang dagang',
            persediaanController,
            satuan: 'Rp',
          ),

          inputAngka(
            'Kas dan saldo rekening usaha',
            kasController,
            satuan: 'Rp',
          ),

          inputAngka(
            'Piutang yang dapat ditagih',
            piutangController,
            satuan: 'Rp',
          ),

          inputAngka(
            'Utang jangka pendek',
            utangPendekController,
            satuan: 'Rp',
          ),

          inputAngka(
            'Harga buyback emas per gram',
            hargaEmasDagangController,
            satuan: 'Rp',
          ),

          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Sudah mencapai haul satu tahun Hijriah'),
            value: haulDagang,
            onChanged: (value) {
              setState(() {
                haulDagang = value ?? false;
              });
            },
          ),

          const Text(
            'Nisab otomatis dihitung dari 85 gram emas. '
            'Utang yang dimasukkan adalah kewajiban jangka pendek.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ];

      // ZAKAT PETERNAKAN
      case JenisZakat.peternakan:
        return [
          pilihan(
            'Jenis hewan',
            jenisTernak,
            const [
              DropdownMenuItem(
                value: 'kambing',
                child: Text('Kambing / Domba'),
              ),
              DropdownMenuItem(value: 'sapi', child: Text('Sapi / Kerbau')),
              DropdownMenuItem(value: 'unta', child: Text('Unta')),
              DropdownMenuItem(value: 'kuda', child: Text('Kuda')),
            ],
            (value) {
              setState(() {
                jenisTernak = value ?? 'kambing';
              });
            },
          ),

          pilihan(
            'Cara pemeliharaan',
            pemeliharaanTernak,
            const [
              DropdownMenuItem(
                value: 'digembalakan',
                child: Text('Digembalakan'),
              ),
              DropdownMenuItem(
                value: 'kandang',
                child: Text('Dipelihara di kandang'),
              ),
            ],
            (value) {
              setState(() {
                pemeliharaanTernak = value ?? 'digembalakan';
              });
            },
          ),

          inputAngka('Jumlah hewan', jumlahTernakController, satuan: 'ekor'),

          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Sudah mencapai haul satu tahun'),
            value: haulTernak,
            onChanged: (value) {
              setState(() {
                haulTernak = value ?? false;
              });
            },
          ),

          const Text(
            'Kalkulator belum mengeluarkan angka zakat ternak. '
            'Nisab dan kadar harus dicocokkan dengan tabel '
            'sesuai jenis hewan.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ];
    }
  }

  // LOGIKA PERHITUNGAN
  void hitungZakat() {
    switch (widget.zakat.jenis) {
      // UANG DAN TABUNGAN
      case JenisZakat.mal:
        final uang = bacaAngka(uangController);
        final hargaEmas = bacaAngka(hargaEmasMalController);

        if (uang == null || hargaEmas == null || uang < 0 || hargaEmas <= 0) {
          tampilkanPesan('Masukkan jumlah uang dan harga emas yang valid.');
          return;
        }

        final nisab = 85 * hargaEmas;

        if (!haulMal) {
          tampilkanHasil('Belum mencapai haul satu tahun Hijriah.');
        } else if (uang < nisab) {
          tampilkanHasil(
            'Belum mencapai nisab Rp ${nisab.toStringAsFixed(0)}.',
          );
        } else {
          final zakat = uang * 0.025;

          tampilkanHasil(
            'Nisab: Rp ${nisab.toStringAsFixed(0)}\n'
            'Zakat: Rp ${zakat.toStringAsFixed(0)}',
          );
        }
        break;

      // FITRAH
      case JenisZakat.fitrah:
        final jumlah = int.tryParse(jumlahOrangController.text.trim());

        if (jumlah == null || jumlah <= 0) {
          tampilkanPesan('Masukkan jumlah orang yang valid.');
          return;
        }

        if (metodeFitrah == 'beras') {
          final totalBeras = jumlah * 2.5;

          tampilkanHasil(
            'Total zakat fitrah: '
            '${totalBeras.toStringAsFixed(2)} kg beras.',
          );
        } else {
          final nilai = bacaAngka(nilaiFitrahController);

          if (nilai == null || nilai <= 0) {
            tampilkanPesan('Masukkan nilai zakat per orang.');
            return;
          }

          final total = jumlah * nilai;

          tampilkanHasil('Total zakat fitrah: Rp ${total.toStringAsFixed(0)}');
        }
        break;

      // EMAS
      case JenisZakat.emas:
        final berat = bacaAngka(beratEmasController);
        final harga = bacaAngka(hargaEmasController);

        if (berat == null || harga == null || berat < 0 || harga <= 0) {
          tampilkanPesan('Masukkan berat dan harga emas yang valid.');
          return;
        }

        if (!haulEmas) {
          tampilkanHasil('Belum mencapai haul satu tahun Hijriah.');
        } else if (berat < 85) {
          tampilkanHasil('Belum mencapai nisab 85 gram emas.');
        } else {
          final zakat = berat * harga * 0.025;

          tampilkanHasil('Zakat emas: Rp ${zakat.toStringAsFixed(0)}');
        }
        break;

      // PERTANIAN
      case JenisZakat.pertanian:
        final panen = bacaAngka(hasilPanenController);

        if (panen == null || panen < 0) {
          tampilkanPesan('Masukkan hasil panen yang valid.');
          return;
        }

        if (panen < 653) {
          tampilkanHasil('Belum mencapai nisab 653 kg gabah.');
        } else {
          final tarif = metodePengairan == 'hujan' ? 0.10 : 0.05;

          final zakat = panen * tarif;

          tampilkanHasil(
            'Kadar zakat: ${(tarif * 100).toStringAsFixed(0)}%\n'
            'Zakat pertanian: ${zakat.toStringAsFixed(2)} kg gabah.',
          );
        }
        break;

      // PERDAGANGAN
      case JenisZakat.perdagangan:
        final persediaan = bacaAngka(persediaanController);
        final kas = bacaAngka(kasController);
        final piutang = bacaAngka(piutangController);
        final utang = bacaAngka(utangPendekController);
        final hargaEmas = bacaAngka(hargaEmasDagangController);

        if (persediaan == null ||
            kas == null ||
            piutang == null ||
            utang == null ||
            hargaEmas == null ||
            persediaan < 0 ||
            kas < 0 ||
            piutang < 0 ||
            utang < 0 ||
            hargaEmas <= 0) {
          tampilkanPesan('Periksa kembali seluruh input perdagangan.');
          return;
        }

        final asetBersih = persediaan + kas + piutang - utang;

        final nisab = 85 * hargaEmas;

        if (!haulDagang) {
          tampilkanHasil('Belum mencapai haul satu tahun Hijriah.');
        } else if (asetBersih < nisab) {
          tampilkanHasil(
            'Aset bersih belum mencapai nisab '
            'Rp ${nisab.toStringAsFixed(0)}.',
          );
        } else {
          final zakat = asetBersih * 0.025;

          tampilkanHasil(
            'Aset bersih: Rp ${asetBersih.toStringAsFixed(0)}\n'
            'Nisab: Rp ${nisab.toStringAsFixed(0)}\n'
            'Zakat perdagangan: Rp ${zakat.toStringAsFixed(0)}',
          );
        }
        break;

      // PETERNAKAN
      case JenisZakat.peternakan:
        final jumlah = int.tryParse(jumlahTernakController.text.trim());

        if (jumlah == null || jumlah <= 0) {
          tampilkanPesan('Masukkan jumlah hewan yang valid.');
          return;
        }

        if (pemeliharaanTernak == 'kandang') {
          tampilkanHasil(
            'Menurut PMA Nomor 52 Tahun 2014, '
            'ternak yang dipelihara di kandang dikategorikan '
            'sebagai zakat perniagaan. '
            'Perhitungannya perlu menggunakan data usaha.',
          );
        } else if (!haulTernak) {
          tampilkanHasil('Belum mencapai haul satu tahun.');
        } else {
          tampilkanHasil(
            'Data ternak berhasil dimasukkan. '
            'Perhitungan belum diaktifkan karena tabel nisab '
            'dan kadar untuk jenis ternak ini belum diverifikasi.',
          );
        }
        break;
    }
  }

  // MEMBERSIHKAN CONTROLLER
  @override
  void dispose() {
    uangController.dispose();
    hargaEmasMalController.dispose();

    jumlahOrangController.dispose();
    nilaiFitrahController.dispose();

    beratEmasController.dispose();
    hargaEmasController.dispose();

    hasilPanenController.dispose();

    persediaanController.dispose();
    kasController.dispose();
    piutangController.dispose();
    utangPendekController.dispose();
    hargaEmasDagangController.dispose();

    jumlahTernakController.dispose();

    super.dispose();
  }

  // TAMPILAN
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F6FC),

      appBar: AppBar(
        title: Text(
          widget.zakat.nama,
          style: const TextStyle(
            color: Color(0xFF35245F),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF35245F),
        elevation: 0,
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            widget.zakat.nama,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF35245F),
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Masukkan data sesuai jenis zakat yang ingin dihitung.',
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),

          const SizedBox(height: 24),

          ...buatForm(),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: hitungZakat,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF7655A8),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Hitung Zakat',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          if (hasil.isNotEmpty) ...[
            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFEAE4F3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Hasil Perhitungan',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF35245F),
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    hasil,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF7655A8),
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
