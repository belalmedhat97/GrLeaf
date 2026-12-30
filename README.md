<p align="center">
  <img src="UIComponentsKit/Sources/UIComponentsKit/Resources/Icons.xcassets/Icons/leaf.green.imageset/ICONIFY-ICON.text-4xl.svg" width="88" alt="GRLeaf green leaf icon">
</p>
<h1 align="center">GRLeaf</h1>
<p align="center">Discover plants, explore where they grow, and save species to revisit.</p>
<p align="center"><code>iOS 26.2+</code> · <code>SwiftUI</code> · <code>In development</code></p>

## Description

GRLeaf is a personal iOS project for curious plant lovers who want to explore beyond a plant’s common name. Start with a featured plant, a botanical family, or a region, then follow the connections between species, classification, and native range.

## Features

- **Home** — Discover the plant of the day and browse featured plants and families.
- **Explore** — Browse families, genera, and continents, or narrow a search by light needs, growth rate, and other traits.
- **Plant details** — Compare common and scientific names, trace a species through its genus and family, and see its native range on a map.
- **Favorites** — Save plants to your account and search your collection.
- **GRLeaf AI** — Ask plant care questions on supported devices. Photo questions require iOS 27 or later and a model that supports vision.

## Walkthrough

After signing in, try saving a plant and finding it again.

```mermaid
flowchart LR
    A[Home] --> B[Choose a featured plant]
    B --> C[Explore its native range]
    C --> D[Tap the heart]
    D --> E[Find it in Favorites]
```

Open the saved plant from **Favorites** to revisit its details. Tap the heart again to remove it from your collection.

## Engineering

### Architecture

**SwiftUI and MVVM with feature-based modules, use cases, and repositories**

[AppContainer](GRLeaf/GrLeafApp.swift) supplies shared services to each feature’s dependencies. SwiftUI views observe their view models, which call use cases and map the results into presentation models. [UIComponentsKit](UIComponentsKit) organizes reusable views into atoms, molecules, organisms, templates, and pages.

For example, when you tap the heart on a plant, `PlantDetailsViewModel` checks whether the plant is already saved. To save it, the favorites repository reads the signed-in user’s ID and builds a request for Back4App. The view model keeps the returned object ID so it can remove that exact favorite later.

```text
Heart tap → PlantDetailsViewModel → FavoritesUseCase → FavoritesRepository
          → FavoritesDataProvider → NetworkKit → Back4App
```

### Frameworks and technologies

| Area | Technology | Role |
| --- | --- | --- |
| Language | Swift 5 language mode | App logic, async requests, and feature models |
| Interface | SwiftUI and Observation | Navigation, screen state, and reusable components |
| Geography | MapKit, Core Location, and GeoJSON | Display plant distributions and match coordinates to botanical regions |
| Plant assistant | Foundation Models | Answer questions using the on-device model when available |
| Session storage | Keychain | Store the signed-in user’s session token and object ID |
| Build and tooling | Xcode and Swift Package Manager | Build the app and resolve local packages |

### Dependencies

Both packages are local references in the [Xcode project](GRLeaf.xcodeproj/project.pbxproj). **NetworkKit is outside this repository.** A fresh clone needs a separate copy before Xcode can build the app.

| Package | Version or constraint | Purpose |
| --- | --- | --- |
| [UIComponentsKit](UIComponentsKit/Package.swift) | Included locally, Swift tools 6.2 | Design tokens, fonts, icons, and reusable SwiftUI views |
| NetworkKit | Local package, Swift tools 6.3 | Request construction, authentication, and HTTP transport |

### API endpoints

GRLeaf uses live services. The routes below are relative to the service base URLs in [APIHost.swift](GRLeaf/Core/Endpoints/APIHost.swift).

| Service | Method and path | Purpose | Authentication |
| --- | --- | --- | --- |
| Trefle | `GET /plants`, `GET /plants/search` | Browse, filter, and search plants | Plant API token |
| Trefle | `GET /plants/{id}` | Load a plant’s details | Plant API token |
| Trefle | `GET /families`, `GET /genus` | Browse botanical groups | Plant API token |
| Trefle | `GET /distributions/{zone}/plants` | Find plants in a botanical region | Plant API token |
| Back4App | `POST /login/` | Start a session | Parse application ID, REST API key, and user credentials |
| Back4App | `GET /classes/Favorites`, `POST /classes/Favorites` | Look up or save favorites | Parse application ID, REST API key, and session token |
| Back4App | `DELETE /classes/Favorites/{objectId}` | Remove a saved plant | Parse application ID, REST API key, and session token |
| Back4App | `GET /users/me`, `PUT /users/{id}` | Read or update the signed-in profile | Parse application ID, REST API key, and session token |

### Tests

| Suite | Framework | What it verifies |
| --- | --- | --- |
| [CleanArchitectureTests](GRLeafTests/CleanArchitectureTests.swift) | Swift Testing | Use case delegation, profile logout and error handling, and country lookup order |
| [TDWGResolverTests](GRLeafTests/TDWGResolverTests.swift) | Swift Testing | Region lookup, invalid coordinates, polygon boundaries, holes, and malformed data |
| [GRLeafUITests](GRLeafUITests) | XCTest and XCUIAutomation | App launch, launch performance, and launch screenshots |

After completing the local setup below, run **Product → Test** in Xcode or use the following command from the repository root. Replace the simulator name with one installed on your Mac.

```sh
xcodebuild test \
  -project GRLeaf.xcodeproj \
  -scheme GRLeaf \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro'
```

### Running locally

**Requirements** — Use Xcode with the iOS 27 SDK and Swift 6.3 or newer, an iOS 26.2 or newer simulator or device, and an internet connection. GRLeaf AI also requires an available Apple Intelligence model.

1. Clone or download GRLeaf and open the repository root.
2. Place the NetworkKit package at `../../Documents/NetworkKit` relative to the repository root, or update its local package reference in Xcode to point to your copy. The package directory should contain `Package.swift`.
3. Check that `GRLeaf/Core/Secrets/APIKeys.plist` is present. If included in your checkout, it needs no further setup. Otherwise, supply a property list with the string keys `plant`, `back4AppApplicationID`, and `back4AppRESTKey` for the configured services.
4. Open `GRLeaf.xcodeproj`, select the **GRLeaf** scheme and a run destination, then press **⌘R**.
5. On first launch, complete onboarding and sign in with a valid account. Confirm that **Home** loads the plant of the day and featured plants.

> Xcode bundles the API configuration with the app. Anyone with the source or app bundle can read these values. Keep the Parse master key and user session tokens out of the plist.
