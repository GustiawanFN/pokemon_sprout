# 🌿 Pokémon App

A new **Flutter** project to explore Pokémon data, with a **responsive design** for both portrait and landscape modes. The app fetches data from [**PokeAPI**](https://pokeapi.co/) and displays a list of Pokémon along with their details.

> **UI Inspiration:** The design and feel of this application are heavily inspired by the beautiful "Pokedex App Animation" shot on Dribbble by [**Saepul Nahwan**](https://dribbble.com/shots/6563578-Pokedex-App-Animation).

---

## ✨ Features

* Display list of Pokémon.
* Show Pokémon detail.
* Display Habitat of Pokémon.
* **Responsive layout** (portrait & landscape).
* **Animated stats bars** in Pokémon detail page.

---

## 🛠️ Getting Started

### Installation

1.  Clone the repository and navigate into the directory:

    ```bash
    git clone https://github.com/GustiawanFN/pokemon_sprout
    cd pokemon_sprout
    ```

2.  Get packages:
    ```bash
    flutter pub get
    ```

3.  Run the app (select your desired configuration):

    ```bash
    flutter run -t lib/main_dev.dart # For Development build
    # OR
    flutter run -t lib/main_prod.dart # For Production build
    ```

### 💻 VS Code Debug Configuration

Create the `.vscode/launch.json` file if it doesn't exist, and paste the following configuration to easily debug and launch the builds:

```json
{
    "version": "0.2.0", 
    "configurations": [
        {
            "name": "Pokemon Sprout DEV",
            "program": "lib/main_dev.dart",
            "request": "launch",
            "type": "dart"
        },
        {
            "name": "Pokemon Sprout PROD",
            "program": "lib/main_prod.dart",
            "request": "launch",
            "type": "dart"
        }
    ]
}