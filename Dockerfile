# CUDA 12.4.1 runtime with SRBMiner-Multi 3.9.1 preinstalled under /opt/pearl (outside /tmp,
# which a host may mount fresh). No secret, no ENTRYPOINT or CMD: the container's command
# and environment supply the pool and wallet. Base pinned by digest; the miner checked by md5
# and sha256.
FROM nvidia/cuda:12.4.1-runtime-ubuntu22.04@sha256:517da2300c184c9999ec203c2665244bdebd3578d12fcc7065e83667932643d9

ARG SRB_URL=https://github.com/doktor83/SRBMiner-Multi/releases/download/3.9.1/SRBMiner-Multi-3-9-1-Linux.tar.gz
ARG SRB_MD5=7576bfb1bfdc68a53986acace25e8901
ARG SRB_SHA256=61ade56fea80541988d285f88906a7c4cb8783bf3aeb8c2efb4b34c21bb7c8c0

RUN export DEBIAN_FRONTEND=noninteractive \
    && apt-get update -q \
    && apt-get install -y -q --no-install-recommends curl wget ca-certificates \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /opt/pearl \
    && curl -fsSL -o /tmp/srb.tgz "$SRB_URL" \
    && echo "$SRB_MD5  /tmp/srb.tgz" | md5sum -c - \
    && echo "$SRB_SHA256  /tmp/srb.tgz" | sha256sum -c - \
    && tar xzf /tmp/srb.tgz -C /opt/pearl \
    && rm /tmp/srb.tgz \
    && test -x /opt/pearl/SRBMiner-Multi-3-9-1/SRBMiner-MULTI

LABEL org.opencontainers.image.source="https://github.com/imagehaus/miner-image" \
      org.opencontainers.image.description="CUDA 12.4.1 runtime with SRBMiner-Multi 3.9.1 preinstalled"
