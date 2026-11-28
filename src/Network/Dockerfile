FROM alpine:latest
RUN apk add --no-cache ca-certificates

WORKDIR /app
COPY Network ./Network
RUN chmod +x ./Network

ENV PORT=10000
EXPOSE 10000

CMD ["./Network"]
