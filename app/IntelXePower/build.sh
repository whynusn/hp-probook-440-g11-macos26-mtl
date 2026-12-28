#!/bin/sh
# build.sh [OUT.app] — build IntelXePower.app (menu bar item + Control Center control) with the Command Line Tools.
set -eu
H=$(cd "$(dirname "$0")" && pwd)
APP="${1:-$H/IntelXePower.app}"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/PlugIns/IntelXePowerWidget.appex/Contents/MacOS"
cp "$H/Info.plist" "$APP/Contents/Info.plist"
cp "$H/IntelXePowerWidget-Info.plist" "$APP/Contents/PlugIns/IntelXePowerWidget.appex/Contents/Info.plist"
swiftc -O -target x86_64-apple-macos26.0 -parse-as-library -framework SwiftUI -framework AppKit \
    -o "$APP/Contents/MacOS/IntelXePower" "$H/Profile.swift" "$H/IntelXePowerApp.swift"
swiftc -O -target x86_64-apple-macos26.0 -parse-as-library -application-extension \
    -framework WidgetKit -framework SwiftUI -framework AppIntents \
    -Xlinker -e -Xlinker _NSExtensionMain \
    -o "$APP/Contents/PlugIns/IntelXePowerWidget.appex/Contents/MacOS/IntelXePowerWidget" \
    "$H/Profile.swift" "$H/IntelXePowerWidget.swift"
codesign -f -s - --entitlements "$H/IntelXePowerWidget.entitlements" "$APP/Contents/PlugIns/IntelXePowerWidget.appex"
codesign -f -s - "$APP"
echo "built $APP"
