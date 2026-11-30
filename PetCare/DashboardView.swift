import SwiftUI

struct DashboardView: View {
    @EnvironmentObject private var store: PetStore
    private let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    header
                    Text("Quick log").font(.title2.bold())
                    LazyVGrid(columns: columns, spacing: 12) {
                        quickLogButton(.food, subtitle: "Log feeding")
                        quickLogButton(.water, subtitle: "Log water")
                        quickLogButton(.medication, subtitle: "Log medication")
                        walkButton
                    }
                    if let walk = store.activeWalk {
                        HStack(spacing: 10) {
                            Image(systemName: "figure.walk")
                            VStack(alignment: .leading, spacing: 3) {
                                Text("Walk in progress").fontWeight(.semibold)
                                Text("Started \(walk.startedAt.formatted(date: .omitted, time: .shortened))")
                                    .font(.caption).foregroundStyle(.secondary)
                            }
                            Spacer()
                            Button("Finish") { store.finishWalk() }.buttonStyle(.borderedProminent)
                        }
                        .padding().background(Color.accentColor.opacity(0.10))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                    HStack {
                        Text("Recent activity").font(.title2.bold())
                        Spacer()
                        Text("\(store.events.count) records").font(.caption).foregroundStyle(.secondary)
                    }
                    if store.events.isEmpty {
                        ContentUnavailableView("No activity yet", systemImage: "calendar",
                            description: Text("Use the quick log buttons to record your pet's care."))
                            .frame(minHeight: 170)
                    } else {
                        VStack(spacing: 0) {
                            ForEach(store.events.prefix(20)) { event in
                                ActivityRow(event: event)
                                if event.id != store.events.prefix(20).last?.id {
                                    Divider().padding(.leading, 48)
                                }
                            }
                        }
                        .padding(.horizontal, 14)
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                    careTip
                }.padding(20)
            }
            .background(Color(.systemGroupedBackground))
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink { ProfileView() } label: { Image(systemName: "person.crop.circle") }
                }
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(Date.now.formatted(.dateTime.weekday(.wide).month(.wide).day()))
                .font(.subheadline).foregroundStyle(.secondary)
            Text("Hello, pet parent").font(.largeTitle.bold())
            if let profile = store.profile {
                Text("\(profile.breed.isEmpty ? profile.kind.rawValue : profile.breed) care dashboard")
                    .foregroundStyle(.secondary)
            }
        }.frame(maxWidth: .infinity, alignment: .leading).padding(.vertical, 8)
    }

    private func quickLogButton(_ type: CareEventType, subtitle: String) -> some View {
        Button { store.record(type) } label: {
            VStack(alignment: .leading, spacing: 12) {
                Image(systemName: type.symbol).font(.title2).foregroundStyle(Color.accentColor)
                Text(type.rawValue).font(.headline)
                Text(subtitle).font(.caption).foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, minHeight: 112, alignment: .leading)
            .padding(16).background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 18))
        }.buttonStyle(.plain)
    }

    private var walkButton: some View {
        Button {
            if store.activeWalk == nil { store.startWalk() }
            else { store.finishWalk() }
        } label: {
            VStack(alignment: .leading, spacing: 12) {
                Image(systemName: "figure.walk").font(.title2).foregroundStyle(Color.accentColor)
                Text(store.activeWalk == nil ? "Walk" : "End walk").font(.headline)
                Text(store.activeWalk == nil ? "Start a walk" : "Save walk")
                    .font(.caption).foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, minHeight: 112, alignment: .leading)
            .padding(16).background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 18))
        }.buttonStyle(.plain)
    }

    private var careTip: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("Care tip", systemImage: "lightbulb.fill").font(.headline)
            Text("Keep fresh, clean water available throughout the day. Your pet's hydration needs can vary with activity, diet, and weather.")
                .font(.subheadline).foregroundStyle(.secondary)
            Text("General information only. Ask your veterinarian about your pet's individual needs.")
                .font(.caption2).foregroundStyle(.tertiary)
        }
        .padding(16).frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.accentColor.opacity(0.09)).clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

private struct ActivityRow: View {
    let event: CareEvent
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: event.type.symbol).foregroundStyle(Color.accentColor)
                .frame(width: 34, height: 34).background(Color.accentColor.opacity(0.12))
                .clipShape(Circle())
            VStack(alignment: .leading, spacing: 3) {
                Text(event.type.rawValue).fontWeight(.medium)
                if let note = event.note { Text(note).font(.caption).foregroundStyle(.secondary) }
            }
            Spacer()
            Text(event.timestamp.formatted(date: .omitted, time: .shortened))
                .font(.caption).foregroundStyle(.secondary)
        }.padding(.vertical, 12)
    }
}