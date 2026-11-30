import SwiftUI

@main
struct PetCareApp: App {
    @StateObject private var store = PetStore()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(store)
                .tint(Color(red: 0.22, green: 0.48, blue: 0.40))
        }
    }
}