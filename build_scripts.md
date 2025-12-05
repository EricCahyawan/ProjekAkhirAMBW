# Build & Deployment Scripts

## Build untuk Android APK

```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release

# Split APK per architecture (recommended)
flutter build apk --split-per-abi
```

## Build untuk Web

```bash
# Debug Web
flutter build web --debug

# Release Web
flutter build web --release

# Web dengan base href untuk deployment
flutter build web --release --base-href="/student-productivity/"
```

## Build untuk Windows

```bash
# Windows executable
flutter build windows --release
```

## Pre-build Checklist

1. Update `pubspec.yaml` version
2. Test pada device fisik
3. Pastikan semua assets tersedia
4. Update Supabase credentials jika diperlukan
5. Test offline functionality

## Deployment ke Firebase Hosting (Web)

```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login ke Firebase
firebase login

# Initialize project
firebase init hosting

# Deploy
firebase deploy
```

## Deployment ke Google Play Store (Android)

1. Generate signed APK:
```bash
flutter build appbundle --release
```

2. Upload ke Google Play Console
3. Fill store listing information
4. Submit for review

## Environment Configuration

### Development
- Set `SupabaseService.isDemoMode = true`
- Use local storage only

### Production
- Set `SupabaseService.isDemoMode = false`
- Update Supabase URL and keys
- Enable all features