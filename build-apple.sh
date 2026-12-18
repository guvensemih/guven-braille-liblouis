#!/bin/zsh
# Builds Liblouis as a dynamic framework (Liblouis.framework) for iPhone and iPad,
# the iOS simulator and the Mac, and puts the three into Liblouis.xcframework.
# Güven Braille Klavye on iPhone and iPad loads this framework as a library of its own.
#
# Liblouis'i iPhone ve iPad, iOS simülatörü ve Mac için ayrı, dinamik bir kütüphane
# (Liblouis.framework) olarak derler ve üçünü Liblouis.xcframework'e koyar.
#
# Usage / Kullanım: ./build-apple.sh [output directory]   (default: build/apple)
# Needs a Mac with Xcode. / Xcode kurulu bir Mac gerekir.
set -euo pipefail

IOS_MIN=17.0
MAC_MIN=14.0

ROOT=${0:A:h}
OUT=${1:-$ROOT/build/apple}
OUT=${OUT:A}
WORK=$OUT/slices

C_FILES=(commonTranslationFunctions compileTranslationTable logging lou_backTranslateString
         lou_translateString maketable metadata pattern utils)
SOURCES=(${C_FILES/%/.c})
SOURCES=(${SOURCES/#/$ROOT/liblouis/})

# Tables are given to Liblouis by absolute path; no table folder is built in.
CFLAGS=(-O2 -w -fPIC -I$ROOT/liblouis -DTABLESDIR='"/nonexistent"')

# $1 slice name, $2 target triple, $3 SDK, $4 1 for the flat iOS layout, 0 for the Mac's
build_slice() {
  local name=$1 target=$2 sdk=$3 flat=$4
  local dir=$WORK/$name/Liblouis.framework
  local sysroot=$(xcrun --sdk $sdk --show-sdk-path)
  local bin res hdr mods
  if [[ $flat == 1 ]]; then
    mkdir -p $dir/Headers $dir/Modules
    bin=$dir/Liblouis; res=$dir; hdr=$dir/Headers; mods=$dir/Modules
  else
    mkdir -p $dir/Versions/A/Headers $dir/Versions/A/Modules $dir/Versions/A/Resources
    ln -s A $dir/Versions/Current
    ln -s Versions/Current/Liblouis $dir/Liblouis
    ln -s Versions/Current/Headers $dir/Headers
    ln -s Versions/Current/Modules $dir/Modules
    ln -s Versions/Current/Resources $dir/Resources
    bin=$dir/Versions/A/Liblouis; res=$dir/Versions/A/Resources
    hdr=$dir/Versions/A/Headers; mods=$dir/Versions/A/Modules
  fi
  xcrun --sdk $sdk clang $CFLAGS -target $target -isysroot $sysroot -dynamiclib \
    -install_name @rpath/Liblouis.framework/Liblouis \
    -compatibility_version 1 -current_version 1 \
    $SOURCES -o $bin
  cp $ROOT/liblouis/liblouis.h $hdr/
  cat > $mods/module.modulemap <<'EOF'
framework module Liblouis {
  umbrella header "liblouis.h"
  export *
}
EOF
  # Liblouis looks at table files with stat(); Apple asks for the reason in the
  # library's own privacy manifest (file timestamp, C617.1: files inside the app).
  cat > $res/PrivacyInfo.xcprivacy <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>NSPrivacyTracking</key><false/>
  <key>NSPrivacyTrackingDomains</key><array/>
  <key>NSPrivacyCollectedDataTypes</key><array/>
  <key>NSPrivacyAccessedAPITypes</key>
  <array>
    <dict>
      <key>NSPrivacyAccessedAPIType</key><string>NSPrivacyAccessedAPICategoryFileTimestamp</string>
      <key>NSPrivacyAccessedAPITypeReasons</key><array><string>C617.1</string></array>
    </dict>
  </array>
</dict>
</plist>
EOF
  local platform=iPhoneOS
  [[ $sdk == iphonesimulator ]] && platform=iPhoneSimulator
  [[ $sdk == macosx ]] && platform=MacOSX
  local minkey=MinimumOSVersion minver=$IOS_MIN
  [[ $sdk == macosx ]] && { minkey=LSMinimumSystemVersion; minver=$MAC_MIN; }
  cat > $res/Info.plist <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleDevelopmentRegion</key><string>en</string>
  <key>CFBundleExecutable</key><string>Liblouis</string>
  <key>CFBundleIdentifier</key><string>com.guvenapps.liblouis</string>
  <key>CFBundleInfoDictionaryVersion</key><string>6.0</string>
  <key>CFBundleName</key><string>Liblouis</string>
  <key>CFBundlePackageType</key><string>FMWK</string>
  <key>CFBundleShortVersionString</key><string>3.40.0</string>
  <key>CFBundleVersion</key><string>1</string>
  <key>CFBundleSupportedPlatforms</key><array><string>$platform</string></array>
  <key>$minkey</key><string>$minver</string>
</dict>
</plist>
EOF
}

rm -rf $WORK $OUT/Liblouis.xcframework
build_slice ios arm64-apple-ios$IOS_MIN iphoneos 1
build_slice sim arm64-apple-ios$IOS_MIN-simulator iphonesimulator 1
build_slice mac arm64-apple-macos$MAC_MIN macosx 0

xcodebuild -create-xcframework \
  -framework $WORK/ios/Liblouis.framework \
  -framework $WORK/sim/Liblouis.framework \
  -framework $WORK/mac/Liblouis.framework \
  -output $OUT/Liblouis.xcframework >/dev/null
rm -rf $WORK

print "$OUT/Liblouis.xcframework"
