# Use official Flutter SDK image
FROM cirrusci/flutter:latest

WORKDIR /app

# Copy pubspec and lock files
COPY pubspec.* ./

# Get dependencies
RUN flutter pub get

# Copy all source files
COPY . .

# Build APK for Android
RUN flutter build apk --release

# Build IPA for iOS (requires MacOS, so this is more symbolic)
# RUN flutter build ios --release

# Expose port 8080 for web (if applicable)
EXPOSE 8080

CMD ["flutter", "run", "-d", "web-server", "--web-port", "8080", "--release"]
