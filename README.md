# 📚 My Vocabulary

A clean, polished Flutter app for saving and reviewing vocabulary words with meanings and translations — backed by a Node.js/Express API and Firebase Firestore.

---

## 📁 Project Structure

```
vocab-app/
├── flutter-app/          # Flutter frontend
│   └── lib/
│       ├── core/
│       │   ├── di/       # Dependency injection (get_it)
│       │   └── theme/    # App theme + color extensions
│       └── features/
│           └── vocabulary/
│               ├── data/
│               │   ├── datasources/   # Remote + local (cache)
│               │   ├── models/        # WordModel
│               │   └── repositories/  # Repository implementation
│               ├── domain/
│               │   ├── entities/      # Word entity
│               │   ├── repositories/  # Abstract repository
│               │   └── usecases/      # GetWords, AddWord
│               └── presentation/
│                   ├── bloc/          # VocabularyBloc (BLoC)
│                   ├── screens/       # VocabularyScreen
│                   └── widgets/       # WordCard, AddWordSheet, states
├── backend/              # Node.js/Express API
│   └── src/
│       ├── index.js
│       ├── routes/words.js
│       └── services/firebase.js
└── README.md
```

---

## 🚀 Getting Started

### Prerequisites

- Flutter 3.16+
- Node.js 18+
- A Firebase project with Firestore enabled

---

### 1. Firebase Setup

1. Create a Firebase project at [console.firebase.google.com](https://console.firebase.google.com)
2. Enable **Cloud Firestore** (Start in test mode for development)
3. Download your **Service Account JSON** (Project Settings → Service Accounts → Generate new private key)

---

### 2. Backend (Node.js)

```bash
cd backend
npm install
cp .env.example .env
```

Edit `.env` and point `GOOGLE_APPLICATION_CREDENTIALS` to your service account JSON file:

```env
GOOGLE_APPLICATION_CREDENTIALS=./serviceAccountKey.json
PORT=3000
```

Place your `serviceAccountKey.json` in the `backend/` folder.

```bash
npm run dev      # development with auto-reload
npm start        # production
```

The API will be running at `http://localhost:3000`.

**Endpoints:**

| Method | Path          | Description              |
|--------|---------------|--------------------------|
| GET    | `/words`      | Fetch all vocabulary words |
| POST   | `/words`      | Add a new word           |
| DELETE | `/words/:id`  | Delete a word by ID      |
| GET    | `/health`     | Health check             |

**POST /words body:**
```json
{
  "word": "Apple",
  "meaning": "A round fruit with red or green skin",
  "translation": "Manzana"
}
```

---

### 3. Flutter App

#### Firebase Flutter Setup

```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# In flutter-app/ directory
flutterfire configure
```

This generates `lib/firebase_options.dart` with your project's real credentials (replaces the placeholder).

#### Configure API Base URL

The app defaults to `http://10.0.2.2:3000` (Android emulator → localhost).

To change it, pass a compile-time variable:

```bash
# Android emulator
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:3000

# iOS simulator
flutter run --dart-define=API_BASE_URL=http://localhost:3000

# Physical device (use your machine's local IP)
flutter run --dart-define=API_BASE_URL=http://192.168.1.100:3000
```

#### Run

```bash
cd flutter-app
flutter pub get
flutter run
```

---

## 🎨 Features

| Feature | Status |
|---------|--------|
| View all vocabulary words | ✅ |
| Add new word (modal bottom sheet) | ✅ |
| Loading skeleton state | ✅ |
| Empty state with CTA | ✅ |
| Error state with retry | ✅ |
| Pull-to-refresh | ✅ |
| Light & dark theme | ✅ |
| Animated list with stagger | ✅ |
| In-memory cache | ✅ |

---

## 🏗 Architecture

**Flutter:** Clean Architecture with BLoC state management

```
Presentation (BLoC/UI)
      │
   Domain (Entities, UseCases, Repository interfaces)
      │
    Data (Models, Remote/Local DataSources, Repository impl)
```

**Backend:** Express.js with layered routing and Firebase Admin SDK

---

## 🤖 Estimated AI Contribution

| Area         | AI Contribution | Notes                                      |
|--------------|-----------------|--------------------------------------------|
| UI/UX        | 75%             | Layout, theming, animations, widget tree   |
| Backend      | 70%             | Route handlers, Firebase integration       |
| Architecture | 20%             | Folder structure manually designed; AI filled implementation |
| State Mgmt   | 60%             | BLoC events/states/bloc logic              |

---

## 🔒 Security Notes

- **Never commit** `serviceAccountKey.json` or `.env` to version control
- Add both to `.gitignore`
- For production, use environment variables / secrets manager

---

## 📦 Key Dependencies

**Flutter:**
- `flutter_bloc` — state management
- `dio` — HTTP client
- `firebase_core` + `cloud_firestore` — Firebase
- `flutter_animate` — animations
- `google_fonts` — typography (Playfair Display + DM Sans)
- `get_it` — service locator / DI
- `equatable` — value equality

**Backend:**
- `express` — web framework
- `firebase-admin` — Firestore access
- `cors` — cross-origin support
