FROM golang:1.22.0 AS builder

WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o /out/todo-list ./cmd

FROM gcr.io/distroless/static-debian12:nonroot

WORKDIR /
COPY --from=builder /out/todo-list /todo-list

EXPOSE 3000
USER nonroot:nonroot
ENTRYPOINT ["/todo-list"]