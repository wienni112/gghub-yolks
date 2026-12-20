#!/usr/bin/env bash
# Install the pinned 64-bit translation DLLs into an existing Wine prefix.
set -euo pipefail

prefix="${WINEPREFIX:-${HOME}/.wine}"
sys32="$prefix/drive_c/windows/system32"
if [[ ! -d "$sys32" ]]; then
    echo "Wine prefix is not initialized: $prefix. Run wineboot --init first." >&2
    exit 1
fi
if ! grep -q '^#arch=win64' "$prefix/system.reg"; then
    echo "This helper requires a 64-bit Wine prefix." >&2
    exit 1
fi

install -m 644 /opt/gghub/graphics/vkd3d-proton-3.2/x64/d3d12.dll "$sys32/d3d12.dll"
install -m 644 /opt/gghub/graphics/vkd3d-proton-3.2/x64/d3d12core.dll "$sys32/d3d12core.dll"
install -m 644 /opt/gghub/graphics/dxvk-3.2/x64/dxgi.dll "$sys32/dxgi.dll"

printf '%s\n' 'GGHuB: VKD3D-Proton 3.2 and DXVK 3.2 installed.'
printf '%s\n' 'For a D3D12 server set WINEDLLOVERRIDES="d3d12=n;d3d12core=n;dxgi=n" (plus any game-specific overrides).'
