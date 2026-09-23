import SwiftUI

@main
struct EzberApp: App {
    @StateObject private var depo = EzberDepo()

    var body: some Scene {
        WindowGroup {
            KokGorunum()
                .environmentObject(depo)
        }
    }
}
