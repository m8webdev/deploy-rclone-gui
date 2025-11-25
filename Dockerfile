FROM alpine:latest

# Install rclone and tools
RUN apk update && \
    apk add --no-cache bash curl unzip ca-certificates openssl && \
    curl -O https://downloads.rclone.org/rclone-current-linux-amd64.zip && \
    unzip rclone-current-linux-amd64.zip && \
    cp rclone-*-linux-amd64/rclone /usr/bin/ && \
    chmod 755 /usr/bin/rclone && \
    mkdir -p /root/.config/rclone

WORKDIR /app

# Add scripts
COPY main.sh /app/main.sh
COPY entrypoint.sh /app/entrypoint.sh

RUN chmod +x /app/main.sh && chmod +x /app/entrypoint.sh

# Expose Rclone Web GUI port
EXPOSE 8080

ENTRYPOINT ["/app/entrypoint.sh"]
