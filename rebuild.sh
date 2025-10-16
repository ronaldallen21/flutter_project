#!/bin/bash
# Flutter rebuild script with full error reporting and fail-fast behavior

echo "🚀 Rebuilding Flutter project..."

# Fail fast and capture errors
set -e
trap 'echo "❌ Rebuild failed at step: $CURRENT_STEP"; exit 1' ERR

# 1️⃣ Clean build cache
CURRENT_STEP="flutter clean"
echo "🧹 Cleaning build cache..."
flutter clean

# 2️⃣ Get dependencies
CURRENT_STEP="flutter pub get"
echo "📦 Fetching pub dependencies..."
flutter pub get

# 3️⃣ Regenerate missing platform folders (if any)
CURRENT_STEP="flutter create ."
if [ ! -d "web" ] || [ ! -d "android" ] || [ ! -d "ios" ]; then
  echo "🏗️ Recreating missing platform folders..."
  flutter create .
fi

# 4️⃣ Ensure web is enabled
CURRENT_STEP="flutter config --enable-web"
echo "🌐 Ensuring web support is enabled..."
flutter config --enable-web > /dev/null

# 5️⃣ Analyze code
CURRENT_STEP="flutter analyze"
echo "🔍 Analyzing project..."
flutter analyze

# 6️⃣ Format Dart files
CURRENT_STEP="dart format lib/"
echo "✨ Formatting Dart files..."
dart format lib/

# 7️⃣ Check Flutter environment
CURRENT_STEP="flutter doctor"
echo "🩺 Running Flutter doctor..."
flutter doctor

echo "✅ Rebuild completed successfully!"
