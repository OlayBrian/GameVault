
Original App Design Project
===

# GameVault
## Table of Contents

1. [Overview](#overview)
2. [Product Spec](#product-spec)
3. [Wireframes](#wireframes)
4. [Schema](#schema)
5. [Sprint Planning](#sprint-planning)
6. [Final Project Requirements](#final-project-requirements)
7. [Video Walkthroughs](#video-walkthroughs)
## Overview

### Description

GameVault is a mobile application designed to help gamers discover, organize, and track video games across multiple platforms. Users can explore popular and recently released games, search for specific titles, and view detailed game information using the RAWG Video Games Database API.

Users can create an account, manage their personal gaming library, and categorize games based on their playing status. Firebase Authentication and Cloud Firestore allow users to securely access their individual gaming libraries across devices.

GameVault also helps users decide what to play next by randomly selecting a game from their backlog. Additionally, users can generate AI-powered game summaries through the FAU Trussed AI gateway using FAU LLM, ChatGPT, or Gemini.

The goal of GameVault is to provide gamers with a centralized and user-friendly platform to manage their gaming collections and discover new games.

### App Evaluation

- **Mobile:** GameVault provides a convenient mobile experience that allows users to discover games and manage their gaming libraries from anywhere. The app utilizes interactive interfaces, external APIs, and persistent data storage.

- **Story:** Many gamers struggle to keep track of the games they own, have completed, or want to play. GameVault solves this problem by providing a centralized platform to organize and discover video games.

- **Market:** The app targets casual and dedicated gamers across multiple gaming platforms, including PC, PlayStation, Xbox, and Nintendo. It is particularly useful for gamers with large game collections.

- **Habit:** Users can regularly return to the app to discover new games, update their gaming progress, add games to their library, and decide what to play next.

- **Scope:** The application has a realistic development scope. The initial version will focus on game discovery, search functionality, library management, and game ratings. Additional features, such as gaming statistics and personalized recommendations, can be implemented if time permits.

## Product Spec

### 1. User Stories (Required and Optional)

**Required Features**

- [x] User can browse and discover video games.
- [x] User can search for video games by title.
- [x] User can view detailed game information, including descriptions, genres, release dates, ratings, and supported platforms.
- [x] User can add and remove games from their personal gaming library.
- [x] User can update a game's status (Wishlist, Backlog, Playing, Completed, or Dropped).
- [x] User can create an account, log in, and log out using Firebase Authentication.
- [x] User can access their personal gaming library through Firebase Firestore.
- [x] User can generate AI-powered game summaries using the FAU Trussed AI gateway.
- [x] User can view a splash screen displaying the developer's name and Z number.

**Optional Features**

- [ ] User can rate and write personal reviews for games.
- [x] User can randomly select a game from their backlog.
- [ ] User can filter and sort games by genre, platform, rating, and release date.
- [ ] User can view personal gaming statistics.
- [ ] User can track the number of hours played for each game.
- [ ] User can create custom game collections.
- [ ] User can receive personalized game recommendations.
- [ ] User can view upcoming game releases.
- [x] User can select between FAU LLM, ChatGPT, and Gemini.
- [x] User can filter saved games by playing status.
- [x] User can benefit from adaptive image loading and caching.

### 2. Screen Archetypes

- Splash / Intro Screen
  - User can view the GameVault logo, developer name, and Z number.
  - The application preloads initial game data during startup.

- Login / Signup Screen
  - User can create an account using their email and password.
  - User can log into an existing account.
  - User remains authenticated across application launches.

- Discover Screen
  - User can browse popular and recently released video games.
  - User can select a featured game or browse available games.
  - User can select a game to view its details.

- Search Screen
  - User can search for video games by title.
  - User can select a game from the search results.

- Game Details Screen
  - User can view a game's description, cover art, genres, ratings, release date, and supported platforms.
  - User can add or remove a game from their personal library.
  - User can update a game's playing status.
  - User can generate AI-powered game summaries.
  - User can select between multiple AI providers.

- My Vault Screen
  - User can view their personal gaming library.
  - User can browse games categorized by their playing status.
  - User can update or remove saved games.
  - User can randomly select a game from their backlog.
  - User can view their account email and log out.

### 3. Navigation

**Tab Navigation (Tab to Screen)**

- Discover
- Search
- My Vault

**Flow Navigation (Screen to Screen)**

- Splash Screen
  - Login / Signup Screen (unauthenticated user)
  - Discover Screen (authenticated user)

- Login / Signup Screen
  - Discover Screen

- Discover Screen
  - Game Details Screen

- Search Screen
  - Game Details Screen

- Game Details Screen
  - Previous Screen (Discover, Search, or My Vault)

- My Vault Screen
  - Game Details Screen
  - Random Backlog Game Details
  - Login Screen (logout)

## Wireframes

### Low-Fidelity Wireframes

![Low-Fidelity Wireframes](Wireframes/LowFidelityWireframes.png)

### Navigation Flow

![Navigation Flow](https://hackmd.io/_uploads/Skxc4tkgme.png)

### [BONUS] Digital Wireframes & Mockups

![Digital Mockups](Wireframes/DigitalMockups.png)

#### Discover Screen

<img src="Wireframes/Discover.png" width="250">

#### Search Screen

<img src="Wireframes/Search.png" width="250">

#### Game Details Screen

<img src="Wireframes/GameDetails.png" width="250">

#### My Vault Screen

<img src="Wireframes/MyVault.png" width="250">

### [BONUS] Interactive Prototype

<img src="Wireframes/Prototype.gif" width="300">

[Interactive Prototype](GameVaultPrototype.html)

## Schema

### Models

#### Game

| Property | Type | Description |
|----------|------|-------------|
| id | Int | Unique game identifier from the RAWG API |
| name | String | Name of the video game |
| description | String? | Detailed description of the game |
| backgroundImage | String? | URL of the game's cover or background image |
| released | String? | Release date of the game |
| rating | Double | Average community rating |
| genres | [Genre] | List of genres associated with the game |
| platforms | [Platform] | List of supported gaming platforms |
| metacritic | Int? | Metacritic score of the game |

#### FirestoreSavedGame

| Property | Type | Description |
|----------|------|-------------|
| id | String | Computed identifier based on the RAWG game ID |
| gameId | Int | Unique identifier from the RAWG API |
| name | String | Name of the saved game |
| backgroundImage | String? | URL of the game's image |
| status | String | Wishlist, Backlog, Playing, Completed, or Dropped |
| personalRating | Double? | Reserved for personal ratings |
| review | String? | Reserved for personal reviews |
| hoursPlayed | Double | Reserved for tracking hours played |
| dateAdded | Date | Date the game was added to the library |

The original SwiftData SavedGame model was implemented during Sprint 2 and retired during Sprint 3. It is preserved in the repository as a legacy model but is no longer used by the application.

#### Genre

| Property | Type | Description |
|----------|------|-------------|
| id | Int | Unique genre identifier |
| name | String | Name of the genre |

#### Platform

| Property | Type | Description |
|----------|------|-------------|
| id | Int | Unique platform identifier |
| name | String | Name of the gaming platform |
### Firebase Firestore Database

GameVault uses Firebase Firestore to store each user's personal gaming library.

**Database Structure**

- users
  - {userID}
    - games
      - {gameID}
        - Game information
        - Playing status
        - Date added

Each user's library is associated with their unique Firebase Authentication UID. Firestore security rules restrict users to reading and modifying their own gaming library.

Real-time snapshot listeners keep the application synchronized with Firestore whenever a game is added, removed, or updated.


### Networking

GameVault uses the RAWG Video Games Database API for game information, Firebase Authentication for account management, Firebase Firestore for cloud persistence, and the FAU Trussed AI gateway for AI-powered game summaries.

#### RAWG API

API Documentation: https://rawg.io/apidocs

Base URL: https://api.rawg.io/api

**Discover Screen**

- [GET] /games - Retrieve a list of video games.
- [GET] /games?ordering=-added - Retrieve popular games.
- [GET] /games?ordering=-released - Retrieve recently released games with a date range.

**Search Screen**

- [GET] /games?search={query} - Search for video games by title.

**Game Details Screen**

- [GET] /games/{id} - Retrieve detailed information about a specific game.

#### Firebase Authentication

- Create user accounts.
- Authenticate users using email and password.
- Maintain authentication sessions across application launches.
- Sign users out.

#### Firebase Firestore

- Retrieve the authenticated user's gaming library.
- Add games to the user's library.
- Remove games from the user's library.
- Update a game's playing status.
- Synchronize library changes using real-time snapshot listeners.
- Maintain separate gaming libraries for each user.

#### FAU Trussed AI Gateway

Endpoint: https://trussed.eng.fau.edu/provider/generic/chat/completions

- Generate AI-powered summaries using game information retrieved from RAWG.
- Support FAU LLM, ChatGPT, and Gemini.
- Allow users to select their preferred AI provider.

#### Image Caching

- Cache previously downloaded game images.
- Dynamically load and upgrade image quality.
- Reduce repeated image requests and improve loading performance.

#### Technologies

- Swift
- SwiftUI
- Xcode
- MVVM architecture
- URLSession
- Codable
- RAWG Video Games Database API
- Firebase Authentication
- Firebase Firestore
- FAU Trussed AI Gateway
- Swift Concurrency (async/await)
- Adaptive image caching
- Git and GitHub

### Project Configuration

GameVault requires API credentials and Firebase configuration files to run.

The following files must be configured locally:

- GameVault/GameVault/GoogleService-Info.plist
- GameVault/GameVault/Secrets.plist

Secrets.plist contains the following configuration keys:

- RAWG_API_KEY
- FAULLM_API_KEY
- CHATGPT_API_KEY
- GEMINI_API_KEY

To configure the application:

1. Open the GameVault Xcode project.
2. Register the application with Firebase using its bundle identifier.
3. Enable Email/Password authentication.
4. Configure Cloud Firestore and user-specific security rules.
5. Add GoogleService-Info.plist to the application target.
6. Create Secrets.plist with the required API credentials and include it in the application target.
7. Build and run the application.

Credential files are excluded from Git tracking through .gitignore.

## Sprint Planning

### GitHub Project Board



### Sprint 1 - Core Development

- [x] Set up SwiftUI project structure
- [x] Implement tab navigation
- [x] Create game data models
- [x] Integrate RAWG API
- [x] Develop Discover screen
- [x] Create reusable game cards
- [x] Implement sensitive thumbnail filtering
- [x] Create app icon
### Sprint 2 - Required Features

- [x] Develop Search screen
- [x] Develop Game Details screen
- [x] Implement SwiftData persistence
- [x] Implement personal gaming library
- [x] Implement game status management
- [x] Implement AI-powered game summaries
- [x] Integrate FAU LLM, ChatGPT, and Gemini
- [x] Improve game description formatting and loading states
- [x] Enable navigation from My Vault to Game Details
- [x] Implement random backlog game picker
- [x] Implement image caching
- [x] Implement progressive image loading
- [x] Implement network-aware image quality

### Sprint 3 - Final Development

- [x] Implement random backlog game selection.
- [x] Implement adaptive image loading and caching.
- [x] Implement Firebase Authentication.
- [x] Implement login and signup interface.
- [x] Implement logout functionality.
- [x] Implement Firebase Firestore persistence.
- [x] Implement user-specific gaming libraries.
- [x] Configure Firestore security rules.
- [x] Retire SwiftData while preserving the legacy model.
- [x] Implement native launch screen.
- [x] Implement custom splash screen with developer name and Z number.
- [x] Preload RAWG data during application startup.
- [x] Improve UI and styling.
- [x] Perform application testing.
- [x] Fix bugs.
- [ ] Complete final security verification.
- [ ] Finalize documentation.
- [ ] Record final video presentation.


## Final Project Requirements

### Required Functions

- [x] Login and Signup using Firebase Authentication
- [x] External API integration using RAWG
- [x] Backend data persistence using Firebase Firestore
- [x] AI integration using the FAU Trussed AI gateway

### Required Screens

- [x] Splash / Intro Screen with developer name and Z number
- [x] Login / Signup Screen
- [x] Discover Screen
- [x] Search Screen
- [x] Game Details Screen
- [x] My Vault Screen

### Documentation and Presentation

- [x] Completed README with final video presentation link
- [x] Final video presentation demonstrating the application, backend, AI integration, code walkthrough, and lessons learned

### Extra Credit

- [ ] Maps and Location
- [ ] Camera Integration
- [ ] TestFlight Deployment

## Video Walkthroughs

## Final Project Presentation - Unit 10

The final presentation demonstrates the completed GameVault application,
including Firebase Authentication, Firebase Firestore, RAWG API integration,
AI-powered game summaries, personal library management, and the application
architecture.



### Sprint 1

Implemented the initial application structure, tab navigation,
RAWG API integration, and Discover screen. Users can browse
featured, popular, and recently released video games.

<img src="Sprint1Walkthrough.gif" width="300">

### Sprint 2

Implemented game search, detailed game information, SwiftData
persistence, personal gaming library, and game status management.

Users can add and remove games from their personal library,
update game statuses, filter their library, and randomly select
a game from their backlog.

Additional features include AI-powered game summaries using
FAU LLM, ChatGPT, and Gemini, as well as image caching,
progressive image loading, and network-aware image quality.

<img src="Sprint2Walkthrough.gif" width="300">

## ### Unit 10 - Final Project Presentation

The final presentation demonstrates the completed GameVault application, including:

- Native launch screen and custom splash screen
- Firebase Authentication
- RAWG API integration
- Game discovery and search
- Game details and AI-powered summaries
- Firebase Firestore persistence
- User-specific gaming libraries
- Game status management
- Random backlog game selection
- Adaptive image caching
- Code walkthrough
- Lessons learned throughout development

**Final Video Presentation:**
[Watch the Final GameVault Presentation](REPLACE_WITH_YOUTUBE_URL)
[Watch the Final GameVault Presentation](REPLACE_WITH_YOUTUBE_URL)

