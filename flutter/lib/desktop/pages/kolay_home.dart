// Kolay Baglanti - SMMM Ahmet Kavak
// Sade ana ekran: solda bu bilgisayarin numarasi ve sifresi, sagda uzak bilgisayara baglanma.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hbb/common.dart';
import 'package:flutter_hbb/models/platform_model.dart';
import 'package:flutter_hbb/models/server_model.dart';
import 'package:provider/provider.dart';

const Color kbKoyu = Color(0xFF0B3C7D);
const Color kbMavi = Color(0xFF1565C0);
const Color kbAcik = Color(0xFFE8F0FB);
const Color kbZemin = Color(0xFFF3F6FA);
const Color kbYazi = Color(0xFF1F2933);
const Color kbSoluk = Color(0xFF6B7785);
const String kbFont = 'Times New Roman';

class KolayHome extends StatefulWidget {
  final Widget? extra;
  const KolayHome({Key? key, this.extra}) : super(key: key);

  @override
  State<KolayHome> createState() => _KolayHomeState();
}

class _KolayHomeState extends State<KolayHome> {
  final TextEditingController _uzakId = TextEditingController();

  @override
  void dispose() {
    _uzakId.dispose();
    super.dispose();
  }

  void _baglan({bool dosya = false}) {
    final id = _uzakId.text.replaceAll(' ', '').trim();
    if (id.isEmpty) {
      showToast('Lütfen bağlanılacak numarayı yazın');
      return;
    }
    connect(context, id, isFileTransfer: dosya);
  }

  void _kopyala(String metin) {
    Clipboard.setData(ClipboardData(text: metin));
    showToast('Kopyalandı');
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTextStyle.merge(
      style: const TextStyle(fontFamily: kbFont),
      child: Container(
      color: kbZemin,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _baslik(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(child: _buBilgisayar()),
                        const SizedBox(width: 20),
                        Expanded(child: _uzakBilgisayar()),
                      ],
                    ),
                  ),
                  if (widget.extra != null) const SizedBox(height: 12),
                  if (widget.extra != null) widget.extra!,
                ],
              ),
            ),
          ),
          _altBilgi(),
        ],
      ),
    ),
    );
  }

  Widget _baslik() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 18),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [kbKoyu, kbMavi],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text('KB',
                style: TextStyle(
                    color: kbMavi, fontSize: 20, fontWeight: FontWeight.w800)),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Kolay Bağlantı',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w700)),
                SizedBox(height: 2),
                Text('Uzaktan destek programı',
                    style: TextStyle(color: Color(0xFFCFE0F7), fontSize: 13)),
              ],
            ),
          ),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('SMMM Ahmet Kavak',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600)),
              SizedBox(height: 2),
              Text('Mali Müşavirlik',
                  style: TextStyle(color: Color(0xFFCFE0F7), fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _kart({required String baslik, required IconData ikon, required Widget icerik}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(color: Color(0x14000000), blurRadius: 12, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(ikon, color: kbMavi, size: 22),
              const SizedBox(width: 8),
              Text(baslik,
                  style: const TextStyle(
                      color: kbKoyu,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5)),
            ],
          ),
          const SizedBox(height: 4),
          const Divider(height: 20),
          icerik,
        ],
      ),
    );
  }

  Widget _buBilgisayar() {
    return ChangeNotifierProvider.value(
      value: gFFI.serverModel,
      child: Consumer<ServerModel>(builder: (context, model, child) {
        final id = model.serverId.text;
        final sifre = model.serverPasswd.text;
        return _kart(
          baslik: 'BU BİLGİSAYAR',
          ikon: Icons.computer,
          icerik: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Bağlantı Numaranız',
                  style: TextStyle(color: kbSoluk, fontSize: 13)),
              const SizedBox(height: 4),
              Row(
                children: [
                  Expanded(
                    child: SelectableText(id,
                        style: const TextStyle(
                            color: kbYazi,
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.5)),
                  ),
                  IconButton(
                    tooltip: 'Kopyala',
                    icon: const Icon(Icons.copy, color: kbSoluk, size: 20),
                    onPressed: () => _kopyala(id.replaceAll(' ', '')),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text('Şifre', style: TextStyle(color: kbSoluk, fontSize: 13)),
              const SizedBox(height: 4),
              Row(
                children: [
                  Expanded(
                    child: SelectableText(sifre,
                        style: const TextStyle(
                            color: kbYazi,
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1)),
                  ),
                  IconButton(
                    tooltip: 'Yeni şifre',
                    icon: const Icon(Icons.refresh, color: kbSoluk, size: 20),
                    onPressed: () => bind.mainUpdateTemporaryPassword(),
                  ),
                  IconButton(
                    tooltip: 'Kopyala',
                    icon: const Icon(Icons.copy, color: kbSoluk, size: 20),
                    onPressed: () => _kopyala(sifre),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: kbAcik,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                    'Size yardım edilebilmesi için bu numarayı ve şifreyi müşavirinize söyleyin.',
                    style: TextStyle(color: kbKoyu, fontSize: 12.5)),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _uzakBilgisayar() {
    return _kart(
      baslik: 'UZAK BİLGİSAYAR',
      ikon: Icons.cast_connected,
      icerik: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Bağlanılacak Numara',
              style: TextStyle(color: kbSoluk, fontSize: 13)),
          const SizedBox(height: 6),
          TextField(
            controller: _uzakId,
            style: const TextStyle(
                color: kbYazi, fontSize: 22, fontWeight: FontWeight.w600, fontFamily: kbFont),
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: '123 456 789',
              hintStyle: const TextStyle(color: Color(0xFFB8C2CC), fontFamily: kbFont),
              filled: true,
              fillColor: kbZemin,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
            onSubmitted: (_) => _baglan(),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 50,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: kbMavi,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () => _baglan(),
              icon: const Icon(Icons.login),
              label: const Text('BAĞLAN',
                  style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      fontFamily: kbFont,
                      letterSpacing: 1)),
            ),
          ),
          const SizedBox(height: 8),
          TextButton.icon(
            onPressed: () => _baglan(dosya: true),
            icon: const Icon(Icons.folder_open, color: kbMavi),
            label: const Text('Dosya Gönder / Al',
                style: TextStyle(color: kbMavi, fontFamily: kbFont)),
          ),
        ],
      ),
    );
  }

  Widget _altBilgi() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 24),
      color: Colors.white,
      child: const Row(
        children: [
          Icon(Icons.location_on, size: 16, color: kbSoluk),
          SizedBox(width: 6),
          Expanded(
            child: Text(
                'SMMM Ahmet Kavak  •  Kazım Karabekir Mah. 2031 Sk. No:2/2 Etimesgut/Ankara',
                style: TextStyle(color: kbSoluk, fontSize: 12)),
          ),
        ],
      ),
    );
  }
}
