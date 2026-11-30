import SwiftUI

struct ProfileView: View {
    @EnvironmentObject private var store: PetStore
    var body: some View {
        List {
            if let profile = store.profile {
                Section("Pet") {
                    LabeledContent("Type", value: profile.kind.rawValue)
                    LabeledContent("Breed", value: profile.breed.isEmpty ? "Not specified" : profile.breed)
                }
                Section("Owner") {
                    LabeledContent("Experience", value: profile.experience.rawValue)
                }
                Section("Your interests") {
                    ForEach(profile.interests) { interest in Text(interest.rawValue) }
                }
            }
        }
        .navigationTitle("Profile").navigationBarTitleDisplayMode(.inline)
    }
}