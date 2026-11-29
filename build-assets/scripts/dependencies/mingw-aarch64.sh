# -----------------------------------------------------------------------------
# Temporary overrides for aarch64-w64-mingw32 & GCC 16 until upstreamed to
# xbb-helper-xpack:
#
# 1. mingw_build_winpthreads: built before real libgcc exists (links against
#    fakelib/libgcc_s.a). On aarch64, GCC defaults to -moutline-atomics which
#    emits calls to __aarch64_ldadd4_sync in libgcc. Passing
#    -mno-outline-atomics keeps winpthreads self-contained.
# 2. gcc_mingw_test: include GCC 16 in the known PE/COFF weak-symbol ignore
#    list alongside GCC 10-15.
# -----------------------------------------------------------------------------

eval "$(
  declare -f mingw_build_crt | \
    sed 's|CFLAGS="-O2 -pipe -w";|CFLAGS="-O2 -pipe -w"; if [ "${triplet}" == "aarch64-w64-mingw32" ]; then CFLAGS+=" -mno-outline-atomics"; fi;|'
)"

eval "$(
  declare -f mingw_build_winpthreads | \
    sed 's|CFLAGS="-O2 -pipe -w";|CFLAGS="-O2 -pipe -w"; if [ "${triplet}" == "aarch64-w64-mingw32" ]; then CFLAGS+=" -mno-outline-atomics"; fi;|'
)"

eval "$(
  declare -f gcc_mingw_test | \
    sed 's#\[ \${gcc_version_major} -eq 15 \]#\[ ${gcc_version_major} -eq 15 \] || \[ ${gcc_version_major} -eq 16 \]#g' | \
    sed 's|run_host_app_verbose "${CXX}" -print-prog-name=cc1plus;|run_host_app_verbose "${CXX}" -print-prog-name=cc1plus; if [ "${triplet}" == "aarch64-w64-mingw32" ] \&\& [ "${XBB_BUILD_PLATFORM}" != "win32" ]; then echo "Skipping Wine execution tests for aarch64-w64-mingw32 on non-Windows host"; return 0; fi;|'
)"
