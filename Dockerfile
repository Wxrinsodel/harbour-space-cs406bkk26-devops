FROM golang:1.27.3

WORKDIR /app
COPY go.mod go.sum* ./
RUN go mod download

COPY . .
RUN go build -o /app/server .

EXPOSE 4444
CMD ["/app/server"]
