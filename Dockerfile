FROM golang:1.27.3 AS builder
WORKDIR /app
COPY . .
RUN go mod init cs406-app && CGO_ENABLED=0 GOOS=linux go build -o /app/server .

FROM alpine:latest
COPY --from=builder /app/server /server
EXPOSE 4444
HEALTHCHECK --interval=10s --timeout=2s CMD wget -qO- http://localhost:4444/ || exit 1
CMD ["/server"]
