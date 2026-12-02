import 'package:flutter/material.dart';
import 'package:ujian/data/model_zakat.dart';
import 'package:ujian/presentation/detail_zakat.dart';

class ScreenZakat extends StatelessWidget {
  const ScreenZakat({super.key});

  void bukaKalkulator(BuildContext context, ZakatModel zakat) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => KalkulatorZakatScreen(zakat: zakat),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final daftarZakat = <_MenuZakat>[
      const _MenuZakat(
        zakat: ZakatModel(nama: 'Zakat Uang/Tabungan', jenis: JenisZakat.mal),
        icon: Icons.account_balance_wallet_outlined,
      ),
      const _MenuZakat(
        zakat: ZakatModel(nama: 'Zakat Fitrah', jenis: JenisZakat.fitrah),
        icon: Icons.people_alt_outlined,
      ),
      const _MenuZakat(
        zakat: ZakatModel(nama: 'Zakat Emas', jenis: JenisZakat.emas),
        icon: Icons.monetization_on_outlined,
      ),
      const _MenuZakat(
        zakat: ZakatModel(nama: 'Zakat Pertanian', jenis: JenisZakat.pertanian),
        icon: Icons.eco_outlined,
      ),
      const _MenuZakat(
        zakat: ZakatModel(
          nama: 'Zakat Perdagangan',
          jenis: JenisZakat.perdagangan,
        ),
        icon: Icons.store_outlined,
      ),
      const _MenuZakat(
        zakat: ZakatModel(
          nama: 'Zakat Peternakan',
          jenis: JenisZakat.peternakan,
        ),
        icon: Icons.pets_outlined,
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F6FC),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Kalkulator Zakat',
          style: TextStyle(
            color: Color(0xFF35245F),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(
              Icons.account_circle_outlined,
              color: Color(0xFF59418D),
              size: 28,
            ),
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF59418D), Color(0xFF9275C9)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Assalamu’alaikum 👋',
                  style: TextStyle(color: Colors.white, fontSize: 17),
                ),
                SizedBox(height: 12),
                Text(
                  'Tunaikan Zakatmu,\nSempurnakan Ibadahmu',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Pilih jenis zakat untuk mulai menghitung kewajiban zakatmu.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          const Text(
            'Pilih Jenis Zakat',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF35245F),
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            'Pilih kategori zakat yang ingin kamu hitung.',
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),

          const SizedBox(height: 20),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: daftarZakat.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 16,
              childAspectRatio: 0.85,
            ),
            itemBuilder: (context, index) {
              final item = daftarZakat[index];

              return _PilihanZakatItem(
                icon: item.icon,
                judul: item.zakat.nama,
                onTap: () {
                  bukaKalkulator(context, item.zakat);
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _MenuZakat {
  final ZakatModel zakat;
  final IconData icon;

  const _MenuZakat({required this.zakat, required this.icon});
}

class _PilihanZakatItem extends StatelessWidget {
  final IconData icon;
  final String judul;
  final VoidCallback onTap;

  const _PilihanZakatItem({
    super.key,
    required this.icon,
    required this.judul,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFEAE4F3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: const Color(0xFFF0EAF9),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, size: 32, color: const Color(0xFF7655A8)),
            ),

            const SizedBox(height: 12),

            Text(
              judul,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF35245F),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
