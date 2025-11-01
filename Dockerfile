FROM n8nio/n8n:latest

USER root
# 下載並安裝「靜態 ffmpeg」（不透過 apt 安裝 ffmpeg）
RUN set -eux; \
    arch="$(uname -m)"; \
    case "$arch" in \
      x86_64|amd64) FFURL="https://johnvansickle.com/ffmpeg/releases/ffmpeg-release-amd64-static.tar.xz" ;; \
      aarch64|arm64) FFURL="https://johnvansickle.com/ffmpeg/releases/ffmpeg-release-arm64-static.tar.xz" ;; \
      *) echo "Unsupported arch: $arch"; exit 1 ;; \
    esac; \
    apt-get update && apt-get install -y --no-install-recommends curl xz-utils ca-certificates && rm -rf /var/lib/apt/lists/*; \
    curl -L "$FFURL" -o /tmp/ffmpeg.tar.xz; \
    mkdir -p /opt/ffmpeg; \
    tar -xJf /tmp/ffmpeg.tar.xz -C /opt/ffmpeg --strip-components=1; \
    ln -s /opt/ffmpeg/ffmpeg  /usr/local/bin/ffmpeg; \
    ln -s /opt/ffmpeg/ffprobe /usr/local/bin/ffprobe; \
    rm -f /tmp/ffmpeg.tar.xz

USER node
