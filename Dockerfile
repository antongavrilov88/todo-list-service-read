# petproject-service-read/Dockerfile
FROM golang:1.23-alpine AS builder
WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY . .
RUN go build -o read-service ./cmd/read

FROM alpine:3.19
WORKDIR /app
COPY --from=builder /app/read-service .
EXPOSE 8091
CMD ["./read-service"]
