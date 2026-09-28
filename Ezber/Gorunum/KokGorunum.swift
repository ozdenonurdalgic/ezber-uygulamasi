import SwiftUI

struct KokGorunum: View {
    @EnvironmentObject private var depo: EzberDepo
    @AppStorage("tema") private var tema = Tema.sistem

    var body: some View {
        TabView {
            NavigationStack { SurelerGorunum() }
                .tabItem { Label("Sûreler", systemImage: "book") }
            NavigationStack { TekrarGorunum() }
                .tabItem { Label("Tekrar", systemImage: "arrow.triangle.2.circlepath") }
                .badge(depo.vadesiGelenler().count)
            NavigationStack { FonetikGorunum() }
                .tabItem { Label("Sayılar", systemImage: "number") }
        }
        .environment(\.tema, tema)
        .tint(tema.vurgu)
        .preferredColorScheme(tema.sema)
    }
}
