import Foundation

enum KartTuru: String, Codable, CaseIterable {
    case metin, meal, sira, yer

    var baslik: String {
        switch self {
        case .metin: "Metni hatırla"
        case .meal: "Meali hatırla"
        case .sira: "Sonraki ayet"
        case .yer: "Yeri hatırla"
        }
    }
}

enum Cevap: Int { case bilemedim = 1, zor = 3, bildim = 5 }

struct KartKimligi: Hashable, Codable {
    let sure: Int
    let ayet: Int
    let tur: KartTuru
    var anahtar: String { "\(sure):\(ayet):\(tur.rawValue)" }
}

/// SM-2 aralıklı tekrar durumu.
struct KartDurumu: Codable, Hashable {
    var aralik: Int = 0
    var kolaylik: Double = 2.5
    var tekrarSayisi: Int = 0
    var sonraki: Date = .now

    mutating func cevapla(_ cevap: Cevap, simdi: Date = .now) {
        let q = Double(cevap.rawValue)
        if cevap == .bilemedim {
            tekrarSayisi = 0
            aralik = 0
        } else {
            tekrarSayisi += 1
            aralik = switch tekrarSayisi {
            case 1: 1
            case 2: 6
            default: Int((Double(aralik) * kolaylik).rounded())
            }
            if cevap == .zor { aralik = max(1, aralik / 2) }
        }
        kolaylik = max(1.3, kolaylik + 0.1 - (5 - q) * (0.08 + (5 - q) * 0.02))
        // Bilemedim: aynı oturumda 10 dk sonra yeniden sorulur.
        sonraki = aralik == 0 ? simdi.addingTimeInterval(600)
            : Calendar.current.date(byAdding: .day, value: aralik, to: Calendar.current.startOfDay(for: simdi))!
    }
}
