# -*- coding: utf-8 -*-
"""Kısa sureleri Ezber/Veri/sureler.json olarak üretir.

Arapça → arac/arapca.txt (önce `Rscript arapca_disa.R`)
Okunuş → mealler/tr.transliteration.txt
Meal   → arac/meal/NNN.txt (kendi çevirimiz, varsa) yoksa mealler/tr.yazir.txt (Elmalılı)
"""
import csv, json, os

KOK = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..")
BURA = os.path.dirname(os.path.abspath(__file__))
SURELER = list(range(1, 115))

def oku(dosya):
    d = {}
    for satir in open(dosya, encoding="utf-8"):
        p = satir.rstrip("\n").split("|", 2)
        if len(p) == 3 and p[0].isdigit(): d[(int(p[0]), int(p[1]))] = p[2].strip()
    return d

arapca = oku(os.path.join(BURA, "arapca.txt"))
okunus = oku(os.path.join(KOK, "mealler/tr.transliteration.txt"))
meal = oku(os.path.join(KOK, "mealler/tr.yazir.txt"))
MEAL_DIZIN = os.path.join(BURA, "meal")
for ad in sorted(os.listdir(MEAL_DIZIN)) if os.path.isdir(MEAL_DIZIN) else []:
    if ad.endswith(".txt"):  # kendi çevirimiz Elmalılı'nın yerine geçer
        meal.update({(int(ad[:3]), a): m for (_, a), m in oku(os.path.join(MEAL_DIZIN, ad)).items()})
bilgi = {int(r["no"]): r for r in csv.DictReader(
    open(os.path.join(KOK, "kuran-not-uygulamasi/data/surah_list.csv"), encoding="utf-8"))}

cikti = []
for s in SURELER:
    b = bilgi[s]
    sayi = int(b["ayah_count"])
    ayetler = [{"no": a, "arapca": arapca[(s, a)], "okunus": okunus[(s, a)], "meal": meal[(s, a)]}
               for a in range(1, sayi + 1)]
    assert (s, sayi + 1) not in arapca, f"{s}: ayet sayısı tutmuyor"
    cikti.append({"no": s, "ad": b["name_tr"], "anlam": b["meaning_tr"].strip(), "yer": b["inis_yeri"], "ayetler": ayetler})

hedef = os.path.join(BURA, "..", "Ezber", "Veri", "sureler.json")
json.dump(cikti, open(hedef, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print(len(cikti), "sûre,", sum(len(c["ayetler"]) for c in cikti), "âyet →", os.path.relpath(hedef, BURA))
