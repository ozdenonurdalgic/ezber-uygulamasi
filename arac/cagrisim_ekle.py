# -*- coding: utf-8 -*-
"""Bir parti hazır çağrışımı Ezber/Veri/cagrisimlar.json'a ekler ve sureler.json'la karşılaştırır.
Kullanım: python3 arac/cagrisim_ekle.py arac/parti1.py
Parti dosyası PARTI = {sure: (adResmi, giris, {ayet: ([(kelime, yerine, resim)], mealResmi, bag)})} tanımlar."""
import json, os, sys, runpy
BURA = os.path.dirname(os.path.abspath(__file__))
VERI = os.path.join(BURA, "..", "Ezber", "Veri")
PARTI = runpy.run_path(sys.argv[1])["PARTI"]
sureler = {s["no"]: len(s["ayetler"]) for s in json.load(open(f"{VERI}/sureler.json", encoding="utf-8"))}
yol = f"{VERI}/cagrisimlar.json"
hepsi = json.load(open(yol, encoding="utf-8"))
for s, (ad, giris, ayetler) in PARTI.items():
    assert s in sureler, f"{s} sureler.json'da yok"
    assert sorted(ayetler) == list(range(1, sureler[s] + 1)), f"{s}: ayetler eksik/fazla"
    hepsi[str(s)] = {"adResmi": ad, "giris": giris, "ayetler": {
        str(a): {"anahtarlar": [{"kelime": k, "yerine": y, "resim": r} for k, y, r in an], "mealResmi": m, "bag": b}
        for a, (an, m, b) in ayetler.items()}}
json.dump(dict(sorted(hepsi.items(), key=lambda x: int(x[0]))), open(yol, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print(len(PARTI), "sûre eklendi; toplam", len(hepsi))
