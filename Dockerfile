FROM alpine:latest
RUN apk add --no-cache ca-certificates
WORKDIR /app
# Download the official PocketBase Linux binary (adjust version if needed)
ADD https://github.com/pocketbase/pocketbase/releases/download/v0.22.9/pocketbase_0.22.9_linux_amd64.zip /tmp/pb.zip
RUN unzip /tmp/pb.zip -d /app && \
    chmod +x /app/pocketbase && \
    rm /tmp/pb.zip
EXPOSE 8090
# Run PocketBase with the data directory inside our volume
CMD ["/app/pocketbase", "serve", "--http=0.0.0.0:8090", "--dir=/pb_data"]