@echo off
echo 🚀 Building Flutter web app for CodeAlpha-Task2...
flutter build web --base-href "/CodeAlpha-Task2/"
if %errorlevel% neq 0 (
    echo ❌ Flutter build failed!
    pause
    exit /b
)

echo 📁 Copying web build to docs folder...
xcopy build\web docs /E /I /Y
if %errorlevel% neq 0 (
    echo ❌ Copy failed!
    pause
    exit /b
)

echo 💾 Adding and pushing to GitHub...
git add docs -f
git commit -m "Deploy Flutter web for CodeAlpha-Task2"
git push origin main
if %errorlevel% neq 0 (
    echo ❌ Git push failed!
    pause
    exit /b
)

echo ✅ Deployment complete!
echo 🌐 Live URL: https://maryamchoudary.github.io/CodeAlpha-Task2/
pause
