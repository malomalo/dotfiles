#!/usr/bin/env bash
# OS-aware package + service dispatch.
#
# Source-only helper (not deployed to $HOME). Sourced at runtime by the
# provisioning run scripts via ${CHEZMOI_SOURCE_DIR}/.provision.sh. Provides
# pkg_install and svc_start, which route to brew on macOS and pacman/systemctl
# on Arch.

# Detect the current OS family.
_provision_os() {
    case "$(uname -s)" in
        Darwin) echo darwin ;;
        Linux)  echo linux ;;
        *)      echo unknown ;;
    esac
}

# Translate shared/macOS package names to their Arch Linux equivalents where
# they differ, echoing the mapped list space-separated. Package names never
# contain spaces, so the caller can safely use unquoted expansion.
_provision_map_arch() {
    local pkg
    for pkg in "$@"; do
        case "$pkg" in
            watch) echo "procps-ng" ;;   # `watch` ships in procps-ng on Arch
            *)     echo "$pkg" ;;
        esac
    done
}

# pkg_install <pkg>...
# Install one or more packages using the platform's package manager.
pkg_install() {
    case "$(_provision_os)" in
        darwin)
            /opt/homebrew/bin/brew install "$@"
            ;;
        linux)
            sudo pacman -S --needed --noconfirm $(_provision_map_arch "$@")
            ;;
        *)
            echo "pkg_install: unsupported OS" >&2
            return 1
            ;;
    esac
}

# svc_start <service> [install-pkg]...
# Install the service's package(s) then enable + start the service.
# If no install packages are given, the service name is used as the package.
svc_start() {
    local svc="$1"; shift
    local pkgs=("$@")
    [ "${#pkgs[@]}" -eq 0 ] && pkgs=("$svc")

    case "$(_provision_os)" in
        darwin)
            /opt/homebrew/bin/brew install "${pkgs[@]}"
            /opt/homebrew/bin/brew services start "$svc"
            ;;
        linux)
            local lsvc
            lsvc=$(_provision_map_arch "$svc")
            sudo pacman -S --needed --noconfirm $(_provision_map_arch "${pkgs[@]}")
            # PostgreSQL on Arch is NOT initialized by the package (unlike the
            # Homebrew formula). Initialize the default cluster if it's empty
            # before starting the service.
            if [ "$lsvc" = postgresql ] && [ ! -s /var/lib/postgres/data/PG_VERSION ]; then
                # -E UTF8 is explicit: initdb otherwise derives the encoding
                # from the locale, which can default to SQL_ASCII under a
                # C/POSIX locale (common under sudo on a fresh system).
                sudo -u postgres initdb -D /var/lib/postgres/data -E UTF8
            fi
            sudo systemctl enable --now "$lsvc"
            ;;
        *)
            echo "svc_start: unsupported OS" >&2
            return 1
            ;;
    esac
}
