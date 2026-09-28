# -*- coding: utf-8 -*-
"""Kendi meal dosyalarını doğrular: arac/meal/NNN.txt, her satır "sure|ayet|metin", sûrenin bütün âyetleri.
Kullanım: python3 arac/meal_kontrol.py arac/meal/002.txt [...]"""
import json, os, re, sys
VERI = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Ezber", "Veri")
sayi = {s["no"]: len(s["ayetler"]) for s in json.load(open(f"{VERI}/sureler.json", encoding="utf-8"))}
for d in sys.argv[1:]:
    s = int(os.path.basename(d)[:3])
    satirlar = [l.rstrip("\n").split("|", 2) for l in open(d, encoding="utf-8") if l.strip()]
    assert all(len(p) == 3 and int(p[0]) == s and p[2].strip() for p in satirlar), f"{d}: biçim 'sure|ayet|metin' değil"
    assert [int(p[1]) for p in satirlar] == list(range(1, sayi[s] + 1)), f"{d}: âyetler eksik/fazla/sırasız"
    uzun = [p[1] for p in satirlar if re.search(r"\([^)]{40,}\)", p[2])]
    assert not uzun, f"{d}: uzun parantez (açıklama değil ek gibi) → âyet {', '.join(uzun)}"
    print(d, "doğru,", len(satirlar), "âyet")
