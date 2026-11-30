import SwiftUI

struct RootView: View {
    @EnvironmentObject private var store: PetStore
    var body: some View {
        Group {
            if store.hasCompletedOnboarding { DashboardView() }
            else { OnboardingView() }
        }
    }
}