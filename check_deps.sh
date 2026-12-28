
#!/usr/bin/env bash

COMMON_PKGS=(
    nasm
    gcc
    gcc-c++
    make
    binutils
    xxd
    coreutils
    sed
)

LIBRARY_PKGS=(
    glibc
    glibc-devel
    libgcc
    libstdc++
    libstdc++-devel
)

QUERY_FORMAT='%{full_nevra}\n'

print_header() {
    printf '\n========================================\n'
    printf '%s\n' "$1"
    printf '========================================\n'
}

query_package() {
    local pkg="$1"
    local installed
    local available

    printf '\n* %s\n' "$pkg"

    printf '    [Installed]\n'

    installed=$(dnf repoquery --installed \
        --queryformat "$QUERY_FORMAT" "$pkg")

    if [[ -n "$installed" ]]; then
        printf '%s\n' "$installed" |
            sort -u | sed 's/^/        * /'
    else
        printf '        Not installed\n'
    fi

    printf '    [Available]\n'

    if available=$(dnf repoquery --available \
        --queryformat "$QUERY_FORMAT" "$pkg"); then

        if [[ -n "$available" ]]; then
            printf '%s\n' "$available" |
                sort -u | sed 's/^/        * /'
        else
            printf '        Not available\n'
        fi
    else
        printf '        Query failed\n'
    fi
}

print_header "System Information"

printf 'OS:           %s\n' "$(cat /etc/fedora-release)"
printf 'Architecture: %s\n' "$(uname -m)"
printf 'Kernel:       %s\n' "$(uname -r)"

print_header "Common Packages"

for pkg in "${COMMON_PKGS[@]}"; do
    query_package "$pkg"
done

print_header "x86 (i686) Libraries"

for pkg in "${LIBRARY_PKGS[@]}"; do
    query_package "${pkg}.i686"
done

print_header "x64 (x86_64) Libraries"

for pkg in "${LIBRARY_PKGS[@]}"; do
    query_package "${pkg}.x86_64"
done
