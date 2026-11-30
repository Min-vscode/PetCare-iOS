# App Store Review Compliance Review

Review date: 2026-11-30

Reference: https://developer.apple.com/app-store/review/guidelines/

## Executive assessment

**Current state: prototype only; not ready for App Store submission.**

The repository currently contains a small SwiftUI starter with local-only onboarding, pet profile preferences, one-tap care logs, and a basic activity list. It does not currently implement accounts, photo uploads, diary posts, location collection, invitation codes, shared pet spaces, public community feeds, payments, or advertising.

No obvious App Store policy violation is apparent in the small prototype source reviewed. This is not an approval guarantee and the source has not been compiled or tested in Xcode. The repository does not yet contain an Xcode project or a release binary.

The intended shared pet timeline introduces user-generated content and account-based features. Those must be implemented with the controls below before submission.

## Findings by guideline

### 1.2 — User-Generated Content (future feature: high priority)

The planned shared photo and diary timeline allows users to upload and share content, even if each pet space is private to invited members. Build in:
- Content filtering appropriate to the content types supported.
- A visible report-content flow and a process for timely review/action.
- A block-user mechanism. For a private pet space, also let owners remove members and revoke invitations.
- Published support contact information.
- Moderation tools and an auditable moderation process.

Do not launch the shared timeline without these controls. If a broader public community feed is added later, moderation and abuse prevention need to scale accordingly.

### 5.1.1 — Privacy policy, consent, data minimization, account deletion

Before release:
- Publish a privacy policy and link it both in App Store Connect metadata and inside the app.
- Explain collection, use, third-party processing, retention, deletion, and how users withdraw consent.
- Request only data needed for the feature being used.
- Use the system photo picker rather than broad photo-library access where possible.
- If accounts can be created, provide account deletion initiated from inside the app. Explain what happens to shared pet records when an account is deleted; do not silently orphan or erase the pet's shared history.
- Provide a login-free path for features that do not genuinely require an account. Shared cloud collaboration can require authentication when a user creates or joins a shared space.

### 5.1.2 — Data use and sharing

- Explain that photos, diary entries, and care logs are shared with members of that pet's shared space.
- Obtain explicit user consent before sharing personal data with third parties or using it for a new purpose.
- Do not require location, notifications, or tracking permissions to use unrelated core features.
- Make sharing scope visible before publishing a journal entry.

### 5.1.5 — Location Services

- Location tagging must be optional and requested only when a user chooses to add a location.
- Explain why location is requested before the system permission prompt.
- Offer manual place entry if location permission is declined.
- Do not implement background/live tracking in the initial release.
- Distinguish a manually tagged photo location from live location sharing.

### 1.4.1 — Health/medical claims

Pet care tips and medication logs should be presented as organizational tools, not veterinary diagnosis or treatment. Avoid unverified dosage recommendations or claims of medical accuracy. Include appropriate advice to consult a veterinarian for medical decisions.

### 4.8 — Login Services

If a third-party/social login provider is used for the primary account (for example, Google), provide an equivalent privacy-preserving login option meeting Apple's requirements, commonly Sign in with Apple. This additional option is not required if the app uses only its own account system.

### 2.1 and 2.3 — Completeness and accurate metadata

Before submission:
- Test the app on supported devices and resolve crashes/obvious bugs.
- Provide App Review full access to account-based functionality, including a working demo account or approved full-featured demo mode.
- Keep backend services active during review.
- Provide clear review notes explaining invitation codes, roles, shared timeline behavior, and any non-obvious features.
- Ensure screenshots, description, privacy disclosures, and feature claims match the shipped build.

### 3.1 — Payments (only if monetization is added)

If paid digital features or subscriptions are introduced, use StoreKit / in-app purchase unless a specific guideline exception applies. Purchases of physical goods or real-world services, such as a grooming appointment, follow the applicable physical-goods/services rules.

### 4.2 — Minimum functionality

The app should provide a polished, useful native experience beyond a basic list of links or a thin website wrapper. The combination of shared pet timeline, care logging, and meaningful pet-specific tools can support this, but the finished app must be functional and differentiated.

## Code-level review of current repository

Reviewed:
- PetCare/PetCareApp.swift
- PetCare/Models.swift
- PetCare/PetStore.swift
- PetCare/RootView.swift
- PetCare/OnboardingView.swift
- PetCare/DashboardView.swift
- PetCare/ProfileView.swift

Current observations:
- Local persistence uses UserDefaults. This is suitable only for a single-device prototype; it is not shared cloud storage.
- There is no authentication, membership model, backend authorization, invitation-code service, photo storage, journal, or location implementation yet.
- The current profile model does not include a pet name, although the product specification describes one. Add a pet name before treating onboarding as complete.
- There is no in-app account deletion because account creation does not exist yet. This becomes mandatory if account creation is added.
- There is no report/block/moderation workflow because user-generated content is not implemented yet. These become launch requirements for the shared timeline.
- The current care tip is general wording and includes a veterinarian caveat. Keep future health-related content similarly cautious and evidence-based.
- No photo, location, contacts, camera, or notification permission is currently requested, which avoids unnecessary permission prompts in this prototype.

## Required pre-submission checklist

- [ ] Add pet name and complete pet profile fields.
- [ ] Create one canonical shared space per pet, with one shared timeline for all members.
- [ ] Implement server-side authentication, membership authorization, and invitation-code redemption.
- [ ] Add report content, block user, member removal, and moderation operations.
- [ ] Add account deletion in-app and define shared-data ownership/retention behavior.
- [ ] Publish and link privacy policy and support contact information.
- [ ] Add permission explanations and just-in-time photo/location access.
- [ ] Complete App Privacy disclosures in App Store Connect accurately.
- [ ] If third-party login is used, implement the required equivalent login option.
- [ ] If digital paid features are added, implement compliant in-app purchases.
- [ ] Create an Xcode project, compile, run device/simulator tests, and resolve issues.
- [ ] Provide App Review demo access and detailed review notes.

## Conclusion

The current local prototype has no obvious guideline-specific blocker based on the files reviewed, but it is not an App Store-ready product. The largest future compliance risks are user-generated content moderation, account deletion, privacy disclosures/consent, and safe handling of shared location and photos. These requirements should be designed into the backend and UI before the collaborative features are released.
