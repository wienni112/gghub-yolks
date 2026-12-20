# GGHub Yolks

Custom Docker images for GGHub Pterodactyl game servers.

## Images

| Image | Purpose | Architecture |
| --- | --- | --- |
| `ghcr.io/wienni112/gghub-yolks:wine_vulkan` | Windows game servers requiring Wine, Vulkan and DirectX 12 | linux/amd64 |

The first image extends the existing Ptero-Eggs Wine stable image. It preserves the upstream Wings startup interface and adds Mesa CPU Vulkan (lavapipe), Vulkan tools, and pinned VKD3D-Proton 3.2 and DXVK 3.2 components.

### Build and test

```sh
docker build --pull --platform linux/amd64 -f wine/vulkan/Dockerfile -t gghub/wine-vulkan .
docker run --rm --entrypoint wine gghub/wine-vulkan --version
```

GitHub Actions builds and smoke-tests the image. On successful builds from main it publishes both the rolling `wine_vulkan` tag and a build-specific tag containing the source commit and run identifier. For reproducible deployments use the build-specific tag or image digest, not the rolling tag. The upstream Wine image and Debian packages may change between builds.

New GHCR packages may initially be private: the repository owner needs to make the package public before Wings nodes can pull anonymously.

### Pterodactyl use

Select the image in the Egg or server Startup settings. Wings must run with the normal server volume mounted at `/home/container`; the image retains the upstream entrypoint. The GUI is neither exposed nor required.

After initializing an existing **64-bit** Wine prefix with `wineboot --init`, call `gghub-install-d3d12` to copy the pinned D3D12 and DXGI DLLs into that prefix. Set appropriate DLL overrides when launching the server. An Egg should decide whether it needs these DLLs; they are not forced onto every Wine prefix. For Dirt Town, the Egg must also install VC++ 2022 through Winetricks, configure Xvfb, and set the game's overrides.

The image includes software Vulkan for servers without a physical GPU. Hardware acceleration additionally requires suitable host drivers and a GPU device made available to the container by the node administrator. A smoke test validates Vulkan and Wine availability, not real game compatibility.

### Dirt Town

The project is intended as the runtime for the GGHub Dirt Town Egg, but does not contain game files, server shims or client mods. Use your own licensed game copy and the separately built upstream server components. The actual game server still needs end-to-end testing.

See [third-party notices](wine/vulkan/THIRD-PARTY.md). The MIT license applies to original GGHub code only.
