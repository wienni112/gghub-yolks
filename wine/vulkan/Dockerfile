# syntax=docker/dockerfile:1
# Keep the Pterodactyl Wine entrypoint and STARTUP contract.
FROM ghcr.io/ptero-eggs/yolks:wine_latest

USER root
LABEL org.opencontainers.image.title="GGHuB Wine Vulkan"
LABEL org.opencontainers.image.description="Pterodactyl Wine with Vulkan and 64-bit D3D12 translation layers"
LABEL org.opencontainers.image.source="https://github.com/wienni112/gghub-yolks"

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      ca-certificates curl libvulkan1 mesa-vulkan-drivers vulkan-tools zstd \
 && rm -rf /var/lib/apt/lists/*

# Pin the exact releases and verify the SHA-256 digests published for their assets.
RUN set -eux; \
    mkdir -p /opt/gghub/graphics; \
    curl -fsSL --retry 3 -o /tmp/vkd3d.tar.zst \
      https://github.com/HansKristian-Work/vkd3d-proton/releases/download/v3.2/vkd3d-proton-3.2.tar.zst; \
    echo '48c7bec7ce0846d045d97998a66a9d1a34bc7643ef6dae75a3cb81e810d08d9b  /tmp/vkd3d.tar.zst' | sha256sum -c -; \
    tar --zstd -xf /tmp/vkd3d.tar.zst -C /opt/gghub/graphics; \
    curl -fsSL --retry 3 -o /tmp/dxvk.tar.gz \
      https://github.com/doitsujin/dxvk/releases/download/v3.2/dxvk-3.2.tar.gz; \
    echo '17449ed21602377971289eb2984750699825ac1bac3bbfa2426b2bba0f355692  /tmp/dxvk.tar.gz' | sha256sum -c -; \
    tar -xzf /tmp/dxvk.tar.gz -C /opt/gghub/graphics; \
    test -f /opt/gghub/graphics/vkd3d-proton-3.2/x64/d3d12.dll; \
    test -f /opt/gghub/graphics/vkd3d-proton-3.2/x64/d3d12core.dll; \
    test -f /opt/gghub/graphics/dxvk-3.2/x64/dxgi.dll; \
    rm /tmp/vkd3d.tar.zst /tmp/dxvk.tar.gz; \
    chmod -R a+rX,go-w /opt/gghub/graphics

COPY --chmod=755 wine/vulkan/install-d3d12.sh /usr/local/bin/gghub-install-d3d12
COPY --chmod=644 wine/vulkan/THIRD-PARTY.md /opt/gghub/THIRD-PARTY.md

# No game data, credentials, or Microsoft redistributables in this image.
# Inherit the upstream ENTRYPOINT/CMD and let Wings supply the runtime UID/GID.
