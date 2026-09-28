import SwiftUI

struct IlerlemeHalkasi: View {
    let oran: Double
    let no: Int

    var body: some View {
        ZStack {
            Circle().stroke(.quaternary, lineWidth: 4)
            Circle().trim(from: 0, to: oran).stroke(.green, style: StrokeStyle(lineWidth: 4, lineCap: .round))
                .rotationEffect(.degrees(-90))
            Text("\(no)").font(.caption2.monospacedDigit())
        }
        .frame(width: 36, height: 36)
    }
}

struct ArapcaMetin: View {
    let metin: String
    var boyut: CGFloat = 28

    var body: some View {
        Text(metin)
            .font(.system(size: boyut))
            .lineSpacing(10)
            .multilineTextAlignment(.trailing)
            .frame(maxWidth: .infinity, alignment: .trailing)
            .environment(\.layoutDirection, .rightToLeft)
    }
}

/// Kademeli gizleme: her kelimenin yalnız ilk harfi (Arapçada harekesiyle birlikte).
func ilkHarfler(_ metin: String, arapca: Bool = false) -> String {
    metin.split(separator: " ").map { kelime in
        guard let ilk = kelime.first else { return "" }
        return arapca ? String(ilk) + "ـ" : String(ilk) + "…"
    }.joined(separator: " ")
}

struct CagrisimKarti: View {
    @EnvironmentObject private var depo: EzberDepo
    @Environment(\.tema) private var tema
    let sure: Int
    let ayet: Int
    var duzenlenebilir = true
    @State private var duzenle = false

    var body: some View {
        let c = depo.cagrisim(sure, ayet)
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Label(depo.ozelMi(sure, ayet) ? "Senin çağrışımın" : "Hazır çağrışım", systemImage: "lightbulb")
                    .font(.subheadline.bold())
                Spacer()
                if duzenlenebilir {
                    Button("Düzenle") { duzenle = true }.font(.subheadline)
                }
            }
            if c.anahtarlar.isEmpty && c.mealResmi.isEmpty {
                Text("Henüz çağrışım yok. Kendi resmini yaz — kişisel resim en kalıcısıdır.")
                    .font(.callout).foregroundStyle(.secondary)
            }
            ForEach(c.anahtarlar) { a in
                VStack(alignment: .leading, spacing: 2) {
                    Text("\(a.kelime) → \(a.yerine)").font(.callout.bold())
                    Text(a.resim).font(.callout)
                }
            }
            if !c.mealResmi.isEmpty {
                Text(c.mealResmi).font(.callout).padding(.top, 2)
            }
            if !c.bag.isEmpty {
                Label(c.bag, systemImage: "arrow.turn.down.right").font(.callout).italic()
                    .foregroundStyle(.secondary)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(tema.kart, in: RoundedRectangle(cornerRadius: 12))
        .sheet(isPresented: $duzenle) {
            CagrisimDuzenle(sure: sure, ayet: ayet, c: depo.cagrisim(sure, ayet))
        }
    }
}

struct CagrisimDuzenle: View {
    @EnvironmentObject private var depo: EzberDepo
    @Environment(\.dismiss) private var kapat
    let sure: Int
    let ayet: Int
    @State var c: AyetCagrisimi

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    ForEach($c.anahtarlar) { $a in
                        VStack(alignment: .leading) {
                            TextField("Arapça kelime (okunuş)", text: $a.kelime)
                            TextField("Sesi benzeyen Türkçe kelime", text: $a.yerine)
                            TextField("Resim", text: $a.resim, axis: .vertical)
                        }
                    }
                    .onDelete { c.anahtarlar.remove(atOffsets: $0) }
                    Button("Kelime ekle") { c.anahtarlar.append(Anahtar(kelime: "", yerine: "", resim: "")) }
                } header: { Text("Yerine kelimeler") }
                Section("Meal resmi") { TextField("Meali tek bir sahneye dönüştür", text: $c.mealResmi, axis: .vertical) }
                Section("Sonraki ayete bağ") { TextField("Bu sahne sonrakine nasıl bağlanır?", text: $c.bag, axis: .vertical) }
                if depo.ozelMi(sure, ayet) {
                    Section {
                        Button("Hazır çağrışıma dön", role: .destructive) {
                            depo.hazirayaDon(sure, ayet)
                            kapat()
                        }
                    }
                }
            }
            .navigationTitle("\(depo.sure(sure)?.ad ?? "") \(ayet)")
            .temaZemini()
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Vazgeç") { kapat() } }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Kaydet") {
                        depo.cagrisimKaydet(c, sure, ayet)
                        kapat()
                    }
                }
            }
        }
    }
}
