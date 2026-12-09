PKG_CODE="SSTxcbw"
VERSION="0.4.2"
URL="https://xorg.freedesktop.org/archive/individual/lib/xcb-util-wm-0.4.2.tar.xz"
SHA256="62c34e21d06264687faea7edbf63632c9f04d55e72114aa4a57bb95e4f888a0b"

build_xcb_util_wm() {
    banner "Building: xcb-util-wm ${VERSION}"
    local staging_destination="${STAGING}/xcb-util-wm"
    rm -rf "$staging_destination" "${WORK}/xcb-util-wm-${VERSION}"

    ensure_deps xcb-util-wm

    download "${URL}" "${SOURCES}/xcb-util-wm-${VERSION}.tar.xz"
    verify_sha256 "${SOURCES}/xcb-util-wm-${VERSION}.tar.xz" "${SHA256}"
    cd "$WORK" && tar xf "${SOURCES}/xcb-util-wm-${VERSION}.tar.xz"

    std_cross_build xcb-util-wm "${WORK}/xcb-util-wm-${VERSION}" "$staging_destination" \
        --disable-static \
        XORG_MACROS_CFLAGS=" " \
        XORG_MACROS_LIBS=" "

    cp -rP "${staging_destination}${PREFIX}/lib"/libxcb-icccm.* "${SYSROOT}${PREFIX}/lib/" 2>/dev/null || true
    cp -rP "${staging_destination}${PREFIX}/lib"/libxcb-ewmh.* "${SYSROOT}${PREFIX}/lib/" 2>/dev/null || true
    cp -r  "${staging_destination}${PREFIX}/include"/* "${SYSROOT}${PREFIX}/include/" 2>/dev/null || true
    mkdir -p "${SYSROOT}${PREFIX}/lib/pkgconfig"
    cp "${staging_destination}${PREFIX}/lib/pkgconfig"/xcb-icccm.pc \
        "${SYSROOT}${PREFIX}/lib/pkgconfig/" 2>/dev/null || true
    cp "${staging_destination}${PREFIX}/lib/pkgconfig"/xcb-ewmh.pc \
        "${SYSROOT}${PREFIX}/lib/pkgconfig/" 2>/dev/null || true

    pkg_staging "${PKG_CODE}" "${VERSION}" "${staging_destination}" "${PACKAGES_DIR}/xcb-util-wm"
}
