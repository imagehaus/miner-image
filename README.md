# miner-image

`ghcr.io/imagehaus/miner`: the NVIDIA CUDA 12.4.1 runtime (Ubuntu 22.04) with
[SRBMiner-Multi](https://github.com/doktor83/SRBMiner-Multi) 3.9.1 preinstalled at
`/opt/pearl/SRBMiner-Multi-3-9-1/SRBMiner-MULTI`, plus `curl`, `wget` and `ca-certificates`. The base image is pinned by digest and
the release tarball is checked against a pinned md5 and sha256 at build time. The image has no entrypoint and no configuration:
the container's command and environment supply the pool and wallet.

Built for `linux/amd64` by GitHub Actions on every push to `main`. Consumers pin it by digest.
