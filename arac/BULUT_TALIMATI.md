Bu depodaki Kur'an ezber uygulaması için kalan bütün işi bitir:
- 2–66 arası her sûre: (1) meal çevirisi + (2) ezber çağrışımları
- 1 ve 67–114 arası her sûre: yalnız (1) meal çevirisi (çağrışımları hazır)
Sıra: 1, 2, 3 … 114. Her sûreyi bitirince commit + push et.

KALDIĞIN YERDEN DEVAM
İş uzun; oturum yarıda kalırsa aynı talimat yeniden gönderilecek. Başlarken git pull yap ve bitmiş sûreleri atla:
- arac/meal/NNN.txt varsa ve python3 arac/meal_kontrol.py arac/meal/NNN.txt hatasızsa meal bitmiş.
- Sûre numarası Ezber/Veri/cagrisimlar.json'da ya da bir arac/parti*.py dosyasının PARTI'sinde varsa çağrışım bitmiş.
Hızlandırmak istersen alt ajanlarla (subagent) aynı anda birkaç sûre yürütebilirsin; her ajan yalnız kendi sûrelerinin dosyalarına yazsın, commit/push'u sen yap.

HAZIRLIK
- Oku: CLAUDE.md, arac/sabitler.py, arac/parti2.py (üslup ve EK örneği), arac/parti6.py, arac/cagrisim_ekle.py, arac/meal_kontrol.py
- Sûre metinleri Ezber/Veri/sureler.json'da: arapca, okunus, meal (şimdilik Elmalılı; yalnız karşılaştırma için bak, kopyalama). Pegler Ezber/Veri/fonetik.json'da.

1) MEAL — kendi çevirin, Arapçadan
- Her sûre için arac/meal/<sûre no, 3 hane>.txt, ör. arac/meal/002.txt. Her satır: sure|ayet|metin, ör. 2|1|Elif Lâm Mîm.
- Kur'an'ın dili ve cümle yapısı korunur. Cümle kesik, eksik ya da yarım görünüyorsa öyle kalır; anlamı tamamlayan parantezli ek YAPMA. Yanlış: "Biz senin için (mutluluğun) göğsünü açmadık mı?" Doğru: "Senin için göğsünü açmadık mı?"
- Parantez yalnız kelime açıklaması için: kelime Türkçe değilse ya da günlük dilde kullanılmıyorsa Türkçesini parantezde kısaca ver. Ör. "takvâ (sakınma)", "hutame (kırıp geçiren)", "alak (yapışan pıhtı)". Gündelik kelimeleri (namaz, cennet, kitap, melek…) açıklama.
- "Andolsun…" gibi Türkçede doğal karşılığı olan kalıplar kullanılabilir. Yorum, tefsir, dipnot yok.
- Her dosyadan sonra: python3 arac/meal_kontrol.py arac/meal/NNN.txt

2) ÇAĞRIŞIMLAR (yalnız 2–66)
- Her 1–3 sûre için arac/parti_<ilk sûre, 3 hane>.py; uzun sûre tek başına. Biçim parti2/parti6 ile aynı:
  PARTI = {sure: (adResmi, giris, {ayet: ([(kelime, yerine, resim)], mealResmi, bag)})}
- Dosyanın başında: from sabitler import *
  Tekrar eden kelimelerde (yevm, insân, sümme, kellâ, mâ edrâke, nâs, şerr, kul, dîn, hayr, ilâ, emme…) sabitler.py'deki resmi kullan.
  Çok tekrar eden yeni ifadeleri (ör. "yâ eyyühellezîne âmenû", "inna'llâhe") sabitler.py'ye ekle ve her yerde aynısını kullan.
  Âyette açıkta kalan kelimeler için EK + ekle(PARTI, EK) kullanabilirsin.
- Sûre girişi: sûre pegi BÜYÜK HARFLE + numara, ör. "Bir TAY (1) …". Uzun âyette 2–5 anahtar: en zor, en ayırt edici kelimeler. mealResmi kısa bir sahne, kendi mealine uygun. bag sonraki âyete geçer; son âyette "".
- Eksik pegler: 57–66 (sûre numarası) ve 115–286 (âyet numarası). İlgili sûrenin parti dosyasına PEGLER = {sayı: "kelime"} olarak ekle (57–66 → o sûrelerin partisine; 115–286 → Bakara partisine).
  Harf kodu: 0=s,z 1=t,d 2=n 3=m 4=r 5=l 6=ş,c,ç,j 7=k,g,ğ 8=f,v 9=p,b; ünlüler ve y, h sayılmaz. Somut, resmedilebilir isim; mevcut peglerle çakışmasın.
- Her dosyadan sonra: python3 arac/cagrisim_ekle.py --kontrol arac/parti_XXX.py

KURALLAR
- Allah'ı, melekleri, peygamberleri ve sahâbeyi tasvir etme. "sen" izleyicidir. Kıssalarda kişiyi değil nesneyi ve mekânı göster (gemi, asa, kuyu, gömlek…).
- DOKUNMA: Ezber/Veri/*.json, Swift kodu. JSON'lar sonra Mac'te toplu üretilecek.

COMMIT
- Her sûre bitince commit: "Ezber: <sûre adı> meal ve çağrışımları (derlenmedi, yalnız veri)", sonra git pull --rebase ve main'e push.
- Bitince kısa özet: biten sûreler, eksik kalanlar (varsa), eklenen pegler ve sabitler.
