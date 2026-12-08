FROM golang:1.27.3 AS builder

WORKDIR /app
COPY app/go.mod app/go.sum* ./
RUN go mod download
COPY app/ .
RUN CGO_ENABLED=0 GOOS=linux go build -o /app/server .

FROM gcr.io/distroless/static-debian12
COPY --from=builder /app/server /server
EXPOSE 4444
CMD ["/server"]
