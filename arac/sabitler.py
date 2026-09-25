# -*- coding: utf-8 -*-
# Tekrar eden kelimelerin ortak resimleri; her partide aynı resim kullanılır.
YEVM = ("yevm", "yevmiye (gün)", "Herkes gündeliğini almak için sıraya girmiş; o gün hesap günü.")
INSAN = ("insân", "insan", "Aynadaki sen: bu âyet sana söyleniyor.")
SUMME = ("sümme", "sümme (sonra)", "Saatin yelkovanı bir tur atıyor: 'Sonra…'")
EMME = ("emme", "amma (öyleyse)", "Bir işaret parmağı kalkıyor: 'Amma…'")
HATTA = ("hattâ", "hatta (-e kadar)", "Bir ışık çizgisi ta ufka kadar uzanıyor.")
ILA = ("ilâ", "ila (-e doğru)", "Tek yöne dönük bir yön oku.")
ELEM = ("elem", "elem (… değil mi?)", "Yüzdeki elem bir soru işaretine dönüşüyor: 'Değil mi?'")
VECEDE = ("vecede", "vecd (buldu)", "Fenerli biri sevinçle bağırıyor: 'Buldum!'")
HAYR = ("hayr", "hayır", "Üstünde 'HAYIRLI' yazan parlak bir etiket.")
BESMELE = ("bismi", "besmele", "Sayfanın en üstünde parlayan besmele.")
HAZA = ("hâzâ", "hazır (bu)", "Parmağınla gösteriyorsun: işte bu, hazır burada.")
DIN = ("dîn", "din (hesap günü)", "Kâğıtta 'hesap günü' yazıyor.")
HAMD = ("hamd", "hamd (şükür)", "Herkesin elinde 'ELHAMDÜLİLLAH' pankartı.")
MAL = ("mâl", "mal", "Torbada şıngırdayan mal.")
KUL = ("kul", "kul (de ki)", "Bir kul yüksek sesle sesleniyor.")
NAS = ("nâs", "nas(ıl) → insanlar", "Kalabalık insanlar.")
SERR = ("şerr", "şer", "Kara bir duman.")
ERAEYTE = ("era'eyte", "ara, gör", "Dürbünle bakıyorsun: 'Gördün mü?'")
KELLA = ("kellâ", "kel ala (hayır!)", "Kel hakem kırmızı kart kaldırıyor: 'HAYIR!'")
MA_EDRAKE = ("mâ edrâke", "ne dersin, ne bildin", "Omuzlarını kaldırıyorsun: 'Nereden bileyim?'")
KEZZEBE = ("kezzebe", "kezzap (yalanlamak)", "Yazının üstüne kezzap dökülüyor: yalanlama.")
CAHIM = ("cahîm", "cehennem", "Alevli, dipsiz bir çukur.")
VEYL = ("veylün yevmeizin li-l-mükezzibîn", "vay + kezzap (yalanlayanlar)", "Kezzap şişesi tutanların boynunda aynı tabela: 'O GÜN VAY HALİNE!'")

def ekle(parti, ek):
    """ek = {sure: {ayet: [anahtar, ...]}}; aynı kelime zaten varsa atlanır."""
    for s, ayetler in ek.items():
        for a, yeni in ayetler.items():
            an = parti[s][2][a][0]
            an += [k for k in yeni if k[0] not in {x[0] for x in an}]
KELLA = ("kellâ", "kel ala (hayır!)", "Kel bir hakem kırmızı kart kaldırıyor: 'HAYIR!'")
MAEDRAKE = ("mâ edrâke", "ne dersin, ne bildin", "Omuzlarını kaldırıyorsun: 'Nereden bileyim?'")
