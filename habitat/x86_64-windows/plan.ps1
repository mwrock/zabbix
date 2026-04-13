$pkg_name = "zabbix-agent"
$pkg_origin = "your_origin"
$pkg_version = "7.4.7"
$pkg_description = "Zabbix monitoring agent for Windows"
$pkg_upstream_url = "https://www.zabbix.com"
$pkg_license = @("GPL-2.0-only")
$pkg_maintainer = "Your Name <your@email.com>"
$pkg_source = "https://cdn.zabbix.com/zabbix/binaries/stable/7.4/$pkg_version/zabbix_agent-$pkg_version-windows-amd64-openssl.msi"
$pkg_shasum = "c0fb92ab9d004822e78d25769dbdede06f2de5abd5809dd1e2fc6125fb1f82e1"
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
