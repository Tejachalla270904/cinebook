# CineBook - Flutter Movie Ticket Booking App

A beginner-friendly interactive Flutter UI prototype.

## Features
- Browse and search sample movies
- Filter movies by genre
- Movie details and showtime selection
- Interactive seat selection
- Occupied / available / selected seat states
- Automatic ticket price calculation (₹180 per seat)
- Booking confirmation
- In-memory My Bookings page

## Setup
1. Install Flutter SDK and Android Studio or VS Code.
2. Create a project: `flutter create cinebook`
3. Replace `lib/main.dart` with the `lib/main.dart` in this bundle.
4. Optionally replace `pubspec.yaml` with the supplied file.
5. Run:
   ```bash
   flutter pub get
   flutter run
   ```

## Notes
- The app uses a root Navigator key so screen navigation works from the app-level callbacks.
- Movie data and occupied seats are sample data.
- Posters load from the internet; a fallback poster is shown if an image cannot load.
- Bookings are stored in memory only and disappear when the app is restarted.
- This is a UI prototype. It does not connect to a cinema, payment gateway, login system, or booking backend.
- The sample date labels are static demo labels and should be replaced with real dates for production.
