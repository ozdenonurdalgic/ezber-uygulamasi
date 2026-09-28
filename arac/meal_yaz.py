# -*- coding: utf-8 -*-
"""M = {sure: [ayet1, ayet2, ...]} tanımlayan dosyadan arac/meal/NNN.txt yazar.
Kullanım: python3 arac/meal_yaz.py meal_partisi.py"""
import os, sys, runpy
DIZIN = os.path.join(os.path.dirname(os.path.abspath(__file__)), "meal")
for s, ayetler in runpy.run_path(sys.argv[1])["M"].items():
    with open(os.path.join(DIZIN, f"{s:03d}.txt"), "w", encoding="utf-8") as f:
        f.writelines(f"{s}|{i}|{m}\n" for i, m in enumerate(ayetler, 1))
    print(f"{s:03d}.txt", len(ayetler), "âyet")
