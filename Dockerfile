# A CUDA runtime with SRBMiner-Multi preinstalled, so a container starts mining
# without installing packages or downloading the miner first.
FROM nvidia/cuda:12.4.1-runtime-ubuntu22.04

ARG SRB_VERSION=3.9.1
ARG SRB_DIR=SRBMiner-Multi-3-9-1
ARG SRB_MD5=7576bfb1bfdc68a53986acace25e8901

RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends curl wget ca-certificates \
 && rm -rf /var/lib/apt/lists/*

# Fetched once at build time and checked against the pinned md5. Kept outside /tmp,
# which a host may mount fresh over the image's.
RUN mkdir -p /opt/pearl && cd /opt/pearl \
 && curl -fsSL -o srb.tgz "https://github.com/doktor83/SRBMiner-Multi/releases/download/${SRB_VERSION}/${SRB_DIR}-Linux.tar.gz" \
 && echo "${SRB_MD5}  srb.tgz" | md5sum -c - \
 && tar xzf srb.tgz && rm srb.tgz \
 && test -x "/opt/pearl/${SRB_DIR}/SRBMiner-MULTI" \
 && ln -s "/opt/pearl/${SRB_DIR}/SRBMiner-MULTI" /usr/local/bin/srbminer

LABEL org.opencontainers.image.source="https://github.com/imagehaus/miner-image" \
      org.opencontainers.image.description="CUDA 12.4.1 runtime with SRBMiner-Multi 3.9.1 preinstalled" \
      org.opencontainers.image.licenses="NOASSERTION"
