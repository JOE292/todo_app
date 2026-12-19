# To-Do List App

A To-Do List app built with Flutter

## Features

- Home screen listing all to-dos, with a button to add new ones
- Create a to-do: title required, description optional
- New to-dos appear at the top of the list
- Mark to-dos as completed (checkbox, crossed-out title)
- Tap a to-do to open a details screen with its title and full description

## Tech stack

| Technology | Use |
|---|---|
| Flutter | UI |
| go_router | Navigation (`/`, `/add`, `/todo/:id`) |
| flutter_riverpod | State management (`Notifier`, `NotifierProvider`) |

## Project structure


```
lib/
  app/                  router.dart, theme.dart, app.dart
  core/                 spacing.dart
  features/todos/
    presentation/       screens + todo_notifier.dart (ViewModel)
    data/               fake_todo_repository.dart
  main.dart
packages/
  todo_domain/          Todo entity + TodoRepository interface (pure Dart)
```

- **Domain** is pure Dart and imports nothing from Flutter.
- **Data** implements the repository interface (in-memory for now).
- **Presentation** holds the widgets and the notifier. Widgets watch state and call notifier methods; they contain no business logic.
- Riverpod provides the repository to the notifier (dependency injection), so the data source can be swapped by changing one line.

## Run it

```
flutter pub get
flutter run -d chrome
```

## AI usage

I used **Claude (Anthropic)** as a tutor.

**What I used it for**
- Explaining the assignment requirements and the concepts behind Flutter, GoRouter and Riverpod.
- Fixing setup and tooling problems.

**Justification**
- The assignment's technical requirements (Riverpod, GoRouter,) were new to me. Using AI let me learn them while building, with each file explained line by line.
- I ran the app and tested every requirement myself: empty-title validation, new items at the top, completion styling, and navigation to the details screen.

## Optional feature: persistence with `shared_preferences` (not implemented)

Right now tasks live in memory, so they disappear when the app restarts.

