{
  description = "LithOS — Flutter development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config = {
            android_sdk.accept_license = true;
            allowUnfree = true;
          };
        };

        androidComposition = pkgs.androidenv.composeAndroidPackages {
          cmdLineToolsVersion = "13.0";
          toolsVersion = "26.1.1";
          platformToolsVersion = "35.0.2";
          buildToolsVersions = [ "34.0.0" "35.0.0" ];
          platformVersions = [ "34" "35" ];
          cmakeVersions = [ "3.22.1" ];
          includeNDK = true;
          ndkVersions = [ "27.0.12077973" ];
          includeEmulator = false;
          includeSources = false;
          includeSystemImages = false;
          extraLicenses = [
            "android-googletv-license"
            "android-sdk-arm-dbt-license"
            "android-sdk-preview-license"
            "google-gdk-license"
            "intel-android-extra-license"
            "intel-android-sysimage-license"
            "mips-android-sysimage-license"
          ];
          abiVersions = [ "arm64-v8a" "armeabi-v7a" "x86_64" ];
        };

        androidSdk = androidComposition.androidsdk;
      in
      {
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            flutter
            jdk17
            androidSdk
            git
            cmake
          ];

          ANDROID_HOME = "${androidSdk}/libexec/android-sdk";
          ANDROID_SDK_ROOT = "${androidSdk}/libexec/android-sdk";
          ANDROID_NDK_HOME = "${androidSdk}/libexec/android-sdk/ndk-bundle";
          JAVA_HOME = "${pkgs.jdk17}";
          ANDROID_CMAKE = "${androidSdk}/libexec/android-sdk/cmake/3.22.1/bin/cmake";

          shellHook = ''
            echo ""
            echo "=== LithOS Development Environment ==="
            echo ""
            echo "Flutter: $(flutter --version 2>/dev/null | head -1)"
            echo "Java:    $(java -version 2>&1 | head -1)"
            echo ""
            echo "Android SDK: $ANDROID_SDK_ROOT"
            echo ""
            echo "Commands:"
            echo "  flutter run                  - Run on connected device"
            echo "  flutter build apk            - Build debug APK"
            echo "  flutter build apk --release  - Build release APK"
            echo "  flutter devices              - List connected devices"
            echo "  flutter doctor               - Check setup"
            echo ""
          '';
        };
      }
    );
}
