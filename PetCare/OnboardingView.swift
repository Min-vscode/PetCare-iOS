import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject private var store: PetStore
    @State private var experience: OwnerExperience?
    @State private var kind: PetKind?
    @State private var breed = ""
    @State private var interests = Set<CareInterest>()

    private var canContinue: Bool { experience != nil && kind != nil && !interests.isEmpty }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 26) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("A better routine\nfor your best friend.")
                            .font(.system(size: 34, weight: .bold, design: .rounded))
                        Text("A simpler way to care for your pet and share their story.")
                            .foregroundStyle(.secondary)
                    }.padding(.top, 18)

                    sectionTitle("1. How experienced are you?")
                    VStack(spacing: 10) {
                        ForEach(OwnerExperience.allCases) { item in
                            choiceRow(item.rawValue, selected: experience == item) { experience = item }
                        }
                    }

                    sectionTitle("2. Which pet do you have?")
                    HStack(spacing: 10) {
                        ForEach(PetKind.allCases) { item in
                            Button { kind = item } label: {
                                VStack(spacing: 8) {
                                    Image(systemName: icon(for: item)).font(.title2)
                                    Text(item.rawValue).font(.subheadline.weight(.semibold))
                                }
                                .frame(maxWidth: .infinity).padding(.vertical, 18)
                                .background(kind == item ? Color.accentColor.opacity(0.13) : Color(.secondarySystemBackground))
                                .overlay(RoundedRectangle(cornerRadius: 16).stroke(kind == item ? Color.accentColor : .clear, lineWidth: 1.5))
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                            }.buttonStyle(.plain)
                        }
                    }
                    if kind == .other {
                        Text("More pet types can be added as the app grows.")
                            .font(.footnote).foregroundStyle(.secondary)
                    }

                    sectionTitle("3. What breed?")
                    TextField("Enter breed (optional)", text: $breed)
                        .textInputAutocapitalization(.words).padding(14)
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 12))

                    sectionTitle("4. What would you like to do?")
                    Text("Choose all that apply.").font(.footnote).foregroundStyle(.secondary)
                    VStack(spacing: 10) {
                        ForEach(CareInterest.allCases) { item in
                            Button {
                                if interests.contains(item) { interests.remove(item) }
                                else { interests.insert(item) }
                            } label: {
                                HStack {
                                    Text(item.rawValue); Spacer()
                                    Image(systemName: interests.contains(item) ? "checkmark.circle.fill" : "circle")
                                        .foregroundStyle(interests.contains(item) ? Color.accentColor : .secondary)
                                }
                                .padding(15).background(Color(.secondarySystemBackground))
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                            }.buttonStyle(.plain)
                        }
                    }

                    Button {
                        guard let experience, let kind else { return }
                        store.completeOnboarding(PetProfile(
                            experience: experience, kind: kind,
                            breed: breed.trimmingCharacters(in: .whitespacesAndNewlines),
                            interests: Array(interests)
                        ))
                    } label: {
                        Text("Create my pet profile").fontWeight(.semibold)
                            .frame(maxWidth: .infinity).padding()
                            .background(canContinue ? Color.accentColor : Color.gray.opacity(0.35))
                            .foregroundStyle(.white).clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                    .disabled(!canContinue).padding(.top, 8)
                }.padding(20)
            }.background(Color(.systemBackground))
        }
    }

    private func sectionTitle(_ title: String) -> some View { Text(title).font(.headline) }

    private func choiceRow(_ title: String, selected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack {
                Text(title); Spacer()
                Image(systemName: selected ? "largecircle.fill.circle" : "circle")
                    .foregroundStyle(selected ? Color.accentColor : .secondary)
            }
            .padding(15).background(Color(.secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }.buttonStyle(.plain)
    }

    private func icon(for kind: PetKind) -> String {
        switch kind {
        case .dog: return "pawprint.fill"
        case .cat: return "cat.fill"
        case .other: return "sparkles"
        }
    }
}