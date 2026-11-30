import Foundation
import SwiftUI

@MainActor
final class PetStore: ObservableObject {
    @Published var profile: PetProfile? {
        didSet { save(profile, key: "pet.profile") }
    }
    @Published private(set) var events: [CareEvent] = [] {
        didSet { save(events, key: "pet.events") }
    }
    @Published var activeWalk: WalkSession? {
        didSet { save(activeWalk, key: "pet.activeWalk") }
    }

    private let defaults = UserDefaults.standard

    init() {
        profile = load(PetProfile.self, key: "pet.profile")
        events = load([CareEvent].self, key: "pet.events") ?? []
        activeWalk = load(WalkSession.self, key: "pet.activeWalk")
    }

    var hasCompletedOnboarding: Bool { profile != nil }

    func completeOnboarding(_ profile: PetProfile) {
        self.profile = profile
    }

    func record(_ type: CareEventType) {
        events.insert(CareEvent(type: type, timestamp: Date()), at: 0)
    }

    func startWalk() {
        guard activeWalk == nil else { return }
        activeWalk = WalkSession(startedAt: Date())
    }

    func finishWalk() {
        guard let walk = activeWalk else { return }
        let now = Date()
        let minutes = max(0, Int(now.timeIntervalSince(walk.startedAt) / 60))
        events.insert(CareEvent(type: .walk, timestamp: now, note: "Duration: \(minutes) min"), at: 0)
        activeWalk = nil
    }

    private func save<T: Encodable>(_ value: T?, key: String) {
        guard let value else {
            defaults.removeObject(forKey: key)
            return
        }
        if let data = try? JSONEncoder().encode(value) { defaults.set(data, forKey: key) }
    }

    private func load<T: Decodable>(_ type: T.Type, key: String) -> T? {
        guard let data = defaults.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(type, from: data)
    }
}