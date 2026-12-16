# Rebuilds the web version and refreshes public/ (what Vercel serves).
# Run this after changing the app, then commit and push.
flutter build web --release
if (Test-Path public) { Remove-Item public -Recurse -Force }
Copy-Item build\web public -Recurse
Remove-Item public\.last_build_id -ErrorAction SilentlyContinue
