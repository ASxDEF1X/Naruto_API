# Dattebayo Flutter

Simple Flutter app for Android emulator.

It loads characters from:

```text
https://dattebayo-api.onrender.com/characters
```

Shows:

- `name`
- first image from `images`

Loading state uses Lottie, switching from loading to content uses
`AnimatedCrossFade` in `CharactersStateView`, API requests use `Dio`, and
screen state is handled by `flutter_bloc`.

## Structure

```text
lib/
  core/network/dio_client.dart
  features/characters/data/api/characters_api.dart
  features/characters/data/models/character_model.dart
  features/characters/data/repositories/characters_repository_impl.dart
  features/characters/domain/entities/character.dart
  features/characters/domain/repositories/characters_repository.dart
  features/characters/domain/usecases/get_characters.dart
  features/characters/presentation/cubit/characters_cubit.dart
  features/characters/presentation/pages/characters_page.dart
  features/characters/presentation/widgets/
```

## Run

```powershell
flutter pub get
flutter run
```

If you have several devices:

```powershell
flutter devices
flutter run -d <device-id>
```
