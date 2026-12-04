FROM alpine:latest

RUN apk add --no-cache ca-certificates curl tar

WORKDIR /app

# 直接下载官方编译好的最新 Linux amd64 服务端程序
RUN ARCH=$(uname -m) && \
    if [ "$ARCH" = "x86_64" ]; then ARCH="amd64"; elif [ "$ARCH" = "aarch64" ]; then ARCH="arm64"; fi && \
    LATEST_TAG=$(curl -s https://github.com | grep '"tag_name":' | sed -E 's/.*"([^"]+)".*/\1/') && \
    curl -fL "https://github.com{LATEST_TAG}/magpie-cli-linux-${ARCH}.tar.gz" -o magpie.tar.gz && \
    tar -xzf magpie.tar.gz && \
    rm -f magpie.tar.gz && \
    chmod +x /app/magpie* && \
    mv /app/magpie* /usr/local/bin/magpie

EXPOSE 8080

CMD ["magpie", "serve", "--host", "0.0.0.0", "--port", "8080"]
