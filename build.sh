#!/bin/bash
set -euo pipefail
SDK=$(xcrun --sdk iphoneos --show-sdk-path)
rm -rf build && mkdir -p build/Payload/Sudoku.app
swiftc -sdk "$SDK" -target arm64-apple-ios14.0 -O main.swift -o build/Payload/Sudoku.app/Sudoku
cp Info.plist index.html *.png build/Payload/Sudoku.app/
(cd build && zip -qry Sudoku.ipa Payload)
ls -la build/Sudoku.ipa
