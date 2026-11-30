# PetCare Product Specification

## 1. Product concept

PetCare is a shared digital home for a pet. It should make everyday care easy while preserving the small moments owners want to remember. The product should feel closer to a private shared album and diary than a clinical medical-record system.

## 2. Primary navigation

Recommended bottom tabs:

- **Today** — quick actions for food, water, medication, and walks; today's activity.
- **Memories** — photo timeline and diary entries.
- **Pet** — pet profile, breed, age, important details, and care preferences.
- **People** — members of this pet space, invite code, and permissions.
- **Discover** — care tips and local services (later phase).

For the first release, keep the primary care actions immediately visible and avoid burying them in menus.

## 3. Onboarding

1. Ask whether the person is a first-time or experienced pet owner.
2. Select pet type: dog, cat, or other. "Other" must be extensible rather than hard-coded to a closed list.
3. Enter pet name, breed (optional), birthday/adoption date (optional), and profile photo (optional).
4. Select goals: care tracking, tips, shared memories, community, or local services.
5. Create the pet's shared space (one pet per space). The creator becomes its Owner. Offer invitations after the pet profile exists.

## 4. Shared pet space

A **Pet Space** is the canonical shared record for exactly one pet. Every invited member contributes to the same pet profile, care history, and chronological memories timeline. There is no separate per-member diary in the initial product: entries are shared with all members who have access. A user may optionally mark a draft as private before publishing in a future release, but published timeline entries are shared.

### Roles

- **Owner**: full control; manage pet profile, invite/revoke members, remove members, and transfer ownership.
- **Caregiver**: add and edit care events, photos, and diary entries; view shared information.
- **Viewer**: view the pet profile, timeline, and care history; cannot create or edit records.

Use least-privilege defaults. The inviter chooses the role; a new member should not automatically receive owner permissions.

### Invitation-code flow

1. An owner or permitted caregiver opens People → Invite.
2. The server generates a cryptographically random, short code (human-readable, case-insensitive).
3. Show the code, expiry time, and role being granted; provide copy/share actions.
4. The invitee signs in or creates an account, enters the code, and sees the pet-space name and pet before accepting.
5. The server validates the code, expiry, use limit, and existing membership, then creates the membership.
6. The code is invalidated after redemption by default. Owners can revoke outstanding codes and remove members.

Security requirements:
- Generate codes on the server, not on the client.
- Store only a hash of the code server-side.
- Rate-limit attempts and use generic error messages to reduce code guessing.
- Default expiry: 24 hours; one redemption. Allow owner to generate a replacement.
- Do not expose pet records until membership is confirmed.
- Enforce authorization on every backend request, not only by hiding UI controls.
- Log membership changes for accountability.
- Never use a permanent, guessable pet ID as an invitation secret.

## 5. Memories and diary

Each memory entry supports:
- One or more photos (first version may limit to one).
- Optional title and caption/diary text.
- Event date and time, defaulting to the current device time.
- Optional location selected by the user (place name or coordinates).
- Author/member attribution.
- Created-at and updated-at timestamps.

Timeline behavior:
- Newest first, grouped by day or month.
- Tap an item to view full-size photo and diary details.
- Members with edit permission can edit their own entries; owner can moderate/remove entries. All published entries appear in the same shared timeline with author attribution.
- Preserve the event timestamp separately from the server creation timestamp.

Location privacy:
- Location is optional and off by default for journal entries.
- Ask permission only when the user chooses to add a location.
- Never continuously track a pet or member in the background in the initial release.
- Clearly distinguish a manually tagged memory location from live location tracking.

## 6. Care tracking

One-tap actions:
- Food
- Water
- Medication
- Walk start / walk end

The app records the current time automatically when the action is tapped. Do not require portion, quantity, or manual time entry for the quick-log flow. Optional notes can be added after the event, not before.

Each event stores pet-space ID, event type, event timestamp, creator/member ID, and optional note. For medication, a later release can add medication name, dosage, and reminders without slowing down the basic one-tap log.

## 7. Suggested data model

- User: id, displayName, email/auth provider, avatarURL.
- PetSpace: id, ownerUserID, createdAt, updatedAt.
- Pet: id, petSpaceID, name, species, breed, birthday, adoptionDate, photoURL, profile fields.
- Membership: id, petSpaceID, userID, role, joinedAt, status.
- Invitation: id, petSpaceID, codeHash, role, expiresAt, maxUses, uses, revokedAt, createdBy.
- CareEvent: id, petSpaceID, petID, type, occurredAt, createdAt, createdBy, note.
- JournalEntry: id, petSpaceID, petID, title, body, photoURLs, occurredAt, createdAt, updatedAt, createdBy, location.
- Location: latitude, longitude, displayName, privacy/source metadata.

All shared records must be scoped to a PetSpace and protected by backend authorization.

## 8. Technical direction

SwiftUI remains the native iOS UI framework. For a production multi-user app, use a backend with:
- Authentication and account recovery.
- Relational data and membership/role enforcement.
- Private object storage for photos.
- Server-side invitation-code generation and redemption.
- Push notifications for reminders and shared activity.

A managed backend such as Supabase or Firebase can be evaluated. Choose one before implementing real invitation codes and cross-device sync; do not simulate secure sharing with UserDefaults or a locally generated code.

## 9. Release sequence

### MVP 1 — single-device prototype
- Onboarding and pet profile.
- One-tap care events.
- Basic pet timeline.
- Photo/diary entry UI with local persistence.

### MVP 2 — shared pet space
- Authentication.
- Cloud-backed pet spaces and memberships.
- Invitation code creation/redemption.
- Owner, caregiver, and viewer permissions.
- Photo upload and shared journal timeline.

### MVP 3 — care intelligence
- Medication schedules and local/push notifications.
- Weekly care summaries.
- Editable care notes and history.

### MVP 4 — ecosystem
- Curated care tips.
- Local groomers, veterinary clinics, hospitals, and pet stores.
- Community and social discovery with reporting/blocking controls.

## 10. Acceptance criteria for shared journal

- One pet has one canonical shared space and one shared timeline.
- Two different signed-in users can join the same pet space with an invitation code.
- Both users see the same pet profile, journal timeline, and care events after sync.
- A journal entry displays its photo, caption, event date/time, optional location, and author.
- A viewer cannot add or edit records.
- A revoked or expired code cannot be redeemed.
- Removing a member blocks future access without deleting the pet's shared history.
- Location is never collected unless the user explicitly adds it.
