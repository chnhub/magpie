FROM alpine:latest

RUN apk add --no-cache ca-certificates curl gcompat file

RUN echo "System Arch: $(uname -m)" && \
    case "$(uname -m)" in \
      x86_64) MAGPIE_ARCH="amd64" ;; \
      aarch64|arm64) MAGPIE_ARCH="arm64" ;; \
      *) echo "Unsupported arch"; exit 1 ;; \
    esac && \
    curl -fL "https://github.com" -o /usr/local/bin/magpie && \
    chmod +x /usr/local/bin/magpie && \
    file /usr/local/bin/magpie

EXPOSE 8080

CMD ["magpie", "serve", "--host", "0.0.0.0", "--port", "8080"]
