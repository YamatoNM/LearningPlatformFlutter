# Learning Platform - Flutter Mobile Application

Aplicație mobilă Flutter pentru o platformă de învățare online, dezvoltată pe parcursul lucrărilor de laborator.

## 🌿 Git Branches & Versiuni Laboratoare

Proiectul este structurat pe ramuri Git dedicate fiecărui laborator:

* **`main`**: **Laborator nr 2** – Structura UI inițială, layout-uri responsive și componente de bază ale aplicației.
* **`lab3`**: **Laborator nr 3** – State Management cu `flutter_bloc` (Cubit), încărcare asincronă a datelor din JSON (`assets/data.json`), gestionarea stărilor aplicației (*Loading*, *Success*, *Empty*, *Error*), căutare în timp real, filtrare pe categorii, sortare și sistem de favorite.
* **`lab4`**: **Laborator nr 4** – Arhitectură pe straturi (**Clean Architecture**), integrare servicii Web **HTTP REST API** (`package:http`), **JSON Serialization & Deserialization** (`fromJson`/`toJson`) și operații asincrone GET / POST.

---

## 🏗️ Structura Arhitecturală (Clean Architecture - `lab4`)

Pe ramura `lab4`, proiectul este organizat în 3 straturi distincte conform principiilor Clean Architecture:

```
lib/
├── core/
│   ├── network/api_client.dart       # Client HTTP pentru cereri REST API (GET, POST)
│   ├── error/failures.dart           # Gestionare erori & excepții (Server, Network, Cache)
│   └── usecase/usecase.dart          # Contractul generic UseCase
├── domain/                           # Stratul Domain (Cod Dart Pur)
│   ├── entities/                     # Entități de business (CourseEntity, LessonEntity, AppDataEntity)
│   ├── repositories/                 # Interfața abstractă a Repozitoriului (ICourseRepository)
│   └── usecases/                     # Scenarii de utilizare (GetAppDataUseCase, EnrollCourseUseCase)
├── data/                             # Stratul Data (Implementare & Serializare)
│   ├── models/                       # DTO Models cu fromJson & toJson
│   ├── datasources/                  # Remote Data Source (REST API) & Local Data Source
│   └── repositories/                 # Implementarea repozitoriului (CourseRepositoryImpl)
└── presentation/                     # Stratul Presentation (UI & State Management)
    ├── blocs/                        # CourseCubit & CourseState
    ├── screens/                      # Ecrane (Home, Catalog, Favorites, Detail, Lab Info)
    └── widgets/                      # Componente UI reutilizabile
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
