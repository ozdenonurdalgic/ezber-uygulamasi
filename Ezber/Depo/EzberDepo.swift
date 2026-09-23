import Foundation

private struct DiskVerisi: Codable {
    var kartlar: [String: KartDurumu] = [:]
    var ozelCagrisimlar: [String: AyetCagrisimi] = [:]
}

@MainActor
final class EzberDepo: ObservableObject {
    let sureler: [Sure] = Kaynak.yukle("sureler", [Sure].self)
    let hazirCagrisimlar: [String: SureCagrisimi] = Kaynak.yukle("cagrisimlar", [String: SureCagrisimi].self)
    let fonetik: Fonetik = Kaynak.yukle("fonetik", Fonetik.self)

    @Published private(set) var kartlar: [String: KartDurumu] = [:]
    @Published private(set) var ozelCagrisimlar: [String: AyetCagrisimi] = [:]

    private let dosya = URL.documentsDirectory.appending(path: "ezber.json")

    init() {
        if let veri = try? Data(contentsOf: dosya),
           let disk = try? JSONDecoder().decode(DiskVerisi.self, from: veri) {
            kartlar = disk.kartlar
            ozelCagrisimlar = disk.ozelCagrisimlar
        }
    }

    private func kaydet() {
        let disk = DiskVerisi(kartlar: kartlar, ozelCagrisimlar: ozelCagrisimlar)
        try? JSONEncoder().encode(disk).write(to: dosya, options: .atomic)
    }

    func sure(_ no: Int) -> Sure? { sureler.first { $0.no == no } }

    // MARK: Çağrışımlar — kullanıcınınki her zaman önce gelir

    func sureCagrisimi(_ sure: Int) -> SureCagrisimi { hazirCagrisimlar[String(sure)] ?? SureCagrisimi() }

    func cagrisim(_ sure: Int, _ ayet: Int) -> AyetCagrisimi {
        ozelCagrisimlar["\(sure):\(ayet)"] ?? hazir(sure, ayet)
    }

    func hazir(_ sure: Int, _ ayet: Int) -> AyetCagrisimi {
        sureCagrisimi(sure).ayetler[String(ayet)] ?? AyetCagrisimi()
    }

    func ozelMi(_ sure: Int, _ ayet: Int) -> Bool { ozelCagrisimlar["\(sure):\(ayet)"] != nil }

    func cagrisimKaydet(_ c: AyetCagrisimi, _ sure: Int, _ ayet: Int) {
        ozelCagrisimlar["\(sure):\(ayet)"] = c == hazir(sure, ayet) ? nil : c
        kaydet()
    }

    func hazirayaDon(_ sure: Int, _ ayet: Int) {
        ozelCagrisimlar["\(sure):\(ayet)"] = nil
        kaydet()
    }

    // MARK: Kartlar

    func kartlar(sure: Sure) -> [KartKimligi] {
        sure.ayetler.flatMap { a in
            KartTuru.allCases.compactMap { tur in
                tur == .sira && a.no == sure.ayetler.count ? nil : KartKimligi(sure: sure.no, ayet: a.no, tur: tur)
            }
        }
    }

    func durum(_ k: KartKimligi) -> KartDurumu? { kartlar[k.anahtar] }

    /// Sûreyi tekrara ekler; eklenmiş kartlara dokunmaz.
    func tekrarayaEkle(_ sure: Sure) {
        for k in kartlar(sure: sure) where kartlar[k.anahtar] == nil { kartlar[k.anahtar] = KartDurumu() }
        kaydet()
    }

    func tekrardaMi(_ sure: Sure) -> Bool { kartlar(sure: sure).contains { kartlar[$0.anahtar] != nil } }

    func cevapla(_ k: KartKimligi, _ cevap: Cevap) {
        var d = kartlar[k.anahtar] ?? KartDurumu()
        d.cevapla(cevap)
        kartlar[k.anahtar] = d
        kaydet()
    }

    func vadesiGelenler(simdi: Date = .now) -> [KartKimligi] {
        sureler.flatMap { kartlar(sure: $0) }
            .filter { (kartlar[$0.anahtar]?.sonraki ?? .distantFuture) <= simdi }
    }

    func vadesiGelen(_ sure: Sure) -> Int {
        kartlar(sure: sure).filter { (kartlar[$0.anahtar]?.sonraki ?? .distantFuture) <= .now }.count
    }

    /// En az bir kez bilinmiş kartların oranı.
    func ilerleme(_ sure: Sure) -> Double {
        let hepsi = kartlar(sure: sure)
        guard !hepsi.isEmpty else { return 0 }
        return Double(hepsi.filter { (kartlar[$0.anahtar]?.tekrarSayisi ?? 0) > 0 }.count) / Double(hepsi.count)
    }
}
