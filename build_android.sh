#!/bin/bash
set -e

QJS_DIR=$PWD # path to your cloned repo

ANDROID_NDK_HOME=$HOME/Android/Sdk/ndk/28.2.13676358 # adjust to your version
NDK_TOOLCHAIN=$ANDROID_NDK_HOME/toolchains/llvm/prebuilt/linux-x86_64
API_LEVEL=21   # minimum Android API level, adjust as needed

build_abi() {
  TARGET_ARCH=$1
  TARGET_SUFFIX=$2

  TARGET_ANDROID=$TARGET_ARCH-$TARGET_SUFFIX

  # Clean previous objects to avoid cross-ABI contamination
  make clean

  NDK_TOOLCHAIN=$NDK_TOOLCHAIN TARGET_ANDROID=$TARGET_ANDROID make libquickjs.so -j8

  OUT_SO=./libquickjs.$TARGET_ARCH.so
  mv ./libquickjs.so $OUT_SO

  echo "Built $TARGET_ANDROID -> $OUT_SO"
}

build_abi aarch64 linux-android${API_LEVEL}
build_abi armv7a linux-androideabi${API_LEVEL}
build_abi i686 linux-android${API_LEVEL}
build_abi x86_64 linux-android${API_LEVEL}
