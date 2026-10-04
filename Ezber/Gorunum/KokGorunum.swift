import SwiftUI

struct KokGorunum: View {
    @EnvironmentObject private var depo: EzberDepo
    @AppStorage("tema") private var tema = Tema.sistem
    /// Uygulama kapatılıp açılınca aynı sekmeden devam edilsin.
    @AppStorage("sekme") private var sekme = 0

    var body: some View {
        TabView(selection: $sekme) {
            NavigationStack { SurelerGorunum() }
                .tabItem { Label("Sûreler", systemImage: "book") }
                .tag(0)
            NavigationStack { TekrarGorunum() }
                .tabItem { Label("Tekrar", systemImage: "arrow.triangle.2.circlepath") }
                .badge(depo.vadesiGelenler().count)
                .tag(1)
            NavigationStack { FonetikGorunum() }
                .tabItem { Label("Sayılar", systemImage: "number") }
                .tag(2)
        }
        .environment(\.tema, tema)
        .tint(tema.vurgu)
        .preferredColorScheme(tema.sema)
    }
}
