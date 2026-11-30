# PetCare iOS

A native iOS pet-care app built with SwiftUI.

## Product direction

PetCare combines two ideas:

1. **Everyday care tracking** — one-tap food, water, medication, and walk records. Timestamps are captured automatically when a user taps an action.
2. **A shared pet space** — a private, multi-person home for each pet, where invited family members, friends, or partners can add photos, diary entries, care updates, and location memories.

## Core experience

- Onboarding: owner experience, pet type (dog/cat/other), breed, and interests.
- Pet dashboard: quick care actions and a chronological activity feed.
- Pet journal: photos, captions, diary entries, dates, times, and optional locations.
- Shared access: invite people to a pet space with a short-lived invitation code.
- Local services and community: later product phases.

## Sharing and privacy principles

- Each person signs in with their own account; never share account passwords.
- A pet space belongs to its creator and can have multiple invited members.
- Invitation codes should be random, expiring, single-use by default, and revocable.
- The backend must validate membership and role permissions for every read/write.
- Location sharing is opt-in and granular. Journal locations are user-selected; live location tracking is a separate, explicit feature.
- Members can leave a space; owners can remove members and transfer ownership through a controlled flow.

## Technology

- iOS client: SwiftUI, Swift, iOS 17+.
- Local prototype persistence: Codable + UserDefaults.
- Production collaboration requires a backend (authentication, database, photo storage, invitation-code redemption, access rules, and push notifications). Local UserDefaults alone cannot synchronize data between devices.

## Repository layout

```
PetCare-iOS/
├── PetCare/
│   ├── PetCareApp.swift
│   ├── Models.swift
│   ├── PetStore.swift
│   ├── RootView.swift
│   ├── OnboardingView.swift
│   ├── DashboardView.swift
│   └── ProfileView.swift
├── docs/
│   └── PRODUCT_SPEC.md
├── .gitignore
└── README.md
```

## Getting started

1. Open Xcode and create an **iOS App** project named `PetCare`, using **SwiftUI** and **Swift**.
2. Set the deployment target to iOS 17 or later.
3. Add the Swift files from `PetCare/` to the Xcode target.
4. Build and run on an iPhone simulator.

The initial SwiftUI files are a prototype starter, not a production-ready collaborative app. The shared-space feature requires backend integration before real multi-device sharing works.

## Development roadmap

- [x] Define product direction and initial SwiftUI prototype structure.
- [x] Define shared pet-space and invitation-code requirements.
- [ ] Commit and validate the SwiftUI starter in Xcode.
- [ ] Add pet journal: photo, diary, date/time, and optional location.
- [ ] Add account authentication and shared pet spaces.
- [ ] Add secure invitation-code creation and redemption.
- [ ] Add member roles, removal, leaving, and ownership transfer.
- [ ] Add reminders, curated care tips, local services, and community features.
