pkg_name="zabbix-agent"
pkg_origin="mwrock"
pkg_version="7.4.7"
pkg_description="Zabbix monitoring agent"
pkg_upstream_url="https://www.zabbix.com"
pkg_license=("GPL-2.0-only")
pkg_maintainer="Your Name <your@email.com>"
pkg_source="https://cdn.zabbix.com/zabbix/sources/stable/7.4/zabbix-${pkg_version}.tar.gz"
pkg_shasum="16c39942feb283d7aea17e8271fcb4ffdbac0699156158dcb37219674f799bd8"
pkg_dirname="zabbix-${pkg_version}"

pkg_build_deps=(
  core/gcc
  core/make
  core/autoconf
  core/automake
  core/libtool
  core/pkg-config
  core/pcre2
  core/openssl
)

pkg_deps=(
  core/glibc
  core/pcre2
  core/openssl
)

pkg_bin_dirs=(sbin)
pkg_expose=(10050)
pkg_svc_user="hab"
pkg_svc_group="hab"

do_build() {
  local pcre2_prefix
  local openssl_prefix
  pcre2_prefix="$(pkg_path_for core/pcre2)"
  openssl_prefix="$(pkg_path_for core/openssl)"

  ./configure \
    --prefix="${pkg_prefix}" \
    --enable-agent \
    --with-libpcre2="${pcre2_prefix}" \
    --with-openssl="${openssl_prefix}"

  make
}

do_install() {
  make install

  # Remove server/proxy binaries that are not needed for the agent package
  rm -f "${pkg_prefix}/sbin/zabbix_server"
  rm -f "${pkg_prefix}/sbin/zabbix_proxy"

  # Remove unused man pages and docs to keep the package lean
  rm -rf "${pkg_prefix}/share/man"
}
