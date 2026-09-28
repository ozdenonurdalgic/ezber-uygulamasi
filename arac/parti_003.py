# -*- coding: utf-8 -*-
# Sûre 3: iki parçadan birleşir (arac/parca/003_a.py, 003_b.py). Resimler hatırlatıcıdır; Allah'ı, melekleri ve peygamberleri tasvir etmez.
import os, runpy
from sabitler import *
_P = os.path.join(os.path.dirname(os.path.abspath(__file__)), "parca")
_a = runpy.run_path(os.path.join(_P, "003_a.py"))
_b = runpy.run_path(os.path.join(_P, "003_b.py"))
PARTI = {3: (_a["AD"], _a["GIRIS"], {**_a["AYETLER"], **_b["AYETLER"]})}
