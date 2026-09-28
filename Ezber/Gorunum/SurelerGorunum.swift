import SwiftUI

struct SurelerGorunum: View {
    @EnvironmentObject private var depo: EzberDepo

    var body: some View {
        List(depo.sureler) { sure in
            NavigationLink { SureGorunum(sure: sure) } label: {
                HStack(spacing: 14) {
                    IlerlemeHalkasi(oran: depo.ilerleme(sure), no: sure.no)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(sure.ad).font(.headline)
                        Text("\(sure.anlam) · \(sure.ayetler.count) âyet")
                            .font(.caption).foregroundStyle(.secondary)
                    }
                    Spacer()
                    let vade = depo.vadesiGelen(sure)
                    if vade > 0 {
                        Text("\(vade)").font(.caption.bold()).padding(.horizontal, 8).padding(.vertical, 3)
                            .background(.orange.opacity(0.2), in: Capsule())
                    }
                }
            }
        }
        .navigationTitle("Ezber")
        .toolbar { TemaSecici() }
        .temaZemini()
    }
}

struct SureGorunum: View {
    @EnvironmentObject private var depo: EzberDepo
    let sure: Sure

    var body: some View {
        let c = depo.sureCagrisimi(sure.no)
        List {
            Section {
                LabeledContent("Anlamı", value: sure.anlam)
                LabeledContent("Nüzul", value: sure.yer)
                LabeledContent("Âyet", value: "\(sure.ayetler.count)")
                if let peg = depo.fonetik.peg(sure.no) {
                    LabeledContent("Numara", value: "\(sure.no) → \(peg)")
                }
            }
            if !c.adResmi.isEmpty || !c.giris.isEmpty {
                Section("Giriş sahnesi") {
                    if !c.adResmi.isEmpty { Text(c.adResmi) }
                    if !c.giris.isEmpty { Text(c.giris).italic() }
                }
            }
            Section {
                NavigationLink { OgrenGorunum(sure: sure) } label: {
                    Label("Öğren — ayet ayet", systemImage: "eye")
                }
                NavigationLink { ZincirGorunum(sure: sure) } label: {
                    Label("Zincir — bütün hikâye", systemImage: "link")
                }
                NavigationLink { SinaGorunum(sure: sure) } label: {
                    Label("Sına — hatırla", systemImage: "brain.head.profile")
                }
            } footer: {
                Text(depo.tekrardaMi(sure) ? "Bu sûre tekrar programında." : "Sına'yı açınca sûre tekrar programına eklenir.")
            }
        }
        .navigationTitle(sure.ad)
        .temaZemini()
    }
}
