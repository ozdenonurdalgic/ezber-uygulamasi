import SwiftUI

/// Kitaptaki link yöntemi: bütün sahneler arka arkaya tek bir hikâye.
struct ZincirGorunum: View {
    @EnvironmentObject private var depo: EzberDepo
    let sure: Sure
    @State private var metinAcik = false

    var body: some View {
        let sc = depo.sureCagrisimi(sure.no)
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                if let peg = depo.fonetik.peg(sure.no) {
                    Text("\(sure.no) → \(peg)").font(.headline)
                }
                if !sc.adResmi.isEmpty { Text(sc.adResmi) }
                if !sc.giris.isEmpty { Text(sc.giris).italic() }
                ForEach(sure.ayetler) { ayet in
                    let c = depo.cagrisim(sure.no, ayet.no)
                    HStack(alignment: .top, spacing: 12) {
                        Text("\(ayet.no)").font(.caption.bold()).frame(width: 24, height: 24)
                            .background(.green.opacity(0.2), in: Circle())
                        VStack(alignment: .leading, spacing: 6) {
                            if metinAcik {
                                ArapcaMetin(metin: ayet.arapca, boyut: 22)
                                Text(ayet.okunus).font(.callout).italic()
                            }
                            Text(c.mealResmi.isEmpty ? ayet.meal : c.mealResmi)
                            if !c.anahtarlar.isEmpty {
                                Text(c.anahtarlar.map { "\($0.kelime) → \($0.yerine)" }.joined(separator: " · "))
                                    .font(.caption).foregroundStyle(.secondary)
                            }
                            if !c.bag.isEmpty {
                                Label(c.bag, systemImage: "arrow.down").font(.callout).italic()
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Zincir")
        .temaZemini()
        .toolbar { Toggle("Metin", isOn: $metinAcik).toggleStyle(.button) }
    }
}
