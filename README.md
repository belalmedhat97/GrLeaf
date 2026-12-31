<p align="center">
  <img src="UIComponentsKit/Sources/UIComponentsKit/Resources/Icons.xcassets/Icons/leaf.green.imageset/ICONIFY-ICON.text-4xl.svg" width="88" alt="GRLeaf green leaf icon">
</p>
<h1 align="center">GRLeaf</h1>
<p align="center">
  <strong>Discover plants and explore where they grow.</strong><br>
  Follow a species from its common name to its botanical family, map its native range, and save it for your next walk.
</p>
<p align="center">
  <code>iOS 26.2+</code> &nbsp; <code>Swift</code> &nbsp; <code>SwiftUI</code> &nbsp; <code>In development</code>
</p>
<p align="center">
  <a href="#walkthrough">Walkthrough</a> &nbsp; · &nbsp;
  <a href="#features">Features</a> &nbsp; · &nbsp;
  <a href="#engineering">Engineering</a> &nbsp; · &nbsp;
  <a href="#quick-start">Quick start</a> &nbsp; · &nbsp;
  <a href="#tests">Tests</a>
</p>

## Walkthrough

<table>
  <tr>
    <td width="50%" align="center" valign="top">
      <strong>01 &nbsp; Discover a species</strong>
      <br><br>After signing in, open a featured plant on <strong>Home</strong>. Compare its common and scientific names, then scroll to the map to see its native range.
    </td>
    <td width="50%" align="center" valign="top">
      <strong>02 &nbsp; Build a collection</strong>
      <br><br>Tap the heart on the plant’s detail screen. Open <strong>Favorites</strong> to find the saved plant, revisit its details, or remove it by tapping the heart again.
    </td>
  </tr>
</table>

## Features

- **Discover plants** · Browse the plant of the day, featured species, and botanical families.
- **Explore by region or trait** · Browse continents and genera, or filter plants by light needs, growth rate, and other characteristics.
- **Study a species** · Trace its classification from family to genus to species, read botanical observations, and explore its distribution.
- **Save favorites** · Keep a searchable collection linked to your account.
- **Ask GRLeaf AI** · Ask plant care questions on devices with an available Apple Intelligence model. Photo questions require iOS 27 or later and vision support.

## Engineering

### Architecture

**Clean Architecture** · GRLeaf organizes features into presentation, domain, and data layers. The presentation layer uses **MVVM**. Dependency injection connects the layers, and coordinators manage navigation.

| Responsibility | How GRLeaf implements it |
| --- | --- |
| [Presentation](GRLeaf/Scenes/Home/Favorites/Presentation%20Layer) | SwiftUI views observe view models. UI mappers turn domain entities into models for reusable components. |
| [Domain](GRLeaf/Scenes/Home/Favorites/Domain%20Layer) | Entities describe the data the feature needs. Use cases depend on repository protocols defined in this layer. |
| [Data](GRLeaf/Scenes/Home/Favorites/Data%20Layer) | Repository implementations call data providers and map API responses into domain entities. |
| [Dependency injection](GRLeaf/Scenes/Home/Favorites/DI/FavoritesDependencies.swift) | [AppContainer](GRLeaf/GrLeafApp.swift) supplies shared services. Each feature assembles its use cases, repositories, and providers. |
| [Navigation](GRLeaf/Core/Navigation/Coordinator) | Coordinators and routers manage navigation state. View factories construct destination screens. |

**Saving a favorite** shows how these pieces work together. When you tap the heart on an unsaved plant, `PlantDetailsViewModel` calls `FavoritesUseCase`. The repository reads the signed-in user’s ID and asks its data provider to save the plant through Back4App. The view model stores the returned object ID so a second tap removes the correct record.

> Heart tap → PlantDetailsViewModel → FavoritesUseCase → FavoritesRepositoryImpl → FavoritesDataProvider → Back4App

### Frameworks and dependencies

| Component | Role |
| --- | --- |
| **SwiftUI and Observation** | Render screens and update them as view model state changes. |
| **[UIComponentsKit](UIComponentsKit/Package.swift)** | Local Swift package included in the repository. It uses Atomic Design to organize design tokens, atoms, molecules, organisms, templates, and pages. |
| **NetworkKit** | Separate local Swift package for request construction, authentication, and HTTP transport. |
| **MapKit, Core Location, and [GeoJSON](GRLeaf/Resources/Geojson)** | Display native ranges and match coordinates to botanical regions. |
| **Foundation Models** | Answer plant questions using the on-device model. |
| **Keychain** | Store the signed-in user’s session token and object ID. |

### API endpoints

The app uses live services. Paths are relative to the base URLs in [APIHost.swift](GRLeaf/Core/Endpoints/APIHost.swift).

| Request | Purpose |
| --- | --- |
| `GET /plants`, `GET /plants/search` | Browse, filter, and search the Trefle catalog. |
| `GET /plants/{id}` | Load a species profile from Trefle. |
| `GET /families`, `GET /genus` | Browse botanical groups in Trefle. |
| `GET /distributions/{zone}/plants` | Find plants in a botanical region through Trefle. |
| `POST /login/` | Start a Back4App session. |
| `GET /classes/Favorites`, `POST /classes/Favorites` | Retrieve or save favorites in Back4App. |
| `DELETE /classes/Favorites/{objectId}` | Remove a saved plant from Back4App. |
| `GET /users/me`, `PUT /users/{id}` | Read or update the signed-in user’s Back4App profile. |

## Quick start

**Requirements** · Xcode with the iOS 27 SDK and Swift 6.3 or newer, an iOS 26.2 or newer simulator or device, and an internet connection.

1. **Open** · Clone the repository and open `GRLeaf.xcodeproj`. The project includes UIComponentsKit but requires a separate copy of **NetworkKit**. Place its package directory at `../../Documents/NetworkKit` relative to the repository root, or update the local package reference in Xcode.
2. **Configure** · Check for `GRLeaf/Core/Secrets/APIKeys.plist`. If it is missing, create a property list with the string keys `plant`, `back4AppApplicationID`, and `back4AppRESTKey` for the configured services.
3. **Run** · Select the **GRLeaf** scheme and a destination, then press **⌘R**. Complete onboarding and sign in. The Home tab should load the plant of the day and featured plants.

> Anyone with the app bundle can read the included API configuration. Keep Parse master keys and user session tokens out of the plist.

## Tests


| Suite | Framework | What it verifies |
| --- | --- | --- |
| [CleanArchitectureTests](GRLeafTests/CleanArchitectureTests.swift) | Swift Testing | Use case delegation, profile logout and error handling, and country lookup order |
| [TDWGResolverTests](GRLeafTests/TDWGResolverTests.swift) | Swift Testing | Region lookup, invalid coordinates, polygon boundaries, holes, and malformed data |
| [GRLeafUITests](GRLeafUITests) | XCTest and XCUIAutomation | App launch, launch performance, and launch screenshots |

Run **Product → Test** in Xcode or use the following command from the repository root. Replace the simulator name with one installed on your Mac.

```sh
xcodebuild test \
  -project GRLeaf.xcodeproj \
  -scheme GRLeaf \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro'
```

<p align="center"><a href="#walkthrough">↑ Back to walkthrough</a></p>
