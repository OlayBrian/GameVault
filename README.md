
Original App Design Project
===

# GameVault

## Table of Contents

1. [Overview](#overview)
2. [Product Spec](#product-spec)
3. [Wireframes](#wireframes)
4. [Schema](#schema)
5. [Sprint Planning](#sprint-planning)
6. [Video Walkthroughs](#video-walkthroughs)
7. [Demo Day Preparation](#demo-day-preparation)
## Overview

### Description

GameVault is a mobile application designed to help gamers discover, organize, and track video games across multiple platforms. Users can explore new and popular games, search for specific titles, and view detailed information about each game. The app allows users to create a personal gaming library, categorize games based on their progress, and rate and review their gaming experiences. GameVault also helps users decide what to play next by randomly selecting a game from their backlog. The goal is to provide gamers with a centralized and user-friendly platform to manage their gaming collections and discover new games.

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

**Optional Features**

- [ ] User can rate and write personal reviews for games.
- [x] User can randomly select a game from their backlog.
- [ ] User can filter and sort games by genre, platform, rating, and release date.
- [ ] User can view personal gaming statistics.
- [ ] User can track the number of hours played for each game.
- [ ] User can create custom game collections.
- [ ] User can receive personalized game recommendations.
- [ ] User can view upcoming game releases.
- [x] User can generate AI-powered game summaries.
- [x] User can select between FAU LLM, ChatGPT, and Gemini.

### 2. Screen Archetypes

- Discover Screen
  - User can browse popular, trending, and recently released video games.
  - User can select a game to view its details.

- Search Screen
  - User can search for video games by title.
  - User can select a game from the search results.

- Game Details Screen
  - User can view a game's description, cover art, genres, ratings, release date, and supported platforms.
  - User can add or remove a game from their personal library.
  - User can update a game's playing status.

- My Vault Screen
  - User can view their personal gaming library.
  - User can browse games categorized by their playing status.
  - User can select a saved game to view or update its information.

### 3. Navigation

**Tab Navigation (Tab to Screen)**

- Discover
- Search
- My Vault

**Flow Navigation (Screen to Screen)**

- Discover Screen
  - Game Details Screen

- Search Screen
  - Game Details Screen

- Game Details Screen
  - Previous Screen (Discover, Search, or My Vault)

- My Vault Screen
  - Game Details Screen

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

#### SavedGame

| Property | Type | Description |
|----------|------|-------------|
| id | UUID | Unique identifier for the saved game |
| gameId | Int | Identifier of the game from the RAWG API |
| name | String | Name of the saved game |
| backgroundImage | String? | URL of the game's image |
| status | String | Wishlist, Backlog, Playing, Completed, or Dropped |
| personalRating | Double? | Rating assigned by the user |
| review | String? | Personal review written by the user |
| hoursPlayed | Double | Number of hours played |
| dateAdded | Date | Date the game was added to the library |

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

### Networking

GameVault will utilize the RAWG Video Games Database API to retrieve video game information and SwiftData to store the user's personal gaming library.

API Documentation: https://rawg.io/apidocs

Base URL: https://api.rawg.io/api

#### Discover Screen

- [GET] /games - Retrieve a list of video games.
- [GET] /games?ordering=-added - Retrieve popular games based on library additions.
- [GET] /games?ordering=-released - Retrieve games ordered by release date.

#### Search Screen

- [GET] /games?search={query} - Search for video games by title.
- [GET] /genres - Retrieve available game genres.
- [GET] /platforms - Retrieve available gaming platforms.

#### Game Details Screen

- [GET] /games/{id} - Retrieve detailed information about a specific game.
- [GET] /games/{id}/screenshots - Retrieve screenshots of a specific game.

#### My Vault Screen

- Retrieve saved games using SwiftData.
- Add games to the local database.
- Remove games from the local database.
- Update a game's playing status.
- Update personal ratings, reviews, and hours played.
- Filter saved games by playing status.

#### Technologies

- Swift and SwiftUI
- RAWG Video Games Database API
- URLSession for network requests
- Codable for JSON decoding
- SwiftData for persistent local storage
- FAU Trussed AI Gateway
- FAU LLM, ChatGPT, and Gemini for AI-powered features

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

- [ ] Implement Firebase Authentication
- [ ] Implement login and signup screens
- [ ] Implement Firebase Firestore for cloud data persistence
- [ ] Create splash/intro screen
- [ ] Implement personalized AI game recommendations
- [ ] Implement personal game ratings and reviews
- [ ] Implement personal gaming statistics
- [ ] Improve UI and styling
- [ ] Perform application testing
- [ ] Fix bugs
- [ ] Finalize documentation
- [ ] Record final project presentation

## ## Video Walkthroughs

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

## Demo Day Preparation

### Product Demo Video

The following video demonstrates GameVault's core functionality,
including game discovery, search, detailed game information,
AI-powered summaries, personal library management, game status
filtering, and random backlog selection.



### Sprint 1

Implemented the initial application structure, tab navigation, 
RAWG API integration, and Discover screen. Users can browse 
featured, popular, and recently released video games.

<img src="Sprint1Walkthrough.gif" width="300">

