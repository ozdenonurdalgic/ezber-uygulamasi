# -*- coding: utf-8 -*-
"""Parti dosyalarındaki çağrışımları Ezber/Veri/cagrisimlar.json'a, PEGLER'i fonetik.json'a ekler.
Kullanım: python3 arac/cagrisim_ekle.py arac/parti1.py [arac/parti_002.py ...]
          python3 arac/cagrisim_ekle.py --kontrol arac/parti_002.py   (yalnız doğrular, yazmaz)
Parti dosyası PARTI = {sure: (adResmi, giris, {ayet: ([(kelime, yerine, resim)], mealResmi, bag)})} tanımlar;
isteğe bağlı PEGLER = {sayi: "kelime"}."""
import json, os, sys, runpy
BURA = os.path.dirname(os.path.abspath(__file__))
VERI = os.path.join(BURA, "..", "Ezber", "Veri")
sys.path.insert(0, BURA)  # parti dosyaları "from sabitler import *" yapabilsin
kontrol = "--kontrol" in sys.argv
dosyalar = [a for a in sys.argv[1:] if a != "--kontrol"]
sureler = {s["no"]: len(s["ayetler"]) for s in json.load(open(f"{VERI}/sureler.json", encoding="utf-8"))}
yol, fyol = f"{VERI}/cagrisimlar.json", f"{VERI}/fonetik.json"
hepsi = json.load(open(yol, encoding="utf-8"))
fonetik = json.load(open(fyol, encoding="utf-8"))
toplam = 0
for d in dosyalar:
    ad_alani = runpy.run_path(d)
    for s, (ad, giris, ayetler) in ad_alani["PARTI"].items():
        assert s in sureler, f"{d}: {s} sureler.json'da yok"
        assert sorted(ayetler) == list(range(1, sureler[s] + 1)), f"{d}: {s} ayetler eksik/fazla"
        hepsi[str(s)] = {"adResmi": ad, "giris": giris, "ayetler": {
            str(a): {"anahtarlar": [{"kelime": k, "yerine": y, "resim": r} for k, y, r in an], "mealResmi": m, "bag": b}
            for a, (an, m, b) in ayetler.items()}}
        toplam += 1
    for n, kelime in ad_alani.get("PEGLER", {}).items():
        eski = fonetik["pegler"].get(str(n))
        assert eski in (None, kelime), f"{d}: peg {n} zaten '{eski}'"
        cakisan = [k for k, v in fonetik["pegler"].items() if v == kelime and k != str(n)]
        assert not cakisan, f"{d}: '{kelime}' zaten {cakisan[0]} için kullanılıyor"
        fonetik["pegler"][str(n)] = kelime
if kontrol:
    print(toplam, "sûre doğru; hiçbir şey yazılmadı")
    sys.exit()
json.dump(dict(sorted(hepsi.items(), key=lambda x: int(x[0]))), open(yol, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
fonetik["pegler"] = dict(sorted(fonetik["pegler"].items(), key=lambda x: int(x[0])))
json.dump(fonetik, open(fyol, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print(toplam, "sûre eklendi; toplam", len(hepsi))
