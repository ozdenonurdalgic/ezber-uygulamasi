import SwiftUI

/// Uygulama teması: zemin, çağrışım kartı ve vurgu rengi.
enum Tema: String, CaseIterable, Identifiable {
    case sistem, krem, gece, zumrut, gul, deniz
    var id: String { rawValue }

    var ad: String {
        switch self {
        case .sistem: "Sistem"
        case .krem: "Krem (logo)"
        case .gece: "Gece"
        case .zumrut: "Zümrüt"
        case .gul: "Gül"
        case .deniz: "Deniz"
        }
    }

    /// nil: telefonun açık/koyu ayarına uyar.
    var sema: ColorScheme? {
        switch self {
        case .sistem: nil
        case .gece: .dark
        default: .light
        }
    }

    var vurgu: Color {
        switch self {
        case .sistem: .accentColor
        case .krem: Color(hex: 0x1F2B48)
        case .gece: Color(hex: 0xD9B45A)
        case .zumrut: Color(hex: 0x1E7A5A)
        case .gul: Color(hex: 0xB0476A)
        case .deniz: Color(hex: 0x2A6F97)
        }
    }

    /// nil: sistemin varsayılan zemini.
    var zemin: Color? {
        switch self {
        case .sistem: nil
        case .krem: Color(hex: 0xF2EAE3)
        case .gece: Color(hex: 0x12161F)
        case .zumrut: Color(hex: 0xEEF5F0)
        case .gul: Color(hex: 0xFAEFF1)
        case .deniz: Color(hex: 0xEDF4F8)
        }
    }

    var kart: Color {
        switch self {
        case .sistem: .yellow.opacity(0.12)
        case .gece: Color(hex: 0x1E2533)
        default: vurgu.opacity(0.08)
        }
    }
}

extension Color {
    init(hex: UInt32) {
        self.init(red: Double((hex >> 16) & 0xFF) / 255, green: Double((hex >> 8) & 0xFF) / 255, blue: Double(hex & 0xFF) / 255)
    }
}

private struct TemaAnahtari: EnvironmentKey { static let defaultValue = Tema.sistem }

extension EnvironmentValues {
    var tema: Tema {
        get { self[TemaAnahtari.self] }
        set { self[TemaAnahtari.self] = newValue }
    }
}

private struct TemaZemini: ViewModifier {
    @Environment(\.tema) private var tema
    func body(content: Content) -> some View {
        if let zemin = tema.zemin {
            content.scrollContentBackground(.hidden).background(zemin.ignoresSafeArea())
        } else {
            content
        }
    }
}

extension View {
    /// Liste/kaydırma ekranlarının zeminini temaya boyar.
    func temaZemini() -> some View { modifier(TemaZemini()) }
}

/// Sûreler ekranının araç çubuğundaki tema seçici.
struct TemaSecici: View {
    @AppStorage("tema") private var secili = Tema.sistem
    var body: some View {
        Menu {
            Picker("Tema", selection: $secili) {
                ForEach(Tema.allCases) { Text($0.ad).tag($0) }
            }
        } label: { Image(systemName: "paintpalette") }
    }
}
