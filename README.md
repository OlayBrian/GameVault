# GameVault

A SwiftUI app for finding games and deciding what to play next. Save games to a personal library, track progress across platforms, and let the random picker choose from your backlog.

Built by [Brian Ribeiro](https://github.com/OlayBrian).

## From discovery to backlog

| Discover | Game details | My Vault |
| --- | --- | --- |
| ![Discover mockup](Wireframes/Discover.png) | ![Details mockup](Wireframes/GameDetails.png) | ![Library mockup](Wireframes/MyVault.png) |

Early design mockups. [View the prototype](Wireframes/Prototype.gif).

- Browse popular and recently released games or search by title.
- Check release dates, platforms, genres, ratings, and descriptions from [RAWG](https://rawg.io/).
- Generate an optional short summary through the Trussed AI gateway.
- Filter your library by Wishlist, Backlog, Playing, Completed, or Dropped.
- Sign in with email and password to sync your library across devices.

## Run locally

Use Xcode with the iOS 27 SDK. The deployment target is iOS 27.0.

1. Open `GameVault/GameVault.xcodeproj` and let Swift Package Manager resolve Firebase.
2. Register the iOS app in your Firebase project using the target's bundle ID (`com.brianribeiro.GameVault` by default). For a physical device, choose your signing team and update the bundle ID in both places if needed.
3. Enable Email/Password authentication and create a Cloud Firestore database. Restrict reads and writes under `users/{uid}/games/{gameId}` to authenticated users whose UID matches the path.
4. Place Firebase's `GoogleService-Info.plist` in `GameVault/GameVault/`. Copy `Secrets.example.plist` into that same directory as `Secrets.plist` and enter a [RAWG API key](https://rawg.io/apidocs) under `RAWG_API_KEY`. Confirm each local plist is included once in the app target.
5. Run the GameVault scheme and create an account.

AI summaries require access to FAU's Trussed gateway. Set the corresponding gateway credential for the provider you use in Secrets.plist. Leave these entries blank to skip summaries. Provider names and models are defined in [APIConfig.swift](GameVault/GameVault/Config/APIConfig.swift).

Both local configuration files are ignored by Git. Keys bundled in an app can be extracted. Use a server for private API credentials before distributing a build.

## Code guide

SwiftUI views bind to view models for discovery, search, and game details. The app listens for Firebase Authentication changes and switches the Firestore listener to the signed-in user's library.

- [Views](GameVault/GameVault/Views) and [components](GameVault/GameVault/Components) contain screens and reusable controls.
- [View models](GameVault/GameVault/ViewModels) coordinate requests and UI state.
- [Services](GameVault/GameVault/Services) handle authentication, persistence, RAWG requests, AI summaries, and image caching.
