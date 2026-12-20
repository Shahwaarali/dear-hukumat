#!/bin/sh
set -e
mkdir -p www && cp index.html www/index.html
npm install
[ -d android ] || npx cap add android
sed -i 's#<application#<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/><uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/><uses-permission android:name="android.permission.WAKE_LOCK"/><uses-permission android:name="android.permission.VIBRATE"/>\n<application#' android/app/src/main/AndroidManifest.xml
npx cap sync android
cd android && chmod +x gradlew && ./gradlew assembleDebug
