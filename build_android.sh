export BUILD_DIR=$(pwd)/out-android
cmake -B $BUILD_DIR -G "Unix Makefiles" \
  -DCMAKE_INSTALL_PREFIX="$(pwd)/install-android" \
  -DANDROID_ABI=arm64-v8a \
  -DCMAKE_BUILD_TYPE=Release \
  -DANDROID_ABI=arm64-v8a \
  -DANDROID_STL=c++_shared \
  -DANDROID_PLATFORM=android-26 \
  -DCMAKE_SYSTEM_NAME=Android \
  -DCMAKE_MAKE_PROGRAM=$ANDROID_NDK_HOME/prebuilt/darwin-x86_64/bin/make \
  -DCMAKE_TOOLCHAIN_FILE=$ANDROID_NDK_HOME/build/cmake/android.toolchain.cmake
