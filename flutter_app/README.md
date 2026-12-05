# Dr's Kart Admin — Flutter App (`flutter_app`)

Standalone Flutter client for the Dr's Kart Administration Panel. Lives in its own `flutter_app/` directory so the existing `backend/` (Express + PostgreSQL) and `frontend/` (React + Vite) remain completely untouched.

## Connectivity
- Connects directly to the existing Express server (`backend/`, default port `5000`).
- Platform defaults:
  - **Android Emulator**: `http://10.0.2.2:5000`
  - **Windows / macOS / iOS Simulator / Web**: `http://localhost:5000`
- You can change the backend URL at runtime from the **Server URL** button on the login screen or the DNS icon in the top bar (and test `GET /health`).
- Or pass compile-time overrides:
  ```bash
  flutter run --dart-define=API_BASE_URL=http://192.168.1.50:5000
  ```

## Running Locally
1. Start the existing backend in `backend/`:
   ```bash
   npm run dev --prefix backend
   ```
2. Run the Flutter app from `flutter_app/`:
   ```bash
   cd flutter_app
   flutter pub get
   flutter run
   ```
