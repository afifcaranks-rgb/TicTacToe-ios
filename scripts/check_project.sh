#!/data/data/com.termux/files/usr/bin/bash

echo "================================"
echo "     TIC TAC TOE IOS CHECK"
echo "================================"

echo ""
echo "[1] Swift source files"

find TicTacToe -name "*.swift" -type f

echo ""
echo "[2] Project configuration"

test -f TicTacToe.xcodeproj/project.pbxproj \
    && echo "Xcode project: FOUND" \
    || echo "Xcode project: MISSING"

echo ""
echo "[3] App configuration"

test -f TicTacToe/Info.plist \
    && echo "Info.plist: FOUND" \
    || echo "Info.plist: MISSING"

echo ""
echo "[4] App icon"

test -f TicTacToe/Assets.xcassets/AppIcon.appiconset/icon.png \
    && echo "App icon: FOUND" \
    || echo "App icon: MISSING"

echo ""
echo "[5] Target settings"

grep -E 'IPHONEOS_DEPLOYMENT_TARGET|ARCHS|PRODUCT_BUNDLE_IDENTIFIER' \
TicTacToe.xcodeproj/project.pbxproj

echo ""
echo "CHECK FINISHED"
