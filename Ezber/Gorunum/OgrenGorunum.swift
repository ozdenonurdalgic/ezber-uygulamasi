import SwiftUI

struct OgrenGorunum: View {
    let sure: Sure
    @State private var secili = 1

    var body: some View {
        TabView(selection: $secili) {
            ForEach(sure.ayetler) { ayet in
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        ArapcaMetin(metin: ayet.arapca, boyut: 32)
                        Text(ayet.okunus).font(.title3).italic()
                        Text(ayet.meal).font(.body)
                        CagrisimKarti(sure: sure.no, ayet: ayet.no)
                    }
                    .padding()
                }
                .tag(ayet.no)
            }
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
        .navigationTitle("\(sure.ad) \(secili)/\(sure.ayetler.count)")
        .temaZemini()
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .bottomBar) {
                HStack {
                    Button { withAnimation { secili -= 1 } } label: { Image(systemName: "chevron.left") }
                        .disabled(secili == 1)
                    Spacer()
                    Button { withAnimation { secili += 1 } } label: { Image(systemName: "chevron.right") }
                        .disabled(secili == sure.ayetler.count)
                }
            }
        }
    }
}
