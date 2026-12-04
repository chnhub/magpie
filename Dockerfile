FROM alpine:latest

RUN apk add --no-cache ca-certificates curl

RUN curl -fL "https://github.com" -o /usr/local/bin/magpie && \
    chmod +x /usr/local/bin/magpie

EXPOSE 8080

CMD ["magpie", "serve", "--host", "0.0.0.0", "--port", "8080"]
