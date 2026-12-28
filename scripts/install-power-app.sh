#!/bin/sh
# install-power-app.sh — install the IntelXePower menu bar app + Control Center control and the profile plumbing.
# Run as root: sudo sh install-power-app.sh
set -eu
[ "$(id -u)" -eq 0 ] || { echo "run with sudo: sudo sh \"$0\""; exit 1; }
H=$(cd "$(dirname "$0")" && pwd)
APP_SRC="$H/../app/IntelXePower/IntelXePower.app"
[ -d "$APP_SRC" ] || { echo "missing $APP_SRC (run app/IntelXePower/build.sh first)"; exit 1; }
D="/Library/Application Support/IntelXePower"
USER_NAME="${SUDO_USER:-whynu}"
UID_NUM=$(id -u "$USER_NAME")

echo "== 1) tune.sh + profile (writable by staff so the app can switch it)"
mkdir -p "$D"
install -o root -g wheel -m 755 "$H/tune.sh" "$D/tune.sh"
[ -f "$D/profile" ] || printf 'cool\n' > "$D/profile"
chown root:staff "$D/profile"
chmod 664 "$D/profile"

echo "== 2) LaunchDaemon (WatchPaths on the profile file + 120 s interval)"
install -o root -g wheel -m 644 "$H/com.local.intelxe.power.plist" /Library/LaunchDaemons/com.local.intelxe.power.plist
launchctl bootout system/com.local.intelxe.power 2>/dev/null || true
launchctl bootstrap system /Library/LaunchDaemons/com.local.intelxe.power.plist
echo "   ok  com.local.intelxe.power"

echo "== 3) /Applications/IntelXePower.app"
rm -rf /Applications/IntelXePower.app
ditto "$APP_SRC" /Applications/IntelXePower.app
chown -R root:wheel /Applications/IntelXePower.app
chmod -R go-w /Applications/IntelXePower.app
/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f /Applications/IntelXePower.app
pluginkit -a /Applications/IntelXePower.app/Contents/PlugIns/IntelXePowerWidget.appex 2>/dev/null || true
echo "   ok  /Applications/IntelXePower.app"

echo "== 4) LaunchAgent (menu bar item at login)"
install -o root -g wheel -m 644 "$H/com.whynusn.intelxepower.plist" /Library/LaunchAgents/com.whynusn.intelxepower.plist
launchctl bootout "gui/$UID_NUM/com.whynusn.intelxepower" 2>/dev/null || true
launchctl bootstrap "gui/$UID_NUM" /Library/LaunchAgents/com.whynusn.intelxepower.plist
launchctl kickstart -k "gui/$UID_NUM/com.whynusn.intelxepower" 2>/dev/null || true
echo "   ok  com.whynusn.intelxepower"

echo ""
echo "== done."
echo "   Menu bar: a snowflake/bolt/flame icon appears; click it to pick Cool / Balanced / Performance."
echo "   Control Center: open Control Center -> Edit Controls (编辑控制) -> add 'Cool 模式'."
