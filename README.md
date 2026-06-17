# Northline

Shipments. We stamp a ref. The yard still has a whiteboard.

![Landing](docs/landing.png)

Jobs:

![Jobs](docs/jobs.png)

Phone:

![Phone](docs/mobile.png)

## Run

```
cp .env.example apps/web/.env.local
cd apps/web && npm install && npm run dev
```

```
cd apps/mobile
flutter pub get
flutter run --dart-define=SUPABASE_URL=... --dart-define=SUPABASE_ANON_KEY=...
```

- `ravi@northline.test` / `northline-ravi`
- `yard@northline.test` / `northline-yard`
