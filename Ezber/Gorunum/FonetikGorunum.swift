import SwiftUI

/// The Memory Book'un fonetik sayı alfabesi (Türkçe uyarlama) ve peg kelimeleri.
struct FonetikGorunum: View {
    @EnvironmentObject private var depo: EzberDepo
    @State private var soru: Int?
    @State private var acik = false

    private var sayilar: [Int] { depo.fonetik.pegler.keys.compactMap(Int.init).sorted() }

    var body: some View {
        List {
            Section {
                Text("Her rakam bir ünsüze karşılık gelir. Sesli harfler ile y, h ve w sayılmaz; böylece her sayı somut bir kelimeye, o kelime de bir resme dönüşür. Sûre ve ayet numaraları bu resimlerle hikâyeye bağlanır.")
                    .font(.callout)
            }
            Section("Alfabe") {
                ForEach(depo.fonetik.harfler, id: \.rakam) { h in
                    HStack(alignment: .top) {
                        Text("\(h.rakam)").font(.title3.monospacedDigit().bold()).frame(width: 28)
                        VStack(alignment: .leading) {
                            Text(h.harfler).font(.headline)
                            Text(h.ipucu).font(.caption).foregroundStyle(.secondary)
                        }
                    }
                }
            }
            Section("Alıştırma") {
                if let soru {
                    HStack {
                        Text("\(soru)").font(.largeTitle.monospacedDigit())
                        Spacer()
                        if acik { Text(depo.fonetik.peg(soru) ?? "").font(.title2) }
                    }
                    Button(acik ? "Sonraki" : "Göster") {
                        if acik { yeniSoru() } else { acik = true }
                    }
                } else {
                    Button("Başla") { yeniSoru() }
                }
            }
            Section("Peg kelimeleri") {
                ForEach(sayilar, id: \.self) { n in
                    LabeledContent("\(n)", value: depo.fonetik.peg(n) ?? "")
                }
            }
        }
        .navigationTitle("Sayılar")
        .temaZemini()
    }

    private func yeniSoru() {
        soru = sayilar.randomElement()
        acik = false
    }
}
