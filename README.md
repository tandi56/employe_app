# Employee App

A Flutter employee management application using Bloc and Dio.

---

## Features

- Splash Screen
- Employee List
- Add Employee
- Form Validation
- Duplicate NIK Validation
- Success & Error Popup
- REST API Integration

---

## Technologies

- Flutter
- Bloc State Management
- Dio HTTP Client

---

## Libraries Used

```yaml
flutter_bloc
dio
```

---

## API

### GET Employee

```text
https://tiraapi-dev.tigaraksa.co.id/tes-programer-mobile/api/karyawan/all
```

### INSERT Employee

```text
https://tiraapi-dev.tigaraksa.co.id/tes-programer-mobile/api/karyawan/insert
```

---

## Run Project

```bash
flutter pub get
flutter run
```

---

## Build APK

```bash
flutter build apk --release
```

APK location:

```text
build/app/outputs/flutter-apk/app-release.apk
```

---

## Architecture

```text
UI
↓
Bloc
↓
Repository
↓
Dio/API
```

---

## Author

Tandi Sunjaya
