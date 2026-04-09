$pkg_name = "zabbix-agent"
$pkg_origin = "your_origin"
$pkg_version = "7.4.8"
$pkg_description = "Zabbix monitoring agent for Windows"
$pkg_upstream_url = "https://www.zabbix.com"
$pkg_license = @("GPL-2.0-only")
$pkg_maintainer = "Your Name <your@email.com>"
$pkg_source = "https://cdn.zabbix.com/zabbix/binaries/stable/7.4/$pkg_version/zabbix_agent-$pkg_version-windows-amd64-openssl.msi"
$pkg_shasum = "5446724c3d867c9f2a72cb46d28d4f28488696df5b851e44a06b3c4bc47f65c5"
$pkg_filename = "zabbix_agent-$pkg_version-windows-amd64-openssl.msi"

$pkg_build_deps = @()
$pkg_deps = @()
$pkg_bin_dirs = @()
$pkg_expose = @(10050)

function Invoke-Unpack {
    # The source is a binary MSI installer, not an archive; nothing to unpack.
}

function Invoke-Build {
    # No compilation step for a binary package.
}

function Invoke-Install {
    New-Item -ItemType Directory -Force -Path $pkg_prefix | Out-Null
    Copy-Item "$HAB_CACHE_SRC_PATH\$pkg_filename" "$pkg_prefix\$pkg_filename"
}
