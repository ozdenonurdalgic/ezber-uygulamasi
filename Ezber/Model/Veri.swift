import Foundation

struct Ayet: Codable, Hashable, Identifiable {
    let no: Int
    let arapca: String
    let okunus: String
    let meal: String
    var id: Int { no }
}

struct Sure: Codable, Hashable, Identifiable {
    let no: Int
    let ad: String
    let anlam: String
    let yer: String
    let ayetler: [Ayet]
    var id: Int { no }
}

/// Yerine kelime: zor Arapça kelime → sesi benzeyen Türkçe kelime → anlamla birleşen resim.
struct Anahtar: Codable, Hashable, Identifiable {
    var id = UUID()
    var kelime: String
    var yerine: String
    var resim: String

    private enum CodingKeys: String, CodingKey { case kelime, yerine, resim }
}

struct AyetCagrisimi: Codable, Hashable {
    var anahtarlar: [Anahtar] = []
    var mealResmi: String = ""
    /// Bu ayetin sahnesini sonrakine bağlayan zincir cümlesi.
    var bag: String = ""
}

struct SureCagrisimi: Codable, Hashable {
    var adResmi: String = ""
    /// Sûre numarasının peg kelimesini birinci ayete bağlayan giriş sahnesi.
    var giris: String = ""
    var ayetler: [String: AyetCagrisimi] = [:]
}

struct Fonetik: Codable {
    struct Harf: Codable, Hashable { let rakam: Int; let harfler: String; let ipucu: String }
    let harfler: [Harf]
    let pegler: [String: String]

    func peg(_ sayi: Int) -> String? { pegler[String(sayi)] }
}

enum Kaynak {
    static func yukle<T: Decodable>(_ ad: String, _ tur: T.Type) -> T {
        guard let url = Bundle(for: EzberDepo.self).url(forResource: ad, withExtension: "json"),
              let veri = try? Data(contentsOf: url),
              let deger = try? JSONDecoder().decode(T.self, from: veri)
        else { fatalError("\(ad).json okunamadı") }
        return deger
    }
}
