import io, re, glob

def rd(p):
    return io.open(p, encoding='utf-8').read()

def wr(p, s):
    io.open(p, 'w', encoding='utf-8', newline='\n').write(s)

def rep(p, old, new, count=1):
    s = rd(p)
    assert old in s, 'bulunamadi: %s :: %r' % (p, old[:60])
    wr(p, s.replace(old, new, count))

# 1) Program ic adi
rep('libs/hbb_common/src/config.rs', 'RwLock::new("RustDesk".to_owned())', 'RwLock::new("KolayBaglanti".to_owned())')

# 2) Ekran kaymasin: karsi ekran pencereye sigsin
rep('libs/hbb_common/src/config.rs',
    'keys::OPTION_VIEW_STYLE => self.get_string(key, "original", vec!["adaptive"]),',
    'keys::OPTION_VIEW_STYLE => self.get_string(key, "adaptive", vec!["original"]),')
rep('libs/hbb_common/src/config.rs',
    'self.get_string(key, "scrollauto", vec!["scrolledge", "scrollbar"])',
    'self.get_string(key, "scrollbar", vec!["scrollauto", "scrolledge"])')

# 3) Yeni ana ekran
p = 'flutter/lib/desktop/pages/desktop_home_page.dart'
rep(p, "import '../widgets/button.dart';",
    "import '../widgets/button.dart';\nimport 'package:flutter_hbb/desktop/pages/kolay_home.dart';")
rep(p, """        child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildLeftPane(context),
        if (!isIncomingOnly) const VerticalDivider(width: 1),
        if (!isIncomingOnly) Expanded(child: buildRightPane(context)),
      ],
    ));""", """        child: KolayHome(
            extra: Obx(() => buildHelpCards(stateGlobal.updateUrl.value))));""")
# RustDesk guncelleme uyarisi gosterilmesin
rep(p, "        updateUrl.isNotEmpty &&\n", "        false &&\n")

# 4) Pencere basligi
rep('flutter/lib/common.dart', "String getWindowName({WindowType? overrideType}) {\n  final name = bind.mainGetAppNameSync();",
    "String getWindowName({WindowType? overrideType}) {\n  final name = 'Kolay Bağlantı';")

# 5) Ceviri metinlerinde RustDesk yerine Kolay Baglanti (sadece gorunen metin)
pat = re.compile(r'^(\s*\("(?:[^"\\]|\\.)*",\s*")(.*)("\),?\s*)$')
n = 0
for f in glob.glob('src/lang/*.rs'):
    out = []
    for line in rd(f).split('\n'):
        m = pat.match(line)
        if m and 'RustDesk' in m.group(2):
            line = m.group(1) + m.group(2).replace('RustDesk', 'Kolay Bağlantı') + m.group(3)
            n += 1
        out.append(line)
    wr(f, '\n'.join(out))
print('ceviri satiri degisti:', n)
s = rd('src/lang/tr.rs')
for a, b in [("Kolay Bağlantı'i", "Kolay Bağlantı'yı"), ("Kolay Bağlantı'yi", "Kolay Bağlantı'yı"), ("Kolay Bağlantı'e", "Kolay Bağlantı'ya"),
             ("Kolay Bağlantı'ye", "Kolay Bağlantı'ya"), ("Kolay Bağlantı'in", "Kolay Bağlantı'nın"), ("Kolay Bağlantı'nin", "Kolay Bağlantı'nın"),
             ("Kolay Bağlantı'da", "Kolay Bağlantı'da"), ("Kolay Bağlantı'de", "Kolay Bağlantı'da"), ("Kolay Bağlantı'den", "Kolay Bağlantı'dan"), ("Kolay Bağlantı'yın", "Kolay Bağlantı'nın")]:
    s = s.replace(a, b)
wr('src/lang/tr.rs', s)

# 6) Uygulama ici logo
wr('flutter/assets/icon.svg', '''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 512 512"><defs><linearGradient id="g" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#0B3C7D"/><stop offset="1" stop-color="#1E88E5"/></linearGradient></defs><rect x="16" y="16" width="480" height="480" rx="110" fill="url(#g)"/><text x="256" y="338" font-family="Arial, Helvetica, sans-serif" font-size="230" font-weight="bold" fill="#fff" text-anchor="middle">KB</text></svg>
''')
print('marka uygulandi')
