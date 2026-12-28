# How to Run the Mobile Version (Flutter / Android)

Your Flutter SDK is already installed at `C:\Users\HP\Desktop\flutter\bin\flutter.bat`.

## Option 1: Connect to the Live Render Backend (Recommended)
This connects the mobile app to the same cloud database (MongoDB Atlas) used by your Vercel web app (`https://bright-ideas-app.vercel.app`).

1. Open PowerShell or Git Bash in `frontend-mobile`:
   ```bash
   cd frontend-mobile
   C:\Users\HP\Desktop\flutter\bin\flutter.bat pub get
   ```
2. **Run on the Android Emulator (`emulator-5554`):**
   - Start the emulator (if not already running):
     ```powershell
     & "$env:LOCALAPPDATA\Android\Sdk\emulator\emulator.exe" -avd Medium_Phone_API_37.0 -no-snapshot
     ```
   - Launch the app:
     ```bash
     C:\Users\HP\Desktop\flutter\bin\flutter.bat run -d emulator-5554 --dart-define=API_URL=https://bright-ideas-app.onrender.com/api
     ```
3. **Or build an APK to install on any Android phone:**
   ```bash
   C:\Users\HP\Desktop\flutter\bin\flutter.bat build apk --release --dart-define=API_URL=https://bright-ideas-app.onrender.com/api
   ```
   The APK will be saved at:
   `frontend-mobile\build\app\outputs\flutter-apk\app-release.apk`

## Option 2: Connect to Your Local Backend (`localhost:8080`)
1. Make sure MongoDB (port `27017`) and the Spring Boot backend (port `8080`) are running locally.
2. On the Android emulator (which reaches your PC at `10.0.2.2`):
   ```bash
   cd frontend-mobile
   C:\Users\HP\Desktop\flutter\bin\flutter.bat run -d emulator-5554
   ```
3. On a physical Android phone on the same Wi-Fi:
   ```bash
   C:\Users\HP\Desktop\flutter\bin\flutter.bat run --release --dart-define=API_URL=http://YOUR_COMPUTER_IP:8080/api
   ```
