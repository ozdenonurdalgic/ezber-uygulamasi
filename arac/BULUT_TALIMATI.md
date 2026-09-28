# Bulut oturumu: çağrışım yazma

Birkaç oturum aynı anda farklı sûre aralıklarında çalışıyor. Sana verilen aralığın dışına ve aşağıdaki "dokunma" listesine dokunma.

## Hazırlık
1. `git pull`
2. Oku: `CLAUDE.md`, `arac/sabitler.py`, `arac/parti2.py` (üslup + EK örneği), `arac/parti6.py`, `arac/cagrisim_ekle.py`.
3. Sûre metinleri `Ezber/Veri/sureler.json`'da (Arapça, okunuş, meal). Pegler `Ezber/Veri/fonetik.json`'da.

## Ne yazacaksın
- Aralığındaki her sûre için `arac/parti_<ilk sûre, 3 hane>.py` (ör. `parti_003.py`). Bir dosyada 1–3 sûre olsun; uzun sûre tek başına.
- Biçim parti2/parti6 ile aynı: `PARTI = {sure: (adResmi, giris, {ayet: ([(kelime, yerine, resim)], mealResmi, bag)})}`.
- Dosyanın başında `from sabitler import *`. Tekrar eden kelimelerde (yevm, insân, sümme, kellâ, mâ edrâke, nâs, şerr, kul, dîn, hayr, ilâ, emme…) sabitler.py'deki resmi kullan.
- Sabitler'de olmayan ama aralığında çok tekrar eden bir kelime çıkarsa (ör. "yâ eyyühellezîne âmenû", "inna'llâhe") onu **kendi parti dosyanda** sabit olarak tanımla; sabitler.py'yi değiştirme.
- Âyette açıkta kalan kelimeler için `EK` + `ekle(PARTI, EK)` kullanabilirsin.
- Peg eksikse (yalnız bu iki aralık): `PEGLER = {sayı: "kelime"}` o partinin dosyasına.
  - 57–66 → 45–66 oturumu. 115–286 → Bakara oturumu (âyet numaraları için).
  - Harf kodu: 0=s,z 1=t,d 2=n 3=m 4=r 5=l 6=ş,c,ç,j 7=k,g,ğ 8=f,v 9=p,b; ünlüler ve y, h sayılmaz. Somut, resmedilebilir isim.

## Kurallar
- Allah'ı, melekleri, peygamberleri ve sahâbeyi tasvir etme. "sen" izleyicidir; kıssalarda kişiyi değil nesneyi/mekânı göster (gemi, asa, kuyu, gömlek…).
- Sûre girişi: sûre pegi BÜYÜK HARFLE + numara, ör. "Bir TAY (1) …".
- Uzun âyette 2–5 anahtar; en zor ve en ayırt edici kelimeleri seç. mealResmi kısa bir sahne. `bag` sonraki âyete geçer; son âyette "".
- Her dosyadan sonra doğrula: `python3 arac/cagrisim_ekle.py --kontrol arac/parti_XXX.py`

## Dokunma
`Ezber/Veri/*.json`, `arac/sabitler.py`, başka oturumların parti dosyaları, Swift kodu. JSON'lar Mac'te toplu üretilir.

## Commit
Her parti dosyası ayrı commit: "Ezber: <sûreler> çağrışımları (derlenmedi, yalnız veri)". Push etmeden önce `git pull --rebase`; farklı dosyalar olduğu için çakışma olmaz. main'e push et.
