import Foundation

enum PetKind: String, CaseIterable, Identifiable, Codable {
    case dog = "Dog"
    case cat = "Cat"
    case other = "Other"
    var id: String { rawValue }
}

enum OwnerExperience: String, CaseIterable, Identifiable, Codable {
    case firstTime = "First-time owner"
    case experienced = "Experienced owner"
    var id: String { rawValue }
}

enum CareInterest: String, CaseIterable, Identifiable, Codable {
    case tips = "Care tips"
    case tracking = "Food, water & medication tracking"
    case community = "Connect with other owners"
    case services = "Find local pet services"
    var id: String { rawValue }
}

enum CareEventType: String, CaseIterable, Codable, Identifiable {
    case food = "Food"
    case water = "Water"
    case medication = "Medication"
    case walk = "Walk"
    var id: String { rawValue }
    var symbol: String {
        switch self {
        case .food: return "fork.knife"
        case .water: return "drop.fill"
        case .medication: return "pills.fill"
        case .walk: return "figure.walk"
        }
    }
}

struct PetProfile: Codable {
    var experience: OwnerExperience
    var kind: PetKind
    var breed: String
    var interests: [CareInterest]
}

struct CareEvent: Codable, Identifiable {
    var id = UUID()
    var type: CareEventType
    var timestamp: Date
    var note: String? = nil
}

struct WalkSession: Codable {
    var startedAt: Date
}