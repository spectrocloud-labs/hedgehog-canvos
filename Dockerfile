FROM ghcr.io/spectrocloud-labs/hedgehog-canvos@sha256:5165cedea00bfc1f4163906889dafe9a9dd2b59e213d2ba53d74346b06d3ab08
LABEL org.opencontainers.image.version="kubeadm-1.35.3-v4.10.22-hedgehog2"
COPY wifi.lock wifi-install.sh /tmp/hedgehog-wifi/
COPY packages/*.deb /tmp/hedgehog-wifi/
RUN /bin/sh /tmp/hedgehog-wifi/wifi-install.sh && rm -rf /tmp/hedgehog-wifi
