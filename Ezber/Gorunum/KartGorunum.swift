import SwiftUI

struct KartGorunum: View {
    @EnvironmentObject private var depo: EzberDepo
    @Environment(\.tema) private var tema
    let kimlik: KartKimligi
    let bitti: (Cevap) -> Void
    @State private var acik = false
    @State private var ipucu = 0

    private var sure: Sure { depo.sure(kimlik.sure)! }
    private var ayet: Ayet { sure.ayetler[kimlik.ayet - 1] }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text(kimlik.tur.baslik).font(.headline)
                Spacer()
                Text(kimlik.tur == .yer ? "?" : "\(sure.ad) \(ayet.no)").font(.subheadline).foregroundStyle(.secondary)
            }
            soru
            if ipucu > 0 { ipucuGorunumu }
            Divider()
            if acik { cevap } else {
                HStack {
                    Button("İpucu") { ipucu += 1 }.buttonStyle(.bordered).disabled(ipucu >= enFazlaIpucu)
                    Button("Göster") { acik = true }.buttonStyle(.borderedProminent).frame(maxWidth: .infinity)
                }
            }
            Spacer(minLength: 0)
            if acik {
                HStack {
                    cevapDugmesi("Bilemedim", .red, .bilemedim)
                    cevapDugmesi("Zor", .orange, .zor)
                    cevapDugmesi("Bildim", .green, .bildim)
                }
            }
        }
        .padding()
    }

    private var enFazlaIpucu: Int { kimlik.tur == .metin ? 2 : 1 }

    @ViewBuilder private var soru: some View {
        switch kimlik.tur {
        case .metin:
            Text(ayet.meal)
            if ayet.no > 1 {
                Text("Önceki: \(sure.ayetler[ayet.no - 2].okunus)").font(.caption).foregroundStyle(.secondary)
            }
        case .meal:
            ArapcaMetin(metin: ayet.arapca)
            Text(ayet.okunus).italic()
        case .sira:
            ArapcaMetin(metin: ayet.arapca, boyut: 24)
            Text(ayet.okunus).italic()
            Text("Sonra hangi ayet gelir?").font(.callout).foregroundStyle(.secondary)
        case .yer:
            ArapcaMetin(metin: ayet.arapca, boyut: 24)
            Text(ayet.meal).font(.callout)
            Text("Hangi sûre, kaçıncı ayet?").font(.callout).foregroundStyle(.secondary)
        }
    }

    @ViewBuilder private var ipucuGorunumu: some View {
        let c = depo.cagrisim(kimlik.sure, kimlik.ayet)
        VStack(alignment: .leading, spacing: 6) {
            switch kimlik.tur {
            case .metin:
                ArapcaMetin(metin: ilkHarfler(ayet.arapca, arapca: true), boyut: 24)
                Text(ilkHarfler(ayet.okunus)).italic()
                if ipucu > 1 {
                    ForEach(c.anahtarlar) { Text("\($0.yerine): \($0.resim)").font(.callout) }
                }
            case .meal:
                Text(c.mealResmi.isEmpty ? "Çağrışım yok" : c.mealResmi)
            case .sira:
                Text(c.bag.isEmpty ? "Bağ yok" : c.bag)
            case .yer:
                let sc = depo.sureCagrisimi(kimlik.sure)
                Text(sc.adResmi.isEmpty ? "İlk harf: \(sure.ad.prefix(1))" : sc.adResmi)
            }
        }
        .font(.callout)
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(tema.kart, in: RoundedRectangle(cornerRadius: 10))
    }

    @ViewBuilder private var cevap: some View {
        switch kimlik.tur {
        case .metin:
            ArapcaMetin(metin: ayet.arapca)
            Text(ayet.okunus).italic()
        case .meal:
            Text(ayet.meal)
        case .sira:
            let sonraki = sure.ayetler[ayet.no]
            ArapcaMetin(metin: sonraki.arapca, boyut: 24)
            Text(sonraki.okunus).italic()
        case .yer:
            Text("\(sure.ad) sûresi, \(ayet.no). ayet").font(.title3.bold())
            let pegler = [depo.fonetik.peg(sure.no).map { "\(sure.no) → \($0)" },
                          depo.fonetik.peg(ayet.no).map { "\(ayet.no) → \($0)" }].compactMap { $0 }
            if !pegler.isEmpty { Text(pegler.joined(separator: " · ")).foregroundStyle(.secondary) }
        }
    }

    private func cevapDugmesi(_ ad: String, _ renk: Color, _ c: Cevap) -> some View {
        Button { bitti(c) } label: { Text(ad).frame(maxWidth: .infinity) }
            .buttonStyle(.borderedProminent).tint(renk)
    }
}

/// Bir kart kuyruğunu sırayla sorar; "Bilemedim" denen kart sona tekrar eklenir.
struct KartKuyrugu: View {
    @EnvironmentObject private var depo: EzberDepo
    @State var kuyruk: [KartKimligi]
    @State private var bilinen = 0

    var body: some View {
        if let ilk = kuyruk.first {
            VStack(spacing: 0) {
                ProgressView(value: Double(bilinen), total: Double(bilinen + kuyruk.count)).padding(.horizontal)
                ScrollView {
                    KartGorunum(kimlik: ilk) { cevap in
                        depo.cevapla(ilk, cevap)
                        kuyruk.removeFirst()
                        if cevap == .bilemedim { kuyruk.append(ilk) } else { bilinen += 1 }
                    }
                    .id("\(ilk.anahtar)-\(bilinen)-\(kuyruk.count)")
                }
            }
        } else {
            ContentUnavailableView("Bitti", systemImage: "checkmark.seal",
                                   description: Text("\(bilinen) kart tamamlandı. Allah kabul etsin."))
        }
    }
}

struct SinaGorunum: View {
    @EnvironmentObject private var depo: EzberDepo
    let sure: Sure

    var body: some View {
        // Önce ayet ayet metin + meal, sonra sıra, en son yer.
        let hepsi = depo.kartlar(sure: sure)
        let sirali = hepsi.filter { $0.tur == .metin || $0.tur == .meal }
            + hepsi.filter { $0.tur == .sira } + hepsi.filter { $0.tur == .yer }
        KartKuyrugu(kuyruk: sirali)
            .navigationTitle("Sına: \(sure.ad)")
            .temaZemini()
            .navigationBarTitleDisplayMode(.inline)
            .onAppear { depo.tekrarayaEkle(sure) }
    }
}

struct TekrarGorunum: View {
    @EnvironmentObject private var depo: EzberDepo
    @State private var oturum: [KartKimligi]?

    var body: some View {
        Group {
            if let oturum {
                KartKuyrugu(kuyruk: oturum)
                    .toolbar { Button("Bitir") { self.oturum = nil } }
            } else {
                let vade = depo.vadesiGelenler()
                if vade.isEmpty {
                    ContentUnavailableView("Bugünlük tekrar yok", systemImage: "leaf",
                                           description: Text("Bir sûreyi Sına'dan geçirince kartları burada zamanı geldikçe çıkar."))
                } else {
                    VStack(spacing: 16) {
                        Text("\(vade.count) kart seni bekliyor").font(.title3)
                        Button("Başla") { oturum = vade.shuffled() }.buttonStyle(.borderedProminent)
                    }
                }
            }
        }
        .navigationTitle("Tekrar")
        .temaZemini()
    }
}
