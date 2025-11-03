# Vibrant E-Commerce Flutter App

A colorful, responsive, and fully featured e-commerce Flutter application inspired by popular platforms like Flipkart, Amazon, and Myntra. This app demonstrates best practices for Flutter development, including Firebase authentication, provider state management, local persistence, and a vibrant UI.

---

## Features

- User authentication (Signup/Login) powered by FirebaseAuth
- Product listing with categories, search, filtering, and sorting
- Detailed product pages with image carousel, ratings, and reviews
- Shopping cart management with quantity updates and removal
- Wishlist feature to save favorite products
- Order placement with mock payment integration
- Order history with status tracking and details
- User profile management with editable info and profile picture upload
- Responsive design for mobile, tablet, and desktop
- Vibrant, consistent color theme with smooth animations

---

## Prerequisites

- Flutter SDK (version >= 2.17.0 < 3.0.0)
- Dart SDK (included with Flutter)
- A Firebase project with Authentication enabled (Email/Password)
- Android Studio, Xcode, or VS Code for development
- (Optional) An emulator or physical device for testing

---

## Installation

1. **Clone the repository**

        git clone https://github.com/yourusername/vibrant_ecommerce_app.git
        cd vibrant_ecommerce_app

2. **Install dependencies**

        flutter pub get

3. **Configure Firebase**

   - Create a Firebase project at https://console.firebase.google.com/
   - Enable Email/Password Authentication under Authentication > Sign-in method
   - Create a Firebase app (Android/iOS/web) and get the config keys
   - Copy `.env.example` to `.env` and fill in your Firebase config values

4. **Add Firebase config files**

   - For Android: Place `google-services.json` in `android/app/`
   - For iOS: Place `GoogleService-Info.plist` in `ios/Runner/`

5. **Run the app**

   For Android:

        flutter run

   For iOS:

        flutter run

   For web:

        flutter run -d chrome

---

## Running Tests

Run unit and widget tests using:

    flutter test

---

## Folder Structure

- `lib/` - Main source code
  - `main.dart` - Entry point of the app
  - `src/`
    - `app_router.dart` - Route definitions and navigation
    - `core/` - Constants, utilities, validators, and formatters
    - `data/` - Models and providers for data and state management
    - `ui/` - Screens and reusable widgets
- `assets/` - Fonts, icons, and mock data JSON files
- `test/` - Unit and widget tests

---

## Contribution Guidelines

- Fork the repository and create your branch
- Make commits with clear messages
- Create pull requests with descriptions of changes
- Follow Dart and Flutter best practices
- Report issues or request features in the repository

---

## License

This project is licensed under the MIT License.

---

## Contact

For questions, feedback, or support, please contact:

- Name: Your Name
- Email: your.email@example.com
- GitHub: https://github.com/yourusername
