# Learning Platform - Flutter Mobile Application

Aplicație mobilă Flutter pentru o platformă de învățare online, dezvoltată pe parcursul lucrărilor de laborator.

## 🌿 Git Branches & Versiuni Laboratoare

Proiectul este structurat pe ramuri Git dedicate fiecărui laborator:

* **`main`**: **Laborator nr 2** – Structura UI inițială, layout-uri responsive și componente de bază ale aplicației.
* **`lab3`**: **Laborator nr 3** – State Management cu `flutter_bloc` (Cubit), încărcare asincronă a datelor din JSON (`assets/data.json`), gestionarea stărilor aplicației (*Loading*, *Success*, *Empty*, *Error*), căutare în timp real, filtrare pe categorii, sortare și sistem de favorite.
* **`lab4`**: **Laborator nr 4** – Arhitectură pe straturi (**Clean Architecture**), integrare servicii Web **HTTP REST API** (`package:http`), **JSON Serialization & Deserialization** (`fromJson`/`toJson`) și operații asincrone GET / POST.

---

## 🏗️ Structură & Arhitectură (`lab3`)

Pe ramura `lab3`, aplicația este organizată folosind **BLoC / Cubit** și încărcare asincronă:

```
lib/
├── cubits/          # CourseCubit & CourseState
├── models/          # AppData, CourseModel, LessonModel, SortOption
├── repositories/    # CourseRepository (citire asincronă JSON)
├── screens/         # HomeTab, CoursesTab, FavoritesTab, CourseDetailScreen, LabInfoTab
└── widgets/         # Componente UI reutilizabile
```

---

## 🚀 Rulare Proiect

```bash
# 1. Descarcă dependențele
flutter pub get

# 2. Rulează analiza de cod
flutter analyze

# 3. Pornire aplicație
flutter run
```
