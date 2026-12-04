# 🍳 CookingWithJoy

https://github.com/user-attachments/assets/f1fb8a4b-d52f-48ec-b965-bd56959945f8

CookingWithJoy is an iOS recipe app built with SwiftUI. Discover meal ideas, save your own recipes, and chat with **Joy**, an AI cooking assistant that suggests recipes based on the ingredients you have.

> **Status:** In development. Some screens and features are still being connected.

## Features

- **Browse recipes:** Explore sample recipes across Breakfast, Lunch, Dinner, Side Dish, and Dessert categories.
- **Search and filter:** Find recipes by name or meal category.
- **Save personal recipes:** Add a title, description, ingredients, and cooking instructions.
- **Local storage:** Store personal recipes and categories on your device using Realm.
- **AI Chef:** Ask Joy for recipe ideas using ingredients you already have.
- **Animated onboarding:** Get introduced to the app through Lottie animations.

## Tech Stack

| Technology | Purpose |
|---|---|
| Swift and SwiftUI | App development and user interface |
| RealmSwift | Local recipe and category storage |
| Groq API | AI recipe suggestions |
| URLSession | Network requests |
| Lottie | Onboarding animations |
| Swift Package Manager | Dependency management |
| Swift Testing and XCTest | Unit and UI test targets |

The app uses an MVVM structure with repositories, protocols, and dependency injection to separate views, application logic, and storage.

## Requirements

- macOS with Xcode and an iOS SDK supporting iOS 18.5 or later
- An iOS simulator or compatible physical device
- A Groq API key and internet connection to use AI Chef

## Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/MncubeThokozani/CookingWithJoy.git
cd CookingWithJoy
```

### 2. Open the project

Open `CookingWithJoy.xcodeproj` in Xcode.

Allow Xcode to resolve the RealmSwift and Lottie packages. If needed, select **File → Packages → Resolve Package Versions**.

### 3. Configure AI Chef

The active AI client reads its API key from an environment variable named `Groq_Api_Key`.

1. Obtain an API key from the [Groq Console](https://console.groq.com).
2. In Xcode, select **Product → Scheme → Edit Scheme**.
3. Select **Run → Arguments**.
4. Under **Environment Variables**, add:

   | Name | Value |
   |---|---|
   | `Groq_Api_Key` | Your Groq API key |

5. Make sure the variable is enabled.

Keep your API key private and avoid committing it or sharing scheme files that contain it.

This configuration is for running the app through Xcode. A distributed app should use a backend to protect its API credentials.

### 4. Build and run

1. Select the **CookingWithJoy** scheme.
2. Choose an iOS simulator or connected device.
3. For a physical device, configure your development team under **Signing & Capabilities**.
4. Press **⌘R**.

## Using the App

### Browse recipes

Open the **Recipes** tab to explore sample meals. Use the search field to find a recipe by name or select a category to filter the list.

### Add a personal recipe

1. Open the **Add** tab.
2. Tap the compose icon.
3. If prompted, create a **General** category.
4. Enter the recipe name, description, ingredients, and instructions.
5. Tap **Save**.

### Ask AI Chef

Open the **AI Chef** tab and describe your available ingredients.

For example:

> I have chicken, rice, and tomatoes. What can I cook?

Joy uses your message to suggest recipes through the Groq API.

## Project Structure

```text
CookingWithJoy/
├── CookingWithJoy/
│   ├── Assets.xcassets/       # Images, icons, and animations
│   ├── Dependencies/         # Dependency configuration
│   ├── Models/               # Recipe, category, and chat models
│   ├── Network/              # Active AI API client
│   ├── Protocols/            # Shared interfaces
│   ├── Repositories/         # Recipe and category data access
│   ├── ViewModel/            # Presentation logic
│   ├── Views/                # SwiftUI screens and components
│   └── CookingWithJoyApp.swift
├── AIService/                # Additional AI service implementations
├── CookingWithJoy.xcodeproj/
├── CookingWithJoyTests/
└── CookingWithJoyUITests/
```

## Current Limitations

- The **Recipes** tab displays sample data; personal recipes appear in the **Add** tab.
- The profile screen is a placeholder.
- Preference selections are not yet connected to recipe recommendations.
- Recipe update and delete code exists, but the complete user flow is still in progress.
- AI-generated recipes are not automatically saved to the personal collection.
- Test targets currently contain starter tests and basic launch checks.

## Testing

In Xcode, select **Product → Test** or press **⌘U** to run the available tests.

## Planned Improvements

- Connect the recipe browser to saved recipes.
- Complete recipe editing and deletion flows.
- Save AI-generated recipes directly to the collection.
- Use dietary and cuisine preferences in recommendations.
- Complete the profile screen.
- Expand automated test coverage.

## Author

**Thokozani Mncube**

