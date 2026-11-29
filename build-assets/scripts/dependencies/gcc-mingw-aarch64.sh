# -----------------------------------------------------------------------------
# Temporary override for aarch64-w64-mingw32 until upstreamed to xbb-helper.
#
# GCC 15's aarch64-w64-mingw32 target defaults NATIVE_SYSTEM_HEADER_DIR to
# /usr/include instead of /mingw/include, causing stmp-fixinc to fail with:
#   The directory (BUILD_SYSTEM_HEADER_DIR) that should contain system headers
#   does not exist: .../application/usr/include
#
# Passing --with-native-system-header-dir=/${triplet}/include points GCC
# directly at the triplet's headers inside --with-sysroot.
# -----------------------------------------------------------------------------

eval "$(
  declare -f gcc_mingw_build_first | \
    sed 's|config_options+=("--with-sysroot=${XBB_EXECUTABLES_INSTALL_FOLDER_PATH}");|config_options+=("--with-sysroot=${XBB_EXECUTABLES_INSTALL_FOLDER_PATH}"); if [ "${triplet}" == "aarch64-w64-mingw32" ]; then config_options+=("--with-native-system-header-dir=/${triplet}/include"); fi;|'
)"
