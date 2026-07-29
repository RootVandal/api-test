FROM golang:1.22-alpine AS builder

WORKDIR /app

COPY . .
RUN go mod tidy && CGO_ENABLED=0 go build -o /users-api .

FROM alpine:3.20

COPY --from=builder /users-api /users-api

EXPOSE 8080

CMD ["/users-api"]
