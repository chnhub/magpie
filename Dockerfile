FROM golang:1.26-alpine AS builder

WORKDIR /src
COPY go.mod go.sum ./
COPY third_party ./third_party
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -tags nogui,grpcnotrace -trimpath -ldflags "-s -w" -o /out/magpie .

FROM alpine:latest
RUN apk add --no-cache ca-certificates tzdata
COPY --from=builder /out/magpie /usr/local/bin/magpie

EXPOSE 8080
CMD ["magpie", "serve", "--host", "0.0.0.0", "--port", "8080"]
